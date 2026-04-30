FROM fedora:43 AS build-linux
RUN dnf install -y go
WORKDIR /work
COPY . .

RUN GOARCH=amd64 GOOS=linux go build -o amd64-linux-main ./main
RUN GOARCH=amd64 GOOS=windows go build -o amd64-windows-main ./main
RUN GOARCH=arm64 GOOS=darwin go build -o aarch64-darwin-main ./main