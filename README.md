# Xente Developer Documentation

Source for the Xente developer docs, built with [Mintlify](https://mintlify.com). Site configuration and navigation live in `docs.json`.

## Local preview

```
npm i -g mint
mint dev
```

Run it from the repository root (where `docs.json` is).

## Layout

- `start/`, `make-payments/`, `collect-payments/`: integration guides
- `api-reference/`: one page per API endpoint

The API contract is published at https://api.xente.co/swagger/index.html. Keep request and response fields in the API reference in step with it.

## Publishing

Changes pushed to the default branch are deployed automatically. Pull requests get a preview link.
