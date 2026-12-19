# digest debian:trixie-slim (индекс, 2026-10-18). Обновлять вместе с Renovate.
FROM debian:trixie-slim@sha256:a29215f6a35e51e22adffa17f89e9d2ef06214e64a2bad10d765c46aea49f11f
RUN mkdir -p /root/.ssh && chmod 700 /root/.ssh
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    python3-pip \
    openssh-client \
    bash \
    curl \
    sshpass \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir --break-system-packages \
    ansible==14.5.0 \
    passlib==1.7.4 \
    boto3==1.43.114 \
    paramiko==3.5.1

RUN ansible-galaxy collection install ansible.posix:2.1.0

COPY scripts/prepare-ssh-keys.sh /usr/local/bin/prepare-ssh-keys
RUN chmod +x /usr/local/bin/prepare-ssh-keys