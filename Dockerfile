FROM debian:bookworm-slim

ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    TZ=Asia/Shanghai \
    JAVA_HOME=/usr/lib/jvm/default-java

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        subversion \
        bash \
        ca-certificates \
        curl \
        wget \
        tzdata \
        default-jre-headless \
        python3 \
        python3-pip \
        python3-venv \
        nodejs \
        npm \
        git \
        openssh-client \
        jq \
        perl \
        unzip \
        zip \
        tar \
        gzip \
        xz-utils \
        procps \
        iproute2 \
        iputils-ping \
        dnsutils \
        netcat-openbsd \
        vim-tiny \
        less \
        rsync \
        cron \
        logrotate \
    && rm -rf /var/lib/apt/lists/* \
    && ln -snf /usr/share/zoneinfo/$TZ /etc/localtime \
    && echo $TZ > /etc/timezone

RUN mkdir -p /var/opt/svn

EXPOSE 3690

CMD ["/usr/bin/svnserve", "-d", "--foreground", "-r", "/var/opt/svn"]
