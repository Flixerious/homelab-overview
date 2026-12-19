FROM debian:trixie-slim@sha256:a29215f6a35e51e22adffa17f89e9d2ef06214e64a2bad10d765c46aea49f11f

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    python3-pip \
    ca-certificates \
    curl \
    unzip \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir --break-system-packages \
    ansible-lint==26.10.1 \
    yamllint==1.38.0 \
    codespell==2.4.3

COPY ./requirements.yml /tmp/requirements.yml
RUN ansible-galaxy collection install -r /tmp/requirements.yml && \
    rm /tmp/requirements.yml

RUN curl -fsSL -o /tmp/tofu.deb \
    https://github.com/opentofu/opentofu/releases/download/v1.12.5/tofu_1.12.5_amd64.deb && \
    apt-get update && \
    apt-get install -y --no-install-recommends /tmp/tofu.deb && \
    rm /tmp/tofu.deb && \
    rm -rf /var/lib/apt/lists/*

RUN curl -fsSL -o /tmp/tflint.zip \
    https://github.com/terraform-linters/tflint/releases/download/v0.64.0/tflint_linux_amd64.zip && \
    unzip -q /tmp/tflint.zip -d /usr/local/bin tflint && \
    rm /tmp/tflint.zip

RUN curl -fsSL -o /tmp/kubeconform.tar.gz \
    https://github.com/yannh/kubeconform/releases/download/v0.8.0/kubeconform-linux-amd64.tar.gz && \
    tar -xzf /tmp/kubeconform.tar.gz -C /usr/local/bin kubeconform

RUN curl -fsSL -o /tmp/kube-linter.tar.gz \
    https://github.com/stackrox/kube-linter/releases/download/v0.8.3/kube-linter-linux.tar.gz && \
    tar -xzf /tmp/kube-linter.tar.gz -C /usr/local/bin kube-linter && \
    rm /tmp/kubeconform.tar.gz /tmp/kube-linter.tar.gz

RUN curl -fsSL -o /tmp/gitleaks.tar.gz \
    https://github.com/gitleaks/gitleaks/releases/download/v8.30.1/gitleaks_8.30.1_linux_x64.tar.gz && \
    tar -xzf /tmp/gitleaks.tar.gz -C /usr/local/bin gitleaks && \
    rm /tmp/gitleaks.tar.gz

RUN curl -fsSL -o /usr/local/bin/hadolint \
    https://github.com/hadolint/hadolint/releases/download/v2.15.1/hadolint-linux-x86_64 && \
    chmod +x /usr/local/bin/hadolint
