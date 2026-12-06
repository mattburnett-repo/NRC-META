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

Default entry point: `index.cfm` (Mach-II front controller). Login screen: `index.cfm?event=login`.

## Stack

| Layer | Technology |
|--------|------------|
| Runtime | ColdFusion MX 7+ (Mach-II 1.1.1 requirement); later Adobe CF may work with effort |
| Framework | [Mach-II](MachII/) 1.1.1 (vendored) |
| DI / beans | ColdSpring (vendored under `coldspring/`) |
| Model | Illudium-generated DAO / Gateway / Service / bean CFCs + Mach-II listeners |
| Database | Microsoft SQL Server |
| Datasource name | `META_DSN` (see `config/globalVars.cfm`) |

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
└── misc/workingNotes.txt    # Original developer setup notes
```

## Prerequisites

1. A ColdFusion engine (Adobe ColdFusion preferred for this vintage; Lucee is unproven here)
2. Microsoft SQL Server (Express is fine)
3. Ability to set CF Admin **mappings** and a **datasource**

## Database setup

Do **not** rely on `DDL/CREATE_META_DATABASE.SQL` as-is — it shells out via `xp_cmdshell` / `osql` with hard-coded machine paths.

Recommended order:

1. Create database `META`
2. Run `DDL/META_NO_TRIGGERS.SQL` (schema)
3. Run seed / data scripts in roughly this order:
   - `refTables.sql`
   - `nonRefTables.sql`
   - `entities.sql`
   - `busArchSegRefAndEnts.sql`
   - `permissionsAndUsers.sql`
   - `orgs.sql`
   - `person.sql`
   - `orgsAndPersonAssignments.sql`
   - `valueDomainAndPermissibleValues.sql`
   - `dataElements.sql`

Note: scripts use SQL Server features such as `IDENTITY`, `GO`, and (in the create script) `CREATE RULE`. Newer SQL Server versions may need small DDL adjustments.

### Seed login

From `DDL/permissionsAndUsers.sql`:

| Username | Password |
|----------|----------|
| `admin`  | `admin`  |
| `username` | `password` |

Passwords are stored in plaintext (demo-era). Change them before any shared or production use.

## ColdFusion Admin setup

1. **Mappings**
   - `/META` → this project root
   - `/MachII` → `{project}/MachII`
   - Ensure `coldspring.*` resolves (map `/coldspring` → `{project}/coldspring`, or equivalent custom-tag / component path)

2. **Datasource**
   - Name: `META_DSN`
   - Point at the `META` SQL Server database

3. **Web path**
   - Deploy so the app is reachable under `/META` (see `Application.HTTP_ROOT` in `config/globalVars.cfm`)

## Application config to fix before first run

In `config/mach-ii.xml`, property `ColdSpringComponentsLocation` still points at an old Windows absolute path. Update it to the real path of:

`config/beanDefinitionFile.xml`

ColdSpring beans load in `onApplicationStart`. After changing the bean definition file, **restart the CF service** (or fully reinit the application). Config mode is set to never auto-reload (`MACHII_CONFIG_MODE = -1` in `Application.cfc`).

## Running

1. Complete DB + CF Admin steps above  
2. Fix `ColdSpringComponentsLocation`  
3. Browse to `http://localhost/META/index.cfm` (adjust host/path to your server)  
4. Log in with a seed user  

## Architecture notes

- **Mach-II** routes `event=` requests to listeners and views (`config/mach-ii.xml`).
- **ColdSpring** wires DAO / Gateway / Service beans; listeners typically call `application.beanFactory.getBean(...)`.
- **Remoting CFCs** under `model/**/remote.cfc` support AJAX-style UI calls.
- Privilege filters exist but are largely commented out in the event handlers; access control was incomplete at the time of the original POC (see `misc/workingNotes.txt`).

## Source control history

This tree was an SVN working copy pointing at a now-unreachable server (`192.168.2.29`). Full Subversion revision history is **not** recoverable from the working copy alone. Git history starts with this baseline import. Legacy `.svn` directories are gitignored.

## Status

Revival / archaeology project: baseline is under Git; standing up a modern CF + SQL Server environment and validating runtime behavior is ongoing.

## License / provenance

Mach-II files include their own Apache License notices under `MachII/`. Application code is legacy project source; treat organizational ownership and redistribution accordingly.
