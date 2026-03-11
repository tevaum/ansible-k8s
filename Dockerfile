FROM python:3.12-slim

ARG HELM_VERSION=v3.17.2
ARG TARGETARCH=amd64

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       openssh-client \
       curl \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL "https://get.helm.sh/helm-${HELM_VERSION}-linux-${TARGETARCH}.tar.gz" \
    | tar -xz --strip-components=1 -C /usr/local/bin "linux-${TARGETARCH}/helm"

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY requirements.yml .
RUN ansible-galaxy collection install -r requirements.yml

CMD ["ansible-playbook", "--version"]
