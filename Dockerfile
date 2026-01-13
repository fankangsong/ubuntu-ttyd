FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# 基础依赖
RUN apt-get update && \
    apt-get install -y \
      bash \
      curl \
      ca-certificates \
      vim \
      iputils-ping \
      openssh-client \
      sudo \
      passwd && \
    rm -rf /var/lib/apt/lists/*

# 安装官方静态版 ttyd（替换系统版本）
RUN curl -L \
      https://github.com/tsl0922/ttyd/releases/latest/download/ttyd.x86_64 \
      -o /usr/local/bin/ttyd && \
    chmod +x /usr/local/bin/ttyd

# 验证版本（构建期失败比运行期失败好）
RUN ttyd --version

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]