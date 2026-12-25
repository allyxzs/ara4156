# Organizador de Higiene e Banho Pet · ARA 4156

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4156/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4156/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Organizador de Higiene e Banho Pet logo">

**Organizador de higiene e banho pet com fichas, registros, documentos e divisão de responsabilidades.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Organizador de higiene e banho pet com fichas, registros, documentos e divisão de responsabilidades. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Um lugar para os registros vence cinco conversas espalhadas: anote quem faz o quê e guarde os originais sob seu controle.
- Use só produtos feitos para a espécie do seu pet e pare se pele, orelhas ou olhos irritarem; coceira, odor ou feridas persistentes pedem veterinário, não outro banho.
- Progresso é informação, não pressão: uma semana mais lenta é dado para o plano, nunca falha de cuidado.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre seu pet ou você é enviado a lugar nenhum.

![Print da interface](assets/print.png)

## Como rodar

Você precisa do [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:41560> — inglês padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Registros para organizar** = `16.0`
- **Já organizado** = `5.0`
- **Organizado por semana** = `2.0`
- **Semanas para terminar** = `6.0`

Saídas:

- **Registros restantes**: `11.0`
- **Necessário por semana**: `1.83`
- **Projeção de organizados**: `16.0`
- **Organizado até aqui (%)**: `31.25`

```console
$ ./bin/ara4156 demo
Hygiene & Bathing Organizer
{"agent": "ara4156", "name": "Hygiene & Bathing Organizer", "inputs": [16.0, 5.0, 2.0, 6.0], "result": [11.0, 1.83, 16.0, 31.25]}
$ ./bin/ara4156 calculate 16.0 5.0 2.0 6.0 1
```

![Figura principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara4156","port":41560}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (inglês padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os testes prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Dados do seu pet e seus nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: não substitui o veterinário e não dá diagnóstico nem tratamento. Decisões de saúde são com o veterinário; numa emergência, procure atendimento veterinário imediatamente. Use só produtos feitos para a espécie do seu pet e pare se pele, orelhas ou olhos irritarem; coceira, odor ou feridas persistentes pedem veterinário, não outro banho.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (conta central com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs ligados, gráfico determinístico), a demo, um diff do gráfico e um build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (41xx · Pets, Animais Domésticos & Cuidado Animal).
