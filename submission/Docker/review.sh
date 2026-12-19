#!/bin/bash
# 在一次 full 的独立副本中复跑报告的补测清单。不会覆盖原始记录。
set -euo pipefail
if [[ $# != 1 || ! -f "$1/logs/stages" ]] || ! grep -q ' finish complete$' "$1/logs/stages"; then
    echo "Usage: bash review.sh /path/to/finished/lab/study" >&2
    exit 2
fi
study=$(cd "$1" && pwd -P)
here=$(cd "$(dirname "$0")" && pwd -P)
data="$here/../Data/final-docker/report"
cd "$here"
sha256sum -c image.sha256
image=$(cat "$data/inspected")
docker image inspect "$image" >/dev/null 2>&1 || docker load -i l7-crc-arm64.tar.gz
cpu=$(awk -F'[ =]' '/^CPU=/{print $2; exit}' "$study/logs/environment")
export CPU=${CPU:-$cpu} MAX_GHZ=${MAX_GHZ:-2.9}
out=$(mktemp -d /tmp/l7-review.XXXXXX)
echo "Output: $out"
mkdir -p "$out/lab/study"
cp -a "$study/../build.py" "$study/../apps" "$out/lab/"
cp -a "$study/"{*.py,bin,inputs,results} "$out/lab/study/"
mkdir -p "$out/lab/study/scratch"
cp quality.py "$data/plan.json" "$data/quality/cksum.py" "$out/"
uid=$(id -u)
gid=$(id -g)
if [[ "$uid" == 0 ]]; then
    uid=1000
    gid=1000
    chown -R 1000:1000 "$out"
fi
run_python() {
    docker run --rm --network none --cap-drop ALL --security-opt no-new-privileges \
        --security-opt "seccomp=$here/perf-seccomp.json" --user "$uid:$gid" \
        -e CPU -e MAX_GHZ -v "$out:/output:Z" -w /output/lab/study \
        --entrypoint /usr/bin/python3 "$image" "$@"
}
run_python /output/quality.py trial /output/plan.json /output
run_python /output/cksum.py
for csv in qc-perf qc-direct direct-cksum; do
    test -s "$out/$csv.csv"
    echo "$out/$csv.csv"
done
