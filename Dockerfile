FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
    xfce4 \
    xfce4-goodies \
    xrdp \
    wget \
    curl \
    && rm -rf /var/lib/apt/lists/*

RUN sed -i 's/3389/13389/g' /etc/xrdp/xrdp.ini && \
    echo "startxfce4" > ~/.xsession

RUN wget https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 && \
    chmod +x cloudflared-linux-amd64

USER 1000

CMD xrdp-sesman && xrdp -n & ./cloudflared-linux-amd64 tunnel --url tcp://localhost:13389
