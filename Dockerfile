FROM ubuntu:resolute@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd

ENV DEBIAN_FRONTEND=noninteractive 
ENV TZ=Etc/UTC

RUN apt-get update \
  && apt-get install -y --no-install-recommends \
  ca-certificates \
  git \
  mmdebstrap \
  squashfs-tools \
  sudo \
  tree \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /working \
  # mmdebstrap blows up with dash, so we revert to bash
  && rm /usr/bin/sh \
  && ln -s /usr/bin/bash /usr/bin/sh

WORKDIR /working