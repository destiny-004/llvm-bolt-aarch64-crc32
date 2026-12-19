# 基于 LLVM BOLT 的 AArch64 CRC32 查表循环优化

系统优化课程实验 ｜ 郑雅昀 ｜ 51295903137

本项目在 BOLT 中增加默认关闭的 `--aarch64-fold-crc-table` 选项。它根据运行记录筛选热点循环，核对只读表、指令和寄存器后，用 CRC32B 替代逐字节查表，或用 CRC32X 合并八路切片计算。条件不满足时跳过本次替换，保留 BOLT 原有处理流程。

## 1　提交内容与快速核对

| 文件或目录 | 内容 |
|---|---|
| [设计文档](51295903137-郑雅昀-系统优化.pdf) | 项目背景、设计、等价性、实现、实验、局限及复现附录 |
| [代码补丁](Patch/bolt-aarch64-crc.patch) | 相对 llvm-project 根目录的补丁，含优化模块、构建与注册代码、回归用例 |
| [Docker](Docker/) | ARM64 离线镜像、启动脚本、计数器访问配置及辅助脚本 |
| [正式测量数据](Data/final-docker/report/raw/overview.csv) | 最终镜像的 11 项应用任务及 10 个 cksfv 编译配置 |
| [数据核对脚本](Data/verify.py) | 从原始记录复算结果，也可核对新一轮完整实验 |
| SHA256SUMS | 除清单自身外的全部文件摘要 |

在解压后的提交目录中执行。核对现有数据只需 Python 3.8 或更高版本的标准库，无需启动容器。

```bash
sha256sum --check --quiet SHA256SUMS
python3 Data/verify.py
```

第一条命令成功时无输出。第二条命令打印功能检查结果、未通过时间等效检验的配置和 21 行加速比。若数据与汇总不符，脚本以非零状态退出。时间等效检验未通过与数据复算出错分别报告。

## 2　离线运行

使用支持 CRC32 的原生 Linux AArch64 主机、本地 Docker 服务和有 Docker 权限的普通用户。实验主机为 openEuler 24.03 LTS SP1，内核为 6.6.0-145.1.22.159.oe2403sp1。输出目录需允许读写和执行，建议每次预留 5 GiB 空间。模拟运行无法复现原机的硬件计数。

从提交目录进入 Docker。以下每种模式都能独立运行，完整复现可直接选 full。

```bash
cd Docker
bash run.sh quick
bash run.sh check
bash run.sh full
```

| 模式 | 检查范围 |
|---|---|
| quick | 核对运行环境、输入、硬件计数、指令回归及 CRC 语义，试跑 cksum、gzip 1.12、bzip2 |
| check | 生成各组程序，检查正常及异常输入、拒绝优化、上游选定测试、反汇编和 ELF |
| full | 包含功能验证，另做筛查、30 轮正式测量、独立复测、输入规模与热点阈值实验、改写开销和统计汇总，建议预留数十分钟 |

脚本先核验镜像压缩包，再按镜像 ID 查找本地镜像。首次运行时自动从归档加载。容器断网运行，使用普通用户身份写入结果。每次运行自动建立临时目录，首行 Output 给出实际的 lab/study 路径。其下 results 保存数据，logs/stages 记录各阶段进度。也可手动加载镜像。

```bash
docker load -i l7-crc-arm64.tar.gz
docker image inspect --format '{{.Id}}' l7-crc:submission-arm64
```

镜像 ID 为 `sha256:471d350d0173fd22b32271670f7b41e4590dd47dc009db03f29c8c6c245d7b11`。镜像内的 /lab/study/bin/llvm-bolt-main 和 llvm-bolt 分别为主线与补丁版工具。应用、输入、训练记录及测试脚本均已打包。容器入口为 /lab/study/launch.sh。可选的 build.sh 使用归档中的文件系统层和 Dockerfile 离线重建另一个标签，正常复现直接使用原镜像。

### 指定 CPU 与核对新结果

默认使用当前允许范围内的第一个 CPU。报告中的应用计时固定在 CPU 289，工具成本固定在 CPU 275。两者各自单核运行。先检查可用编号和硬件支持。

```bash
grep -m1 '^Features' /proc/cpuinfo
grep Cpus_allowed_list /proc/self/status
cat /proc/sys/kernel/perf_event_paranoid
```

以下示例在 Docker 目录执行，适用于这两个编号都可用的机器。其他主机可改成实际可用编号，或去掉两个环境变量。每次使用新的空目录。

```bash
out=$(mktemp -d /tmp/l7-full.XXXXXX)
CPU=289 COST_CPU=275 bash run.sh full "$out"
python3 ../Data/verify.py --study "$out/lab/study"
```

核对脚本读取新结果，复算该批自身的统计值，并列出报告加速比供比较。它还核对应用、输入及生成程序的摘要。不同主机的计时允许变化。复测时注意保持 CPU 空闲，避免同时运行多个性能实验。文件缓存和内存所在节点都可能影响端到端耗时。

三个入口均需内核允许普通用户采集硬件计数，要求 perf 提供 cycles:u、instructions:u、duration_time、mem_access:u、stall_backend:u、l1d_cache_refill:u。计数器运行比例须达到 99.9%。若失败，先查看 logs/environment、logs/perf-probe 和 logs/stages。脚本使用随包的 perf-seccomp.json 允许计时阶段调用 perf_event_open，不改变主机内核设置。

## 3　补丁核对

源码基准为 LLVM 提交 `51c50a79a2725afab4d3dd1a224f7180305a7f5f`。在提交目录执行以下命令前，将 LLVM 设为该提交的干净 llvm-project 源码根目录。前三项检查均不修改源码。

```bash
PATCH="$PWD/Patch/bolt-aarch64-crc.patch"
git -C "$LLVM" rev-parse HEAD
git -C "$LLVM" apply --stat "$PATCH"
git -C "$LLVM" apply --check "$PATCH"
```

确认版本和补丁检查结果后，如需在该源码副本中编译，可继续执行。该步骤需要现成的 LLVM 源码、CMake、Ninja 和本地编译工具链，独立于容器实验。

```bash
cd "$LLVM"
git apply "$PATCH"
cmake -S llvm -B build-l7 -G Ninja -DLLVM_ENABLE_PROJECTS=bolt \
  -DLLVM_TARGETS_TO_BUILD=AArch64 -DLLVM_ENABLE_ASSERTIONS=ON \
  -DCMAKE_BUILD_TYPE=Release -DCMAKE_CXX_FLAGS_RELEASE="-O0 -DNDEBUG" \
  -DCMAKE_EXE_LINKER_FLAGS=-s
cmake --build build-l7 --target llvm-bolt FileCheck llvm-objdump
```

两份 BOLT 工具自身均使用 -O0 并开启断言。应用使用既有二进制或常规编译选项。主开关默认关闭。开启后两个子开关 `--aarch64-crc-byte`、`--aarch64-crc-slice8` 默认均为 true，`--aarch64-crc-min-count` 默认值为 1000。工具判断的是运行 BOLT 的主机能力，换机执行生成程序时仍需确认目标支持 CRC32。

## 4　报告数据索引

附录 A.2 的 report/raw 对应本包已解开的 [Data/final-docker/report/raw](Data/final-docker/report/raw/)。仅收录报告采用的最终镜像复测批次。附录所述 Data/docker 和 Data/native 是此前的稳定性对照，未随本包分发。下表路径均相对于 [report](Data/final-docker/report/)。

