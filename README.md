# Doop on Railway

Doop is a multiplayer design canvas with live editing and an MCP endpoint. This community template builds [Doop v0.17.0](https://github.com/doop-design/doop/releases/tag/v0.17.0) from source and runs it with private PostgreSQL 16.

## First sign-in

Open the Doop service's generated HTTPS domain and choose **Sign in**. Use `owner@doop.invalid` and the generated `DOOP_OWNER_PASSWORD` from that service's Variables tab. Doop creates this owner once, before it accepts requests. Change the password in account settings to rotate it. Editing the bootstrap variable leaves existing accounts unchanged.

Email/password signup starts closed. An administrator can manage enrollment in **Admin → Sign-in**. Configure verified SMTP or a trusted identity provider before enabling public enrollment. Mail delivery requires SMTP. The bootstrap owner's reserved address cannot receive mail.

## Services

| Service | Source | Port | Data |
|---|---|---|---|
| Doop | This repo's [Dockerfile](Dockerfile), pinned upstream source | 4400, public HTTPS | `/app/data` for uploads |
| Postgres | [postgres/Dockerfile](postgres/Dockerfile), Railway PostgreSQL 16 | 5432, Railway private network | `/var/lib/postgresql/data` with `pgdata` beneath it |

The Doop domain serves the browser, authenticated MCP and collaboration WebSockets on one origin. Railway checks `/healthz` before routing traffic. Uploaded asset links under `/a/` are publicly readable by URL, including uploads associated with a private canvas.

## Deployment variables

| Service | Variable | Purpose |
|---|---|---|
| Doop | `DOOP_OWNER_PASSWORD` | Generated first-owner password |
| Doop | `BETTER_AUTH_SECRET` | Generated session and OAuth signing secret |
| Doop | `DOOP_ENCRYPTION_SEED` | Generated seed for the 32-byte key used to encrypt stored credentials |
| Doop | `BETTER_AUTH_URL` | Public origin derived from the Railway domain |
| Doop | `DATABASE_URL` | Private PostgreSQL connection using the database's generated password |
| Doop | `PORT` | HTTP and healthcheck port |
| Postgres | `POSTGRES_PASSWORD` | Generated database password |

Keep the database and app volumes, signing secret and encryption seed when redeploying. Changing the signing secret invalidates sessions. Changing the encryption seed makes existing encrypted credentials unreadable without the old key. Set `BETTER_AUTH_URL` to the new HTTPS origin explicitly if you switch to a custom domain.

Chromium runs in the Doop service for screenshots. Start with about 1 GB of app memory for a small installation and allow more for concurrent renders. This template leaves optional model accounts, OAuth providers, SMTP and object storage for the operator to configure.

## Upgrading and source

Back up both volumes before deploying a new Doop pin. Upstream migrations run before HTTP starts. Restoring an older app may require restoring its matching database backup as well.

The [Dockerfile](Dockerfile), [entrypoint](doop-entrypoint.sh) and [patch](doop-railway.patch) reproduce the shipped source and integration. Doop and this wrapper are distributed under [AGPL-3.0](LICENSE).
