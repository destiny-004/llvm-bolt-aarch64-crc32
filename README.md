# 基于 LLVM BOLT 的 AArch64 CRC32 查表循环优化

系统优化课程项目 · 郑雅昀 · 51295903137

**[下载完整提交包（ZIP，约 226 MiB）](https://github.com/destiny-004/llvm-bolt-aarch64-crc32/releases/download/v1.0.0/bolt-crc32-submission.zip)**　·　[在线查看设计报告](submission/51295903137-郑雅昀-系统优化.pdf)　·　[查看代码补丁](submission/Patch/bolt-aarch64-crc.patch)　·　[复现说明](submission/README.md)

请从上方链接下载完整 ZIP，解压后可离线使用。GitHub 自动生成的 Source code 压缩包和普通 Git 克隆均不包含 Docker 镜像。

## 项目内容

本项目在 LLVM BOLT 提交 `51c50a79a272` 上增加了默认关闭的 `--aarch64-fold-crc-table` 选项。通过检查热点循环、只读查找表和寄存器使用情况，在满足条件时用 AArch64 硬件 CRC 指令替换逐字节查表或八路切片计算。

| 交付内容 | 入口 |
|---|---|
| 设计文档 | [课程实验报告 PDF](submission/51295903137-郑雅昀-系统优化.pdf) |
| 代码实现 | [BOLT 补丁及回归用例](submission/Patch/bolt-aarch64-crc.patch) |
| Docker 镜像 | [正式发布页](https://github.com/destiny-004/llvm-bolt-aarch64-crc32/releases/tag/v1.0.0)中的 `bolt-crc32-submission.zip`，含主线与补丁版 BOLT、测试负载、输入数据和脚本 |
| 实验数据 | [21 项配置结果](submission/Data/final-docker/report/raw/overview.csv) · [原始记录](submission/Data/final-docker/report/raw/) · [数据核对脚本](submission/Data/verify.py) |

## 快速核对

在**完整提交包解压后的目录**中运行以下命令。复算实验数据只需要 Python 3.8 或更高版本的标准库。

```bash
sha256sum -c --quiet SHA256SUMS
python3 Data/verify.py
```

在支持 CRC32、可采集用户态硬件事件的 Linux AArch64 主机上，进入解压目录中的 Docker 文件夹，按需选择一种模式。

```bash
cd Docker
bash run.sh quick   # 环境和代表性任务检查
bash run.sh check   # 完整功能验证
bash run.sh full    # 完整实验，含性能测量和结果汇总
```

完整 ZIP 的 SHA-256 为 `fd80eef284a09d6678dc7c40e1166b685bee394b09012a351853cd7714d9fab4`。
