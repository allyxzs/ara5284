# 👕 ARA 5284 · Curador · Moda Circular

[![CI](https://github.com/allyxzs/ara5284/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5284/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5284/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5284/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5284/)

## Sobre
Agent local-first e trilíngue para **Moda Circular** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 👕 Fundamentos de moda circular
- 👕 Plano semanal de moda circular
- 👕 Checklist de moda circular
- 👕 Notas de moda circular

## Print
![ARA 5284 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5284 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir normas e serviços oficiais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5284.cr` with specs in `spec/ara5284_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
