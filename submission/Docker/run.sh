#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
action=${1:-quick}
case "$action" in
 quick) stages=(smoke);;
 full) stages=(prepare verify screen formal repeat negative scale profile followup cost finish);;
 check) stages=(prepare verify);;
 *) echo "Usage: bash run.sh quick|check|full [new output directory]" >&2; exit 2;;
esac
test "$(uname -m)" = aarch64 || { echo "Requires native Linux/AArch64 with CRC32" >&2; exit 2; }
uid=$(id -u)
gid=$(id -g)
if [[ $uid == 0 ]];then uid=1000; gid=1000;fi
out=${2:-$(mktemp -d /tmp/l7-results.XXXXXX)}
mkdir -p "$out"
out=$(cd "$out" && pwd)
test ! -e "$out/lab" || { echo "Choose a new output directory" >&2;exit 2; }
test -z "$(ls -A "$out")" || { echo "Use an empty output directory" >&2; exit 2; }
if [[ $(id -u) == 0 ]]; then
    out=$(mktemp -d "$out/l7.XXXXXX")
    chown 1000:1000 "$out"
fi
echo "Output: $out/lab/study"
cd "$here"
sha256sum -c image.sha256
id=sha256:471d350d0173fd22b32271670f7b41e4590dd47dc009db03f29c8c6c245d7b11
if ! docker image inspect "$id" >/dev/null 2>&1;then docker load -i l7-crc-arm64.tar.gz;fi
first=$(awk '/Cpus_allowed_list/{split($2,a,/[-,]/); print a[1]}' /proc/self/status)
export CPU=${CPU:-$first}
export COST_CPU=${COST_CPU:-$CPU}
echo "CPU=$CPU COST_CPU=$COST_CPU"
for phase in "${stages[@]}"; do
    policy=()
    if [[ "$phase" != verify ]]; then policy=(--security-opt "seccomp=$here/perf-seccomp.json");fi
    docker run --rm --network none --cap-drop ALL --security-opt no-new-privileges \
      "${policy[@]}" --user "$uid:$gid" -e CPU -e COST_CPU -e PLATFORM_NAME=Docker \
      -v "$out:/output:Z" "$id" "$phase"
done
echo "Completed $action in $out/lab/study"
