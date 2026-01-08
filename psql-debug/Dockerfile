# Hafif bir imaj için Alpine Linux kullanıyoruz
FROM alpine:3.19

# 1. Gerekli araçların yüklenmesi (psql + Network tools)
RUN apk update && apk add --no-cache \
    postgresql16-client \
    curl \
    wget \
    bind-tools \
    net-tools \
    iputils \
    iproute2 \
    tcpdump \
    nmap \
    iperf3 \
    mtr \
    busybox-extras \
    openssl \
    bash

# Dosyayı /root yerine genel erişime açık /opt gibi bir dizine koyuyoruz
WORKDIR /opt
COPY COMMANDs.md /opt/COMMANDs.md

# OpenShift için yetkilendirme: Dizini root grubuna veriyoruz (OpenShift standardıdır)
RUN chgrp -R 0 /opt && \
    chmod -R g=u /opt && \
    chmod 644 /opt/COMMANDs.md

# Giriş mesajı (Herkesin okuyabildiği /etc/profile içinde kalabilir)
RUN echo "echo '********************************************'" >> /etc/profile && \
    echo "echo '* Komutlar --> /opt/COMMANDs.md içerisindedir'" >> /etc/profile && \
    echo "echo '********************************************'" >> /etc/profile

# Pod'un kapanmaması için
CMD ["sleep", "infinity"]