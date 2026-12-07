# META

**META Version 0.3** — a ColdFusion proof-of-concept / demonstration metadata application, oriented around concepts from **ISO/IEC 11179** (Metadata registries).

Originally developed around **2007–2008**. This repository is a baseline Git import of a frozen Subversion working copy (original SVN history is not available).

## What it does

META is a web UI for managing metadata registry–style entities, including:

- Data elements (definitions, aliases, registration status history)
- Value domains and permissible values
- Entities and business architecture segments
- Information systems and standards packages
- Organizations, persons, and person types
- Users, user groups, and privileges
- Basic reports (e.g. data elements by org, registration status)

Default entry point: `index.cfm` (Mach-II front controller). Login: `index.cfm?event=login`.

## Stack

| Layer | Technology |
|--------|------------|
| Runtime (local) | Adobe ColdFusion **2018** via [CommandBox](https://commandbox.ortusbooks.com/) |
| Framework | [Mach-II](MachII/) 1.1.1 (vendored) |
| DI / beans | ColdSpring (vendored under `coldspring/`) |
| Model | Illudium-generated DAO / Gateway / Service / bean CFCs + Mach-II listeners |
| Database | Microsoft SQL Server (Docker Compose for local dev) |
| Datasource name | `META_DSN` (see `config/globalVars.cfm` + `.cfconfig.json`) |

## Prerequisites

1. Docker Desktop
2. [CommandBox](https://commandbox.ortusbooks.com/) (`box`) and a working JDK
3. Copy env file once: `cp .env.example .env` and set `MSSQL_SA_PASSWORD` (SQL Server complexity rules apply)

## Startup (local)

Run these from the project root. First-time CF start downloads the Adobe engine (large).

### 1. Environment

```bash
cp .env.example .env
# edit .env — set MSSQL_SA_PASSWORD (and DB_* if needed)
```

### 2. SQL Server container

```bash
docker compose up -d --build
docker compose ps
docker compose logs -f mssql   # Ctrl+C when healthy; optional
```

Stop later (keeps data volume):

```bash
docker compose down
```

Wipe database volume (destructive):

```bash
docker compose down -v
```

Connection from the host / CF:

| Setting | Value |
|---------|--------|
| Host | `127.0.0.1` (or `DB_HOST` in `.env`) |
| Port | `1433` (or `MSSQL_PORT`) |
| User | `sa` (or `DB_USERNAME`) |
| Password | `MSSQL_SA_PASSWORD` |
| Database | `META` (or `DB_DATABASE`) |

### 3. Create and seed the `META` database

Do **not** use `DDL/CREATE_META_DATABASE.SQL` as-is (hard-coded Windows `osql` / `xp_cmdshell` paths).

One-shot via `sqlcmd` in the container (password must match `.env`):

```bash
SQLCMD=/opt/mssql-tools18/bin/sqlcmd
# use the same password as MSSQL_SA_PASSWORD in .env
PASS='YOUR_SA_PASSWORD'

docker exec meta-sql mkdir -p /tmp/ddl
docker cp DDL/. meta-sql:/tmp/ddl/

docker exec meta-sql $SQLCMD -S localhost -U sa -P "$PASS" -C \
  -Q "IF DB_ID('META') IS NULL CREATE DATABASE META;"

for f in \
  META_NO_TRIGGERS.SQL \
  refTables.sql \
  nonRefTables.sql \
  entities.sql \
  busArchSegRefAndEnts.sql \
  permissionsAndUsers.sql \
  orgs.sql \
  person.sql \
  orgsAndPersonAssignments.sql \
  valueDomainAndPermissibleValues.sql \
  dataElements.sql
do
  echo "=== $f ==="
  docker exec meta-sql $SQLCMD -S localhost -U sa -P "$PASS" -C -d META -b -i "/tmp/ddl/$f"
done
```

Harmless noise on modern SQL Server: `VR_Active_Indicator` / `sp_bindrule` messages if the old `CREATE RULE` step was never run.

Skip this section on later starts if the named volume still has data.

### 4. ColdFusion (CommandBox)

```bash
box server start
```

- App: http://127.0.0.1:8080/index.cfm  
- Login (seeded): **admin** / **admin** (also `username` / `password`)

```bash
box server status
box server restart
box server stop
```

Mappings (`/META`, `/MachII`, `/coldspring`) and datasource `META_DSN` come from `server.json`, `.cfconfig.json`, and `Application.cfc` (env vars from `.env`).

### 5. Day-to-day (after first setup)

```bash
docker compose up -d
box server start
# browse http://127.0.0.1:8080/index.cfm
box server stop
docker compose down
```

## Repository layout

```
.
├── Application.cfc          # Extends Mach-II; boots ColdSpring on app start
├── index.cfm                # Front controller stub
├── config/
│   ├── mach-ii.xml          # Events, listeners, views, properties
│   ├── beanDefinitionFile.xml
│   └── globalVars.cfm       # DSN, titles, auth event allow-list
├── model/                   # Domain CFCs (per-entity folders)
├── views/                   # CFM views, controls, reports, CSS
├── filters/                 # App event filters (e.g. privileges)
├── plugins/                 # ColdSpring + authentication plugins, AJAX helper
├── MachII/                  # Mach-II framework
├── coldspring/              # ColdSpring beans package
├── DDL/                     # SQL Server schema + seed scripts
├── docker-compose.yml       # Local SQL Server (Docker Compose)
├── docker/mssql/Dockerfile  # SQL Server image for local dev
├── server.json              # CommandBox CF server (Adobe 2018)
├── .cfconfig.json           # Datasource + CF settings (env-substituted)
├── .env.example             # Template for local env vars
└── misc/workingNotes.txt    # Original developer setup notes
```

## Notes

- Docker SQL Server is local-dev scaffolding only; the app only sees SQL Server via `META_DSN`.
- Compose uses `platform: linux/amd64` (needed on Apple Silicon; fine on Intel).
- After ColdSpring bean XML changes, restart CF (`MACHII_CONFIG_MODE = -1`).
- `Application.HTTP_ROOT` still assumes a `/META` URL prefix for some AJAX remoting; adjust `config/globalVars.cfm` if remoting misses under CommandBox’s webroot.
- Seed passwords are plaintext (demo-era). Change them before any shared use.
- SQLTools: workspace connection **META Docker** prompts for the `sa` password (see `.vscode/settings.json`).

## Architecture notes

- **Mach-II** routes `event=` requests to listeners and views (`config/mach-ii.xml`).
- **ColdSpring** wires DAO / Gateway / Service beans; listeners typically call `application.beanFactory.getBean(...)`.
- **Remoting CFCs** under `model/**/remote.cfc` support AJAX-style UI calls.
- Privilege filters exist but are largely commented out in the event handlers; access control was incomplete in the original POC (see `misc/workingNotes.txt`).

## Source control history

This tree was an SVN working copy pointing at a now-unreachable server. Full Subversion revision history is **not** recoverable from the working copy alone. Git history starts with this baseline import. Legacy `.svn` directories are gitignored.

## Status

Revival / archaeology project: Git baseline, Docker SQL Server, CommandBox Adobe 2018, and seeded local login are working.

## License / provenance

Mach-II files include their own Apache License notices under `MachII/`. Application code is legacy project source; treat organizational ownership and redistribution accordingly.
