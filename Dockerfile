FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    xfce4 xfce4-goodies xrdp \
    && rm -rf /var/lib/apt/lists/*

RUN sed -i 's/3389/13389/g' /etc/xrdp/xrdp.ini && \
    echo "startxfce4" > ~/.xsession

# هذا الكود سيشغل الـ xrdp مباشرة
CMD xrdp-sesman && xrdp -n
