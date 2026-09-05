# Agent Bootstrap - criomos-horizon-config

This repository contains pan-horizon authored `HorizonConfiguration` data
consumed by Horizon's typed composer alongside per-cluster
`cluster-definition.datom` files.

## Required Reading

1. This repo's `ARCHITECTURE.md`

## Scope

This repo owns facts that are true for the whole LiGoldragon CriomOS
horizon, not for one cluster:

- internal DNS suffix;
- public DNS suffix;
- temporary exact IPv4 LAN, until the IPv6-first network design lands.

Per-cluster node data, users, trust, key material, provider selections,
and secrets stay in cluster repositories such as `goldragon`.

## Rules

- Typed Datom is the authored data format.
- Do not put cluster-specific data here.
- Do not put CriomOS runtime defaults or catalogs here.
- Use `jj` for all version-control operations.

<!-- BEGIN BEADS INTEGRATION v:1 profile:minimal hash:ca08a54f -->
## Beads Issue Tracker

This project uses **bd (beads)** for issue tracking. Run `bd prime` to see full workflow context and commands.

### Quick Reference

```bash
bd ready              # Find available work
bd show <id>          # View issue details
bd update <id> --claim  # Claim work
bd close <id>         # Complete work
```

### Rules

- Use `bd` for ALL task tracking — do NOT use TodoWrite, TaskCreate, or markdown TODO lists
- Run `bd prime` for detailed command reference and session close protocol
- Use `bd remember` for persistent knowledge — do NOT use MEMORY.md files

## Session Completion

**When ending a work session**, you MUST complete ALL steps below. Work is NOT complete until `git push` succeeds.

**MANDATORY WORKFLOW:**

1. **File issues for remaining work** - Create issues for anything that needs follow-up
2. **Run quality gates** (if code changed) - Tests, linters, builds
3. **Update issue status** - Close finished work, update in-progress items
4. **PUSH TO REMOTE** - This is MANDATORY:
   ```bash
   git pull --rebase
   bd dolt push
   git push
   git status  # MUST show "up to date with origin"
   ```
5. **Clean up** - Clear stashes, prune remote branches
6. **Verify** - All changes committed AND pushed
7. **Hand off** - Provide context for next session

**CRITICAL RULES:**
- Work is NOT complete until `git push` succeeds
- NEVER stop before pushing - that leaves work stranded locally
- NEVER say "ready to push when you are" - YOU must push
- If push fails, resolve and retry until it succeeds
<!-- END BEADS INTEGRATION -->

## Protos estate status

Protos estate scope: out of scope
Stack: not applicable
Role: operating-system data
This is scope metadata, not a stack.
