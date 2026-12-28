# 🌾 ARA 5577 · Cronista · Irrigação Eficiente

[![CI](https://github.com/allyxzs/ara5577/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5577/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5577/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5577/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5577/)

## Sobre
Agent local-first e trilíngue para **Irrigação Eficiente** no papel de **Cronista**. Conduza o dia: roteiro, boas-vindas e plano B.

- 🌾 Mapa de irrigação eficiente
- 🌾 Diário de irrigação eficiente
- 🌾 Perguntas sobre irrigação eficiente
- 🌾 Próximos passos em irrigação eficiente

## Print
![ARA 5577 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5577 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir órgãos oficiais e profissionais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5577.cr` with specs in `spec/ara5577_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
