FROM ghcr.io/brig-sh/herdr-stock:latest

ARG PI_VERSION=1.6.0

ENV LANG=en_US.UTF-8 \
    LC_ALL=en_US.UTF-8 \
    PATH="/root/.local/share/mise/shims:${PATH}"

RUN install -dm 755 /etc/apt/keyrings \
 && curl -fsSL https://mise.jdx.dev/gpg-key.pub > /etc/apt/keyrings/mise-archive-keyring.asc \
 && echo "deb [signed-by=/etc/apt/keyrings/mise-archive-keyring.asc arch=$(dpkg --print-architecture)] https://mise.jdx.dev/deb stable main" > /etc/apt/sources.list.d/mise.list \
 && apt-get update && apt-get install -y --no-install-recommends \
      fd-find ripgrep mise locales \
 && sed -i 's/^# *\(en_US.UTF-8 UTF-8\)/\1/' /etc/locale.gen \
 && locale-gen en_US.UTF-8 \
 && rm -rf /var/lib/apt/lists/* \
 && ln -sf "$(command -v fdfind)" /usr/local/bin/fd \
 && mise --version \
 && npm install -g @earendil-works/pi-coding-agent@${PI_VERSION} \
 && npm cache clean --force \
 && rm -rf /root/.npm /tmp/* \
 && pi --version \
 && sed -i 's/^AllowAgentForwarding no$/AllowAgentForwarding yes/' /etc/ssh/sshd_config.d/herdr.conf \
 && sed -i 's/^AllowTcpForwarding no$/AllowTcpForwarding remote/' /etc/ssh/sshd_config.d/herdr.conf \
 && ssh-keyscan -t ed25519 github.com >> /etc/ssh/ssh_known_hosts
