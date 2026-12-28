# Changelog

## 2026-12-28

- Update Doop to v0.20.0 (folders and user groups, frame statuses, page search, faster canvases).
- Follow upstream's image: Node 26.15.1 (CVE-2026-143945) and Ghostscript for print export.
- Port the owner-seeding, closed-signup and mail-log patch to upstream's new server layout.

## 2026-12-03

- Build the Doop v0.17.0 server and client from upstream with system Chromium.
- Seed one administrator and close email/password signup before public traffic.
- Deploy PostgreSQL 16 privately and preserve database and upload files on separate volumes.

## Upgrading an existing deployment

Back up both Railway volumes and retain the generated app secrets. Doop migrates the database before serving HTTP. Check login, collaboration and existing uploads after updating. For a downgrade, restore the matching pre-upgrade data if the new version ran migrations.
