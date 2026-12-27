# Curador de Organización de Archivos Digitales · ARA 5739

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5739/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5739/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Curador de Organización de Archivos Digitales logo">

**Curador de organización de archivos digitales con selección comentada, criterios, rankings personales y recomendaciones locales.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Curador de organización de archivos digitales con selección comentada, criterios, rankings personales y recomendaciones locales. La demo es offline y determinista: misma entrada, misma salida, siempre.

- Clasifica por el archivo que realmente tienes: elementos tuyos, fechas y notas en este dispositivo vencen a cualquier top diez global, y los nombres privados quedan privados.
- El archivo digital se organiza por nombre, no por esperanza: fecha primero, asunto después y una carpeta de entrada vaciada cada semana.
- El progreso es información, no presión: una semana de archivo más lenta es un dato para el plan, y el cuidado con originales frágiles va antes que la prisa por el plazo.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre tu archivo, nombres, fechas o ti se envía a ningún lugar.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:57390> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinista)

Entradas (ver `exemplo/entrada.json`):

- **Elementos por clasificar (carpetas digitales)** = `44.0`
- **Ya clasificados** = `11.0`
- **Clasificados por semana** = `2.0`
- **Semanas de curaduría** = `8.0`

Salidas:

- **Falta clasificar**: `33.0`
- **Necesario por semana**: `4.12`
- **Proyección de clasificados**: `27.0`
- **Progreso hasta aquí (%)**: `25.0`

```console
$ ./bin/ara5739 demo
Digital File Organization Curator
{"agent": "ara5739", "name": "Digital File Organization Curator", "inputs": [44.0, 11.0, 2.0, 8.0], "result": [33.0, 4.12, 27.0, 25.0]}
$ ./bin/ara5739 calculate 44.0 11.0 2.0 8.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interfaz web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara5739","port":57390}` |
| `GET /api/demo` | Demo determinista en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tu archivo, nombres y notas nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo. Los archivos personales y familiares quedan solo en este dispositivo: nombres, fechas, escaneos y notas nunca se suben. Comparte solo lo que es tuyo compartir, con consentimiento de las personas vivas nombradas. El archivo digital se organiza por nombre, no por esperanza: fecha primero, asunto después y una carpeta de entrada vaciada cada semana.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Parte de la familia ARA (57xx · Memoria, Archivos y Preservación Digital).
