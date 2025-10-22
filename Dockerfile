FROM ubuntu:22.04

# Evita prompts interativos
ENV DEBIAN_FRONTEND=noninteractive

# Instala dependências básicas
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    git \
    python3 \
    python3-pip \
    python3-venv \
    sudo \
    openssh-server \
    && rm -rf /var/lib/apt/lists/*

# Instala Node.js (necessário para code-server)
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash - \
    && apt-get install -y nodejs

# Instala code-server (VS Code Web)
RUN curl -fsSL https://code-server.dev/install.sh | sh

# Instala PlatformIO Core via pip
RUN pip3 install platformio

# Configura usuário
RUN useradd -m -s /bin/bash iotuser && \
    echo 'iotuser ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

USER iotuser
WORKDIR /home/iotuser

# Configura code-server
RUN mkdir -p .config/code-server
RUN echo "bind-addr: 0.0.0.0:8080\nauth: none" > .config/code-server/config.yaml

# Instala apenas a extensão Python
RUN code-server --install-extension ms-python.python

# Adiciona PlatformIO ao PATH
ENV PATH="/home/iotuser/.local/bin:$PATH"

# Cria workspace
RUN mkdir -p workspace

EXPOSE 8080

# Comando padrão simples
CMD ["code-server"]