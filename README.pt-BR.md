# Curador de Organização de Arquivos Digitais · ARA 5739

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5739/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5739/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Curador de Organização de Arquivos Digitais logo">

**Curador de organização de arquivos digitais com seleção comentada, critérios, rankings pessoais e recomendações locais.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Curador de organização de arquivos digitais com seleção comentada, critérios, rankings pessoais e recomendações locais. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Classifique pelo arquivo que você realmente tem: itens seus, datas e notas neste aparelho vencem qualquer top dez global, e nomes privados ficam privados.
- Arquivo digital se organiza por nome, não por esperança: data primeiro, assunto depois e uma pasta de entrada esvaziada toda semana.
- Progresso é informação, não pressão: uma semana de arquivo mais lenta é dado para o plano, e o cuidado com originais frágeis vem antes da pressa para o prazo.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre seu arquivo, nomes, datas ou você é enviado a lugar nenhum.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:57390> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Itens a classificar (pastas digitais)** = `44.0`
- **Já classificados** = `11.0`
- **Classificados por semana** = `2.0`
- **Semanas de curadoria** = `8.0`

Saídas:

- **Falta classificar**: `33.0`
- **Necessário por semana**: `4.12`
- **Projeção de classificados**: `27.0`
- **Progresso até aqui (%)**: `25.0`

```console
$ ./bin/ara5739 demo
Digital File Organization Curator
{"agent": "ara5739", "name": "Digital File Organization Curator", "inputs": [44.0, 11.0, 2.0, 8.0], "result": [33.0, 4.12, 27.0, 25.0]}
$ ./bin/ara5739 calculate 44.0 11.0 2.0 8.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interface web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara5739","port":57390}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seu arquivo, nomes e notas nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho. Arquivos pessoais e familiares ficam só neste aparelho: nomes, datas, digitalizações e notas nunca são enviados. Compartilhe só o que é seu compartilhar, com consentimento das pessoas vivas citadas. Arquivo digital se organiza por nome, não por esperança: data primeiro, assunto depois e uma pasta de entrada esvaziada toda semana.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs ligados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (57xx · Memória, Arquivos & Preservação Digital).