| 报告位置 | 记录与说明 |
|---|---|
| 第四章、表十二至十三 | raw/cksfv 和 raw/cksum 内的 off.asm、on.asm、off.log、on.log。日志首行是实际改写命令 |
| 图三、表十八至二十一 | raw/formal.csv 为 2190 次原始计时，formal-metrics.csv 给出各版本中位数，formal-ratios.csv 给出配对比值和区间，repeat-ratios.csv 为独立 12 轮复测 |
| 图四至六、表二十二至二十四 | raw/static.csv、raw/builds.csv、各程序的反汇编与正式测量。gcc 和 clang 各五行均为 cksfv 的不同编译配置 |
| 图七、热点筛选 | quality-reviewed.csv 中 extra-formal 的 retest_verified 列。原始值见 raw/extra-formal.csv，热点阈值见 raw/sensitivity.csv、raw/profile-formal-speed.csv |
| 图八、表二十五 | raw/cost.csv 和 raw/cost-extra.csv 各覆盖一部分程序，合并后每个配置各 5 对。raw/cost-summary.csv 汇总工具时间、模块耗时、峰值常驻内存和代码增减量 |
| 表二十六、表二十七、图九 | raw/logs/semantic、raw/reject.csv、raw/elf.csv、raw/equivalence.csv。最后一份表含 12 项正式检验及 bzip2、clang-native 各 100 轮的复核 |
| 功能检查与文件核对 | raw/outputs.csv、raw/extra-outputs.csv、raw/official.csv、raw/leveldb.csv、binaries.csv 和 inputs.csv |

### 结果解读

- original 是原始应用，off 是主线 BOLT 的输出，on 是启用新增优化后的输出。两组 BOLT 读取同一原始文件和训练记录，均开启 ExtTSP、CDSort、函数与冷代码拆分，并关闭内部多线程。byte 和 slice8 用于分别观察两条路径。
- 报告采用每轮 off/on 的几何平均值，95% 区间来自 10000 次配对重采样。端到端时间包含应用启动、文件访问、计算和退出，容器启动与 BOLT 改写另计。cksum 的 30 轮结果为 5.098 倍，其中第 0 轮 on 用时偏短。仅作敏感性检查时，移除该轮整对后为 4.938 倍。独立 12 轮为 4.904 倍，单调时钟 100 对为 4.921 倍。各批独立统计。
- RocksDB 9.7.3 源码归档用作输入文件。校验命令读取解压后的 42670080 字节 tar，两个 gzip 版本解压同一压缩归档。编译对照组读取 13614392 字节的压缩文件。表十九的文件吞吐量单位为 MiB/s，db_bench 为千次操作/秒，SQLite 为套/秒，CPython 为百万条目/秒。CSV 使用 rate_unit 所列的原始单位。
- 表二十五中 objcopy 的峰值常驻内存由 82060 KiB 增至 84104 KiB，增加 2044 KiB。程序改写耗时与应用运行耗时分开统计。
- 12 个未触发替换的配置在入口、程序头及装载节上均与主线结果一致。等效检验使用反向的 on/off 时间比，90% 区间须完全落入 (0.99, 1.01)。其中 11 个通过，bzip2 在 30 轮和 100 轮检验中均未通过，尚不能确认其在 ±1% 内等效。功能验证按有效输出和退出状态比较，包含 44 次预期错误退出。

### 可选的补充计时

图七的规模实验另行核查了用户态周期数与经过时间之比超过 2.9 × 1.03 的样本。flags.csv 和 plan.json 标明 6 个轮次。对这 6 轮重新测量整组版本，保留原始记录。正式主实验没有据此删除样本。quality 目录保留整组复测和独立单调时钟记录。

在完成 full 后，可在 Docker 目录执行以下命令，按报告的补测清单重新计时。脚本复制实验文件到新的临时目录，输出 qc-perf.csv、qc-direct.csv 和 direct-cksum.csv。MAX_GHZ 为主机最高频率，示例取原实验值。该程序复跑固定清单，其他主机需按实际频率和新记录判断异常轮次。

```bash
MAX_GHZ=2.9 bash review.sh "$out/lab/study"
```
