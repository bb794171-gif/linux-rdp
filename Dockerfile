

FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
    xfce4 xfce4-goodies xrdp curl \
    && rm -rf /var/lib/apt/lists/*

RUN sed -i 's/3389/13389/g' /etc/xrdp/xrdp.ini && \
    echo "startxfce4" > ~/.xsession

RUN curl -sSL https://ngrok-agent.s3.amazonaws.com/ngrok.asc \
    | tee /etc/apt/trusted.gpg.d/ngrok.asc >/dev/null && \
    echo "deb https://ngrok-agent.s3.amazonaws.com buster main" \
    | tee /etc/apt/sources.list.d/ngrok.list && \
    apt update && apt install -y ngrok

RUN ngrok config add-authtoken 3EE5iYsNKv9TgdREDW3PyyhOfkC_BwfmAZwfYN5FnZAjvWHS

CMD xrdp-sesman && xrdp -n & ngrok tcp 13389

