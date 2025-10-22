#!/bin/bash
# Aguarda o code-server iniciar
sleep 15

# Baixa e instala a extensão PlatformIO IDE
curl -fsSL https://github.com/platformio/platformio-vscode-ide/releases/latest/download/platformio-ide.vsix -o /tmp/platformio.vsix
code-server --install-extension /tmp/platformio.vsix

# Mantém o container rodando
tail -f /dev/null