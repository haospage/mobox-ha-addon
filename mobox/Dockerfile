ARG BUILD_FROM=ghcr.io/home-assistant/amd64-base:3.21
ARG BUILD_ARCH=amd64
ARG MOBOX_IMAGE=ghcr.io/haospage/mobox-agent:latest

FROM ${MOBOX_IMAGE} AS mobox-bin

FROM ${BUILD_FROM}
RUN apk add --no-cache ca-certificates jq iproute2 iptables iputils-ping tzdata && \
    mkdir -p /data /tmp/mobox

COPY --from=mobox-bin /usr/bin/mobox-agent /usr/bin/mobox-agent
COPY --from=mobox-bin /usr/bin/frpc /usr/bin/frpc
COPY --from=mobox-bin /usr/bin/easytier-core /usr/bin/easytier-core
COPY --from=mobox-bin /usr/bin/easytier-cli /usr/bin/easytier-cli
COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
