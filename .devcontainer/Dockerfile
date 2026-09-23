FROM nvidia/cuda:13.3.1-devel-ubuntu26.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    curl \
    git \
    wget \
    cmake \
    ninja-build \
    meson \
    pkg-config \
    sudo \
    lsb-release \
    gnupg \
    software-properties-common \
    ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN apt-get update && apt-get install -y \
    clang-22 \
    clangd-22 \
    clang-tidy-22 \
    clang-format-22 \
    libc++-22-dev \
    libc++abi-22-dev \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN update-alternatives --install /usr/bin/clang clang /usr/bin/clang-22 100 \
--slave /usr/bin/clang++ clang++ /usr/bin/clang++-22 \
--slave /usr/bin/clangd clangd /usr/bin/clangd-22 \
--slave /usr/bin/clang-tidy clang-tidy /usr/bin/clang-tidy-22 \
--slave /usr/bin/clang-format clang-format /usr/bin/clang-format-22

RUN curl -L https://github.com/boyter/scc/releases/download/v3.7.0/scc_Linux_x86_64.tar.gz \
    | tar -xzf - -C /usr/local/bin/ scc
RUN chmod +x /usr/local/bin/scc

USER ubuntu
WORKDIR /workspace
