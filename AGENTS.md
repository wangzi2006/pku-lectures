# Project Notes

## Purpose

`pku-lectures` is a frozen public archive of the lecture board that operated at PKU and nearby areas.

## Run and verify

- Install and run: `npm ci`, then `npm run dev`.
- Frontend gates: `npm run lint`, `npm run typecheck`, `npm run build`.
- Bridge test: `node --test local_bridge/test_bridge.mjs`.
- Pipeline tests require Python 3.12 and `pipeline/requirements.txt`.

## Stack

- React 19 + TypeScript + vinext, exported as a static GitHub Pages site.
- Python pipelines and the local WeRSS bridge are retained only as historical implementation code.
- GitHub Pages serves the frozen site; no workflow crawls, imports, reviews, or writes data.

## Sources of truth

- `data/sources.json`: approved sources, including WeRSS `feedId` values.
- `config/policy.json`, `config/topics.json`, `config/regions.json`: filtering and display policy.
- `data/lectures.json`: published lectures; `data/candidates.json`: transient publication queue.
- `README.md`: public usage and operations contract.

## Safety and conventions

- Never commit API keys, GitHub tokens, WeChat cookies, QR sessions, or copied article bodies.
- Keep local credentials under `%LOCALAPPDATA%\pku-lectures`; only metadata and original links may reach Issues.
- Preserve short sequential IDs (`L001`, `S001`) and 0–1 confidence values.
- Do not run the crawler, WeChat importer, or local bridge unless the Owner explicitly reactivates the project.
- Preserve the current frontend and frozen data unless the Owner explicitly requests a change.

## Current state

- Automated lecture and WeChat updates stopped on 2026-12-05.
- `local_bridge/config.json` disables the bridge, and its installer only disables any legacy scheduled task.
- Pages deploys only after an explicit push to `main` or manual workflow dispatch.
