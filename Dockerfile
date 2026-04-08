# 1. 使用 Debian 最新稳定版的精简镜像
FROM debian:bookworm-slim

# 2. 设置环境变量 (新增了 JAVA_HOME 路径)
ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    TZ=Asia/Shanghai \
    JAVA_HOME=/usr/lib/jvm/default-java

# 3. 安装必要的软件包
# default-jre-headless: 安装 Debian 当前默认的 Java 运行环境 (目前是 OpenJDK 17)，且不带 GUI 依赖
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        subversion \
        bash \
        curl \
        tzdata \
        default-jre-headless \
    && rm -rf /var/lib/apt/lists/* \
    && ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# 4. 创建 SVN 仓库的数据存放目录
RUN mkdir -p /var/opt/svn

# 5. 暴露 SVN 默认的 3690 端口
EXPOSE 3690

# 6. 设置容器启动时默认执行的命令
CMD ["/usr/bin/svnserve", "-d", "--foreground", "-r", "/var/opt/svn"]
