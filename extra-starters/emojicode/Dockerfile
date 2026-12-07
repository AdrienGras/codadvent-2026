# Emojicode 1.0 beta 2 (2019) : binaire officiel de la release GitHub.
# Il a été compilé pour une glibc et une ncurses d'époque (libtinfo.so.5) :
# Ubuntu 18.04 les fournit, d'où l'image de base.
FROM ubuntu:18.04

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl g++ libtinfo5 zlib1g make \
 && rm -rf /var/lib/apt/lists/*

ARG EMOJICODE_URL=https://github.com/emojicode/emojicode/releases/download/v1.0-beta.2/Emojicode-1.0-beta.2-Linux-x86_64.tar.gz
ARG EMOJICODE_SHA256=c2e4a8ec156c198a80d844e747ce71c9d34efd54a2c5f3b6a116470d0cb8ef0f

# Même emplacement que l'installateur officiel (install.sh), sans son interactivité.
RUN curl -fsSL -o /tmp/emojicode.tgz "$EMOJICODE_URL" \
 && echo "$EMOJICODE_SHA256  /tmp/emojicode.tgz" | sha256sum -c - \
 && tar xzf /tmp/emojicode.tgz -C /tmp \
 && cd /tmp/Emojicode-1.0-beta.2-Linux-x86_64 \
 && install -m755 emojicodec /usr/local/bin/emojicodec \
 && mkdir -p /usr/local/EmojicodePackages /usr/local/include/emojicode \
 && cp -r packages/. /usr/local/EmojicodePackages/ \
 && cp -r include/. /usr/local/include/emojicode/ \
 && rm -rf /tmp/emojicode.tgz /tmp/Emojicode-1.0-beta.2-Linux-x86_64

ENV LANG=C.UTF-8
WORKDIR /src
