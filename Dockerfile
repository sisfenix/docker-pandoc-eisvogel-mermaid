# Imagem base do Pandoc (a versão "extra" inclui o TeX Live completo, necessário para o template Eisvogel)
FROM pandoc/extra:latest-ubuntu

# Evitar prompts interativos durante a instalação de pacotes
ENV DEBIAN_FRONTEND=noninteractive

# Instalar dependências básicas
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    nodejs \
    npm \
    fonts-lato \
    gnupg \
    && rm -rf /var/lib/apt/lists/*

# Adicionar repositório oficial do Google Chrome e instalá-lo (pois o chromium do Ubuntu exige snap, que quebra no docker)
RUN mkdir -p /etc/apt/keyrings && \
    curl -fsSL https://dl.google.com/linux/linux_signing_key.pub | gpg --dearmor -o /etc/apt/keyrings/google-chrome.gpg && \
    echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/google-chrome.gpg] http://dl.google.com/linux/chrome/deb/ stable main" > /etc/apt/sources.list.d/google-chrome.list && \
    apt-get update && apt-get install -y google-chrome-stable && \
    rm -rf /var/lib/apt/lists/*

# Instalar o filtro mermaid para pandoc via NPM
RUN npm install -g mermaid-filter

# Variáveis de ambiente para o Puppeteer
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true
ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/google-chrome-stable
ENV MERMAID_FILTER_FORMAT=pdf

# Hack para rodar o Google Chrome dentro do Docker como root
RUN mv /usr/bin/google-chrome-stable /usr/bin/google-chrome-stable-core && \
    echo '#!/bin/sh\n/usr/bin/google-chrome-stable-core --no-sandbox --disable-setuid-sandbox "$@"' > /usr/bin/google-chrome-stable && \
    chmod +x /usr/bin/google-chrome-stable

# Baixar e instalar o template Eisvogel
RUN mkdir -p /root/.local/share/pandoc/templates && \
    wget https://raw.githubusercontent.com/Wandmalfarbe/pandoc-latex-template/refs/heads/master/template-multi-file/eisvogel.latex -O /root/.local/share/pandoc/templates/eisvogel.latex

# Diretório padrão de trabalho ao rodar o contêiner
WORKDIR /workspace

# O comando padrão do contêiner será o pandoc
ENTRYPOINT ["pandoc"]
