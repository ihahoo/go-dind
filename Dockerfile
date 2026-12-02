ARG GO_IMAGE=golang:1.26.11-alpine3.23
FROM ${GO_IMAGE}

RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.tuna.tsinghua.edu.cn/g' /etc/apk/repositories \
    && apk add --no-cache docker openssh-client make
