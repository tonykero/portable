FROM fedora:43 AS build

RUN dnf install -y zig cmake make

WORKDIR /work
COPY . .

ENV CC="/usr/bin/zig cc -target x86_64-linux-gnu"
ENV CXX="/usr/bin/zig cc -target x86_64-linux-gnu"

RUN cmake -B build_x64-linux && cmake --build build_x64-linux --config Release

ENV CC="/usr/bin/zig cc -target x86_64-macos-none"
ENV CXX="/usr/bin/zig cc -target x86_64-macos-none"

RUN cmake -B build_x64-macos && cmake --build build_x64-macos --config Release

ENV CC="/usr/bin/zig cc -target x86_64-windows-gnu"
ENV CXX="/usr/bin/zig cc -target x86_64-windows-gnu"

RUN cmake -B build_x64-windows && cmake --build build_x64-windows --config Release

FROM fedora:43 AS test-windows

RUN sudo dnf config-manager addrepo --from-repofile=https://dl.winehq.org/wine-builds/fedora/43/winehq.repo
RUN sudo dnf install -y winehq-stable

ENV PATH=/opt/wine-stable/bin:${PATH}

WORKDIR /work
COPY --from=build /work/build_64-windows/main/main /work/main.exe
RUN wine /work/main.exe


FROM ubuntu:noble AS test-macos

ENV DEBIAN_FRONTEND=noninteractive
RUN apt update && apt install -y --no-install-recommends curl unzip ca-certificates

RUN mkdir -p /tmp/downloads && \
    curl -SL https://github.com/darlinghq/darling/releases/download/v0.1.20260222/debs_20260222.zip -o /tmp/downloads/debs.zip && \
    unzip -d /tmp /tmp/downloads/debs.zip

RUN apt install -y libfuse2t64 libc6 libc6-i386 xdg-user-dirs libxrandr2 libavcodec60 libavformat60  libcairo2 libegl1 libfontconfig1 libfreetype6 libgif7 libpulse0 libxcursor1 libxkbfile1 libjpeg8 libglu1 libgl1
RUN dpkg -i /tmp/debs/darling*.deb

ENV DPREFIX=/root/overlay/.darling
WORKDIR /work
COPY --from=build /work/build_x64-macos/main/main /work/main

SHELL ["darling", "shell", "/bin/bash", "-c"]
RUN --mount=type=tmpfs,target=/root/overlay \
    --security=insecure \
    ./main