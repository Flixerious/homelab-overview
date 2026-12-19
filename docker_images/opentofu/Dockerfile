# digest debian:trixie-slim (индекс, 2026-10-18). Обновлять вместе с Renovate.
FROM debian:trixie-slim@sha256:a29215f6a35e51e22adffa17f89e9d2ef06214e64a2bad10d765c46aea49f11f

COPY package/1.12.5/tofu_1.12.5_amd64.deb /tmp/tofu.deb
RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates /tmp/tofu.deb && \
    rm /tmp/tofu.deb && \
    rm -rf /var/lib/apt/lists/*

COPY providers/ /root/.tofu.d/plugins/
COPY .tofurc    /root/.tofurc
