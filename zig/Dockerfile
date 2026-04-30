FROM fedora:43 AS build-linux
RUN dnf install -y zig
WORKDIR /work
COPY . .

RUN zig build -Dtarget=x86_64-linux-gnu
RUN zig build -Dtarget=x86_64-windows-msvc
RUN zig build -Dtarget=aarch64-macos-none