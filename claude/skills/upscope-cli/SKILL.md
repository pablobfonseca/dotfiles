---
name: upscope-cli
description: Use before running any `upscope` command (the Upscope dev-environment CLI for docker, database, build, machine and worktree commands). Explains how to get help without executing a command and how to find the commands a project defines.
---

# upscope CLI

`upscope` drives the dev environment of every Upscope project. Projects run in docker on a remote dev machine, not on this computer. Never call `docker` or `docker compose` directly. Use `upscope`.

## Get help without running anything

- Use `upscope help <command path>`, for example `upscope help tm db setup`. This form never executes a command, on any version.
- `upscope <alias> --help` and `upscope <alias> <group> --help` list subcommands. They are safe.
- Do not append `--help` to a project command to see what it does. Old versions of the CLI execute the command. Use `upscope help <command path>` instead.
- Project commands forward their flags to the underlying tool. To send `--help` to that tool, write `upscope <alias> <command> -- --help`.
- `docker`, `docker:<service>` and `prune` forward `--help` to docker, which prints docker's own help.

## Find the right command

- `upscope projects` lists the configured project aliases and their paths.
- `upscope help <alias>` lists every command of that project. Each project declares its commands in a `cli.yml` file at its root. Read that file to see what a command runs.
- Inside a project directory you can drop the alias: `upscope build` equals `upscope <alias> build`.

## Command shapes

```sh
upscope <alias> <command...>                 # a command declared in cli.yml
upscope <alias> docker <args...>             # docker compose for the whole stack
upscope <alias> docker:<service> <args...>   # docker compose scoped to one service
upscope <alias> docker:<service> exec <cmd>  # run a command in a container
upscope machine <sub>                        # the remote dev machine
upscope worktree <sub>                       # git worktrees
```

## Built-in commands

These exist in every install. `upscope help machine` and `upscope help worktree` give the authoritative list for the installed version.

- Every project: `docker`, `docker:<service>`, `setup` (run the `cli.yml` setup steps), `hosts apply`, `hosts remove` (both need sudo).
- Top level: `projects`, `up` (start every project's stack), `prune`, `lazydocker`, `docs`, `upgrade`, `agents-setup`.
- `machine`: `setup`, `sync`, `sync-hosts`, `nginx sync`, `firewall`, `cron`, `swap setup`, `swap repair`, `repair`, `ssh`, `teardown`.
- `worktree`: `add [folder]`, `list`, `swap [folder]`, `remove [folder]`, `clear`, `all-prs`, `update-all`.

## Rules for agents

- `logs` follows forever by default. Always bound it: `upscope <alias> docker:<service> logs --follow=false --tail 200`.
- Do not start interactive commands: `machine ssh`, `lazydocker`, and project console commands wait for a terminal.
- Ask the user before any destructive command: a project's database setup or reset command, `prune`, `machine teardown`, `machine repair`, `worktree remove`, `worktree clear`.
- If file changes do not reach the containers, run `upscope machine sync`.
