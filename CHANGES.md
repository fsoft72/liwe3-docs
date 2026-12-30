# Changes

## 2026-12-30

- The documentation site is now hosted on Cloudflare as an assets-only Worker
  (`liwe3-docs`), serving `liwe.org` and `www.liwe.org`.
- Added `cloudflare.config.ts`, `package.json` (with the `cf` CLI) and `.gitignore`.
- `deploy.sh` no longer copies files over SSH: it builds with MkDocs in a local
  `.venv` and publishes with `cf deploy`.
- DNS: replaced the old `liwe.org` A record and `www` CNAME (server 195.201.38.210)
  with Worker custom domains; removed the unused `install.liwe.org` record.
