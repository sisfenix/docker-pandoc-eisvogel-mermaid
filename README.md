# Docker Pandoc + Eisvogel + Mermaid

Este projeto fornece um ambiente Dockerizado pronto para uso para converter arquivos Markdown em documentos PDF de alta qualidade. Ele utiliza o poderoso conversor **Pandoc**, o elegante template **Eisvogel**, e suporta a renderização de diagramas **Mermaid** nativamente.

## Recursos Incluídos na Imagem

A imagem Docker é baseada no `pandoc/extra` (Ubuntu), o que garante que uma instalação completa do TeX Live esteja disponível. Além disso, a imagem foi customizada com:

*   **Template Eisvogel:** O template `eisvogel.latex` é baixado e configurado automaticamente.
*   **Mermaid Filter:** O pacote NPM `mermaid-filter` está instalado, permitindo renderizar blocos de código mermaid (````mermaid ````) do Markdown diretamente para o PDF.
*   **Google Chrome:** O Google Chrome (necessário pelo Puppeteer para renderizar os diagramas Mermaid) está instalado e configurado para rodar perfeitamente dentro do ambiente Docker.
*   **Fontes:** A fonte Lato (`fonts-lato`) está incluída.

## Pré-requisitos

*   [Docker](https://docs.docker.com/get-docker/) instalado na sua máquina.

## Instalação (Construindo a Imagem)

Faça o clone do repositório ou baixe os arquivos para um diretório local. Em seguida, navegue até a pasta do projeto via terminal e execute o comando abaixo para construir a imagem Docker:

```bash
docker build -t pandoc-eisvogel-mermaid .
```

Este comando criará uma imagem local chamada `pandoc-eisvogel-mermaid`.

## Como Usar (Gerando o Documento)

Com a imagem construída, você pode gerar seus PDFs executando o contêiner e mapeando a pasta atual (`${PWD}`) para dentro dele. O contêiner usa o `pandoc` como *entrypoint*.

**Comando de exemplo:**

```bash
docker run --rm -v "${PWD}:/workspace" pandoc-eisvogel-mermaid documento.md -o documento.pdf --template eisvogel --filter mermaid-filter
```

**Explicando os parâmetros:**
*   `--rm`: Remove o contêiner automaticamente após a execução.
*   `-v "${PWD}:/workspace"`: Mapeia o diretório atual da sua máquina (onde está o seu `.md`) para o diretório `/workspace` dentro do contêiner.
*   `pandoc-eisvogel-mermaid`: O nome da imagem que construímos.
*   `documento.md`: O nome do arquivo de origem Markdown.
*   `-o documento.pdf`: O nome do arquivo PDF de saída.
*   `--template eisvogel`: Instrui o Pandoc a utilizar o template Eisvogel.
*   `--filter mermaid-filter`: Ativa o filtro para converter os diagramas Mermaid.

## Exemplo de Markdown com Mermaid

Para testar, crie um arquivo chamado `documento.md` com o seguinte conteúdo:

```markdown
---
title: "Exemplo de Documento"
author: "Seu Nome"
date: "2026-06-23"
...

# Introdução

Este é um documento de teste para demonstrar a integração do Pandoc, template Eisvogel e diagramas Mermaid.

## Exemplo de Diagrama

Abaixo temos um fluxograma gerado com Mermaid:

```mermaid
graph TD;
    A-->B;
    A-->C;
    B-->D;
    C-->D;
```
```

E então rode o comando de geração citado na seção "Como Usar".
