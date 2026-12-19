#!/usr/bin/env python3
"""复算随包的最终镜像数据，也可检查一次 run.sh full 的独立输出。"""
import argparse
import csv
import hashlib
import json
import math
import random
import re
import statistics as stats
from collections import defaultdict
from pathlib import Path

REPORT = Path(__file__).resolve().parent / "final-docker" / "report"
RAW = REPORT / "raw"
ROUNDS = {"screen": 5, "formal": 30, "repeat": 12, "negative": 100,
          "extra-screen": 5, "extra-formal": 30, "extra-repeat": 12,
          "profile-screen": 5, "profile-formal": 30, "small-repeat": 100}
STAGES = "prepare verify screen formal repeat negative scale profile followup cost finish".split()
MAIN = {"cksum", "cksfv", "objcopy", "gzip", "gzip14"}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def rows(folder, stem):
    with (folder / (stem + ".csv")).open(encoding="utf-8-sig", newline="") as f:
        return list(csv.DictReader(f))


def index(records, *fields):
    result = {}
    for r in records:
        key = tuple(r[k] for k in fields)
        require(key not in result, f"重复记录 {key}")
        result[key] = r
    return result


def check(row, **expected):
    for key, value in expected.items():
        if value is None:
            ok = row[key] == ""
        else:
            ok = math.isclose(float(row[key]), value, rel_tol=1e-10, abs_tol=1e-10)
        require(ok, f"{row.get('app')} {row.get('mode', '')} {key} 记录 {row[key]}，复算 {value}")


def sha256(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def function_checks(raw, logs):
    stages = [s.split()[1] for s in (logs / "stages").read_text().splitlines()
              if s.endswith(" complete")]
    require(stages == STAGES, "full 未完整执行")
    for name, keys, compare, count, groups in [
            ("outputs", ("app", "test"), ("status", "semantic_sha256", "semantic_bytes"), 2602, 528),
            ("extra-outputs", ("app",), ("status", "semantic_sha256", "input_sha256"), 85, 17)]:
        cases = defaultdict(list)
        items = rows(raw, name)
        for r in items:
            cases[tuple(r[k] for k in keys)].append(r)
        require((len(items), len(cases)) == (count, groups), name)
        for case, samples in cases.items():
            modes = {"original", "off", "on"}
            if case[0].split("/")[0] in MAIN:
                modes.update(("byte", "slice8"))
            require(len(samples) == len(modes) and {r["mode"] for r in samples} == modes, case)
            require(len({tuple(r[k] for k in compare) for r in samples}) == 1, case)
        require(sum(r["status"] != "0" for r in items) == (44 if name == "outputs" else 0), name)
    tests = rows(raw, "official")
    require(len(index(tests, "app", "mode")) == 18 and
            all(int(r["passed"]) == int(r["total"]) > 0 for r in tests), "上游测试")
    rejected = rows(raw, "reject")
    require(len(index(rejected, "app", "case")) == 33 and
            all(r["same_alloc"] == "True" for r in rejected), "拒绝测试")
    semantic = (logs / "semantic").read_text()
    for mode in ("original", "off", "on"):
        require(re.search(rf"^{mode} .*total=36801 digest=0b5d5d0c$", semantic, re.M), mode)
    db = rows(raw, "leveldb")
    require(len(db) == 3 and all(len({r[k] for r in db}) == 1 for k in db[0] if k != "mode"),
            "LevelDB 文件摘要")
    print("功能核对通过。528 组共 2602 次执行，85 条补充输入，33 个拒绝用例，18 组上游测试，3 × 36801 个 CRC 用例。")


def binary_checks(raw):
    builds = index(rows(raw, "builds"), "app", "mode")
    semantic = json.loads((raw / "semantic/build.json").read_text())
    hashes = index(rows(REPORT, "binaries"), "app", "mode")
    require(len(builds) == 73 and len(hashes) == 76, "程序版本数量")
    for (app, mode), row in hashes.items():
        build = semantic[mode] if app == "semantic" else builds[app, mode]
        require(row["sha256"] == build["sha256"], (app, mode, "文件摘要"))
    if raw != RAW:
        study = raw.parent
        for row in rows(REPORT, "inputs"):
            require(sha256(study / row["file"]) == row["sha256"], row["file"])
        for (app, mode), row in hashes.items():
            path = study / "bin" / app if mode == "original" else raw / app / mode
            require(sha256(path) == row["sha256"], path)
    elf = index(rows(raw, "elf"), "app", "mode")
    require(len(elf) == 31, "ELF 对照数量")
    skipped = set()
    for key, row in elf.items():
        hit = int(builds[key]["byte"]) + int(builds[key]["slice8"])
        require((row["same_alloc"] == "True") == (hit == 0), key)
        if not hit:
            require(row["same_entry"] == row["same_phdrs"] == "True", key)
            if key[1] == "on":
                skipped.add(key[0])
    require(len(skipped) == 12, "未命中配置数量")
    asm = index(rows(raw, "static"), "app", "mode")
    require(len(asm) == 55, "反汇编数量")
    for (app, mode), row in asm.items():
        code = (raw / app / (mode + ".asm")).read_text()
        hw = len(re.findall(r"\scrc32[bhwx]\s", code))
        build = builds[app, mode]
        require(hw == int(row["hardware_crc"]) ==
                int(build["byte"] or 0) + int(build["slice8"] or 0), (app, mode))
    print("代码核对通过。76 份程序摘要、55 份反汇编、31 组 ELF 对照，12 个未命中配置的入口、程序头及装载节一致。")
    return builds, skipped


def indicators(r):
    c, i, t, mem, stall, l1 = (int(r[k]) for k in ("cycles:u", "instructions:u",
        "duration_time", "mem_access:u", "stall_backend:u", "l1d_cache_refill:u"))
    n = int(r["amount"])
    b = r["unit"] == "bytes"
    return dict(ms=t / 1e6, throughput=n * 1e9 / t / (1048576 if b else 1),
                cycles=c, instructions=i, CPB=c / n if b else None, IPC=i / c,
                instructions_per_byte=i / n if b else None, mem_access=mem,
                mem_access_per_byte=mem / n if b else None, stall_backend=stall,
                stall_per_cycle=stall / c, l1d_refill=l1, l1d_MPKI=l1 * 1000 / i)


def bootstrap(z, rng):
    sample = sorted(math.exp(sum(rng.choices(z, k=len(z))) / len(z)) for _ in range(10000))
    return sample[250], sample[9749]


def timing_checks(raw):
    all_times = {}
    quality = index(rows(REPORT, "quality"), "stage")
    cpu = set()
    for stage, n in ROUNDS.items():
        data = rows(raw, stage)
        check(quality[stage,], N=len(data))
        group = defaultdict(dict)
        for r in data:
            key = r["app"], r["mode"]
            i = int(r["round"])
            require(i not in group[key] and int(r["exit"]) == 0, (stage, key, i))
            cpu.add(r["cpu"])
            group[key][i] = indicators(r)
        metrics = stage + ("-metrics" if stage in ("screen", "formal", "repeat", "negative") else "-detail")
        summary = index(rows(raw, metrics), "app", "mode")
        require(group.keys() == summary.keys(), metrics)
        for key, samples in group.items():
            require(samples.keys() == set(range(n)), (stage, key))
            medians = {k: stats.median(s[k] for s in samples.values()) if v is not None else None
                       for k, v in samples[0].items()}
            check(summary[key], N=n, **medians)
        all_times[stage] = group
        if metrics.endswith("-detail"):
            for row in rows(raw, stage + "-speed"):
                app = row["app"]
                z = [math.log(group[app, "off"][i]["ms"] / group[app, "on"][i]["ms"]) for i in range(n)]
                check(row, speedup=math.exp(stats.mean(z)), N=n)
            continue
        # 与镜像的 summarize.py 使用相同的样本顺序和随机种子。
        rng = random.Random(8401)
        for row in rows(raw, stage + "-ratios"):
            app = row["app"]
            a, b = row["ratio"].split("/")
            expected = {"N": n}
            for k in ("ms", "cycles", "instructions", "mem_access", "stall_backend", "l1d_refill"):
                pairs = [(group[app, a][i][k], group[app, b][i][k]) for i in range(n)]
                if any(not x or not y for x, y in pairs):
                    continue
                z = [math.log(x / y) for x, y in pairs]
                expected[k] = math.exp(stats.mean(z))
                if k in ("ms", "cycles"):
                    expected[k + "_low95"], expected[k + "_high95"] = bootstrap(z, rng)
            expected["time_saved_pct"] = 100 * (1 - 1 / expected["ms"])
            check(row, **expected)
    require(len(cpu) == 1, "计时未固定单核")
    print("计时核对通过。10 组实验共 8430 条记录，正式测量 2190 条，已复算各项中位数、配对加速比及主实验置信区间。")
    return all_times


def equivalence_checks(raw, skipped, groups):
    tests = index(rows(raw, "equivalence"), "app", "stage")
    require({app for app, stage in tests if stage == "formal"} == skipped and len(tests) == 14,
            "时间等效检验覆盖范围")
    outside = []
    for (app, stage), row in tests.items():
        g = groups[stage]
        n = ROUNDS[stage]
        z = [math.log(g[app, "on"][i]["ms"] / g[app, "off"][i]["ms"]) for i in range(n)]
        half = {30: 1.6991270265, 100: 1.66039115599}[n] * stats.stdev(z) / math.sqrt(n)
        mu = stats.mean(z)
        lo, hi = math.exp(mu - half), math.exp(mu + half)
        check(row, N=n, low90=lo, high90=hi, on_over_off=math.exp(mu), lower=.99, upper=1.01, alpha=.05)
        passed = .99 < lo and hi < 1.01
        require(row["TOST_pass"] == str(passed), (app, stage, "TOST"))
        if not passed:
            outside.append(f"{app} {n} 轮 [{lo:.5f}, {hi:.5f}]")
    print("TOST 复算完成。未通过 ±1% 等效检验的组为 " + ("，".join(outside) or "无") + "。")


def cost_checks(raw, builds):
    costs = rows(raw, "cost") + rows(raw, "cost-extra")
    summary = index(rows(raw, "cost-summary"), "app")
    require(len(summary) == 21 and len({r["cpu"] for r in costs}) == 1, "成本实验")
    require(len(index(costs, "app", "round", "mode")) == 210, "成本记录数")
    for (app,), row in summary.items():
        v = {"N": 5}
        for mode in ("off", "on"):
            samples = [r for r in costs if (r["app"], r["mode"]) == (app, mode)]
            require({int(r["round"]) for r in samples} == set(range(5)), (app, mode))
            v[mode + "_ms"] = stats.median(int(r["bolt_ns"]) for r in samples) / 1e6
            v[mode + "_peak_KiB"] = stats.median(int(r["peak_kib"]) for r in samples)
            v[mode + "_text"] = int(builds[app, mode]["text"])
            if mode == "on":
                v["pass_ms"] = stats.median(int(r["pass_ns"]) for r in samples) / 1e6
        v["pass_pct"] = 100 * v["pass_ms"] / v["on_ms"]
        v["loop_bytes_removed"] = int(builds[app, "on"]["bytes_removed"])
        for k in ("ms", "text", "peak_KiB"):
            v["delta_" + k] = v["on_" + k] - v["off_" + k]
        for k in ("cold", "file"):
            v["delta_" + k] = int(builds[app, "on"][k]) - int(builds[app, "off"][k])
        check(row, **v)
    print("开销核对通过。21 个配置各 5 对，含 BOLT 时间、模块耗时、峰值内存及代码大小。")


def supplemental_checks():
    jobs = json.loads((REPORT / "plan.json").read_text())
    plan = {(j["stage"], j["app"], j["round"]) for j in jobs}
    flags = {(r["stage"], r["app"], r["round"]) for r in rows(REPORT, "flags")}
    require(flags == plan and len(plan) == 6, "补测计划")
    accepted = index([r for r in rows(REPORT / "quality", "qc-perf") if r["accepted"] == "True"],
                     "stage", "app", "round", "mode")
    require({key[:3] for key in accepted} == plan, "补测数据")
    verified = index(rows(REPORT, "quality-reviewed"), "stage", "app")
    rng = random.Random(1142)
    for stage in ("extra-formal", "extra-screen", "extra-repeat", "small-repeat", "qc-direct", "direct-cksum"):
        direct = stage in ("qc-direct", "direct-cksum")
        group = defaultdict(dict)
        for r in rows(REPORT / "quality" if direct else RAW, stage):
            key = stage, r["app"], r["round"]
            if key in plan:
                r.update(accepted[key + (r["mode"],)])
            if not direct:
                require(int(r["cycles:u"]) <= int(r["duration_time"]) * 2.9 * 1.03, key)
            require((r["status"] if "status" in r else r["exit"]) == "0", key)
            sample = group[r["app"], r["mode"]]
            require(r["round"] not in sample, key)
            sample[r["round"]] = int(r["elapsed_ns" if direct else "duration_time"])
        for app in sorted({app for app, mode in group}):
            a, b = group[app, "off"], group[app, "on"]
            require(a.keys() == b.keys() and len(a) == ROUNDS.get(stage, 100), app)
            z = [math.log(a[i] / b[i]) for i in b]
            lo, hi = bootstrap(z, rng)
            check(verified.pop((stage, app)), N=len(z), retest_verified=math.exp(stats.mean(z)),
                  low95=lo, high95=hi, off_median_ms=stats.median(a.values()) / 1e6,
                  on_median_ms=stats.median(b.values()) / 1e6)
    require(not verified, "补测汇总有多余行")
    print("补充实验核对通过。6 个异常轮次均按整组复测，单调时钟结果单独计算。")


def show_results(raw, builds, times):
    ratios = index(rows(raw, "formal-ratios"), "app", "ratio")
    overview = index(rows(raw, "overview"), "app")
    reference = index(rows(RAW, "overview"), "app")
    require(overview.keys() == reference.keys() and len(overview) == 21, "主表")
    print("\n配置              命中       off/ms     on/ms    加速比       95% 区间     报告加速比")
    for (app,), row in overview.items():
        r = ratios[app, "off/on"]
        build = builds[app, "on"]
        kind = "Byte" if int(build["byte"]) else "Slice8" if int(build["slice8"]) else "none"
        require(kind == row["fold"] == reference[app,]["fold"], app)
        check(row, off_over_on_ms=float(r["ms"]), off_over_on_ms_low95=float(r["ms_low95"]),
              off_over_on_ms_high95=float(r["ms_high95"]),
              **{m + "_ms": stats.median(x["ms"] for x in times[app, m].values())
                 for m in ("original", "off", "on")})
        print(f"{app:16} {kind:7} {float(row['off_ms']):9.3f} {float(row['on_ms']):9.3f}"
              f" {float(r['ms']):8.3f}  [{float(r['ms_low95']):.3f}, {float(r['ms_high95']):.3f}]"
              f" {float(reference[app,]['off_over_on_ms']):10.3f}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--study", type=Path, help="另一次 full 输出的 lab/study 路径")
    args = parser.parse_args()
    raw = args.study.resolve() / "results" if args.study else RAW
    logs = args.study.resolve() / "logs" if args.study else RAW / "logs"
    function_checks(raw, logs)
    builds, skipped = binary_checks(raw)
    groups = timing_checks(raw)
    cost_checks(raw, builds)
    equivalence_checks(raw, skipped, groups)
    if not args.study:
        supplemental_checks()
    show_results(raw, builds, groups["formal"])


if __name__ == "__main__":
    main()
