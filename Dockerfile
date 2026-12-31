FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e AS builder
RUN apk add --no-cache git
WORKDIR /code
ARG GVM_REVISION=b563c7227f9a3b829cee09544b611fab0937fb48
RUN git init /code/gvm && \
    git -C /code/gvm fetch --depth 1 https://github.com/soulteary/gvm.git "${GVM_REVISION}" && \
    git -C /code/gvm checkout --detach FETCH_HEAD && \
    test "$(git -C /code/gvm rev-parse HEAD)" = "${GVM_REVISION}" && \
    test -s /code/gvm/bin/gvm

FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
COPY --from=builder /code/gvm /gvm
CMD ["tail", "-f", "/dev/null"]
