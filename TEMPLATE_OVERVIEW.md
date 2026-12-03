# Deploy and Host Doop on Railway

Doop is a multiplayer design canvas where people and AI agents can edit live through a browser and MCP. This community template builds Doop v0.17.0 from its upstream source and pairs it with private PostgreSQL 16.

## About Hosting Doop

Doop serves its web app, WebSockets and MCP endpoint on the Railway HTTPS domain. PostgreSQL stores accounts and canvas content. Uploads use a separate persistent volume. Headless Chromium renders screenshots, so allow about 1 GB of memory for the app on a small installation.

## Common Use Cases

- Collaborate on interface concepts and prototypes in a live canvas.
- Connect an MCP client to create and update frames with access you approve.
- Render frame screenshots for design feedback and handoffs.

## Dependencies for Doop Hosting

### Deployment Dependencies

- [Doop upstream source and docs](https://github.com/doop-design/doop)
- [Pinned Doop release](https://github.com/doop-design/doop/releases/tag/v0.17.0)
- [Template source and build instructions](https://github.com/RockinPaul/doop_railway_template)

### Implementation Details

Open the Doop service's generated domain and sign in as `owner@doop.invalid` with `DOOP_OWNER_PASSWORD` from its Railway variables. The service creates that account before the public listener starts. Email/password signup starts closed. Configure verified SMTP or a trusted identity provider before opening enrollment.

Doop uses port 4400, the `/healthz` readiness path and the `/app/data` volume. Postgres stays on the private network with its own volume. Session and encryption secrets are generated for each install. Preserve them with your backups. Anyone with an uploaded asset's direct URL can retrieve that asset.

## Why Deploy Doop on Railway?

Railway is a singular platform to deploy your infrastructure stack. Railway will host your infrastructure so you don't have to deal with configuration, while allowing you to vertically and horizontally scale it.

By deploying Doop on Railway, you are one step closer to supporting a complete full-stack application with minimal burden. Host your servers, databases, AI agents, and more on Railway.
