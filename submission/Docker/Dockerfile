FROM scratch
ADD rootfs.tar /
ENV PATH=/usr/bin:/bin LC_ALL=C PYTHONDONTWRITEBYTECODE=1 SYSFS_PATH=/sys HOME=/tmp
WORKDIR /lab/study
USER 1000:1000
ENTRYPOINT ["/bin/bash","/lab/study/launch.sh"]
CMD ["all"]
