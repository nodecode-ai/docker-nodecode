# syntax=docker/dockerfile:1
# nodecode: a self-modifying Common Lisp coding agent - https://nodecode.ai
FROM debian:bookworm-slim

ARG NODECODE_VERSION=0.1.20
ARG NODECODE_BUILD=cd3f6f56f
ARG NODECODE_SHA256=1cf040f765eea0c3c04718750cca469bc1b1cf375ee0747d6fadaaf5055cf602

LABEL org.opencontainers.image.title="nodecode" \
      org.opencontainers.image.description="Nodecode: a self-modifying Common Lisp coding agent" \
      org.opencontainers.image.url="https://nodecode.ai" \
      org.opencontainers.image.documentation="https://nodecode.ai/docs" \
      org.opencontainers.image.source="https://github.com/nodecode-ai/docker-nodecode" \
      org.opencontainers.image.vendor="Foresight Labs" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.version="${NODECODE_VERSION}"

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates git libsqlite3-0 openssl \
 && rm -rf /var/lib/apt/lists/*

ADD --checksum=sha256:${NODECODE_SHA256} \
    https://github.com/nodecode-ai/nodecode/releases/download/v${NODECODE_VERSION}/nodecode-${NODECODE_BUILD}-x86_64-linux.tar.gz \
    /tmp/nodecode.tar.gz

RUN mkdir -p /opt/nodecode \
 && tar xzf /tmp/nodecode.tar.gz -C /opt/nodecode --strip-components=1 \
 && rm /tmp/nodecode.tar.gz \
 && ln -s /opt/nodecode/nodecode /usr/local/bin/nodecode \
 && useradd --create-home --uid 1000 --shell /bin/bash nodecode \
 && mkdir -p /work && chown nodecode:nodecode /work

USER nodecode
ENV HOME=/home/nodecode
WORKDIR /work
ENTRYPOINT ["nodecode"]
