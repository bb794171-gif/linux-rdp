FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
    xfce4 \
    xfce4-goodies \
    xrdp \
    wget \
    sudo \
    curl \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash brahim && echo "brahim:Brahim12345" | chpasswd && adduser brahim sudo

RUN wget https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64.deb && \
    dpkg -i cloudflared-linux-amd64.deb

USER brahim
WORKDIR /home/brahim

CMD sudo service xrdp start && cloudflared tunnel --url tcp://localhost:3389
