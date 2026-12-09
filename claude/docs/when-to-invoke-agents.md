# When to Invoke Agents vs Follow Skills

## Agents vs Skills

### Skills = Knowledge I Follow
- **typescript-strict**: TypeScript strict mode patterns
- **codebase-design**: deep-module design vocabulary
- **domain-modeling**: ubiquitous language, ADRs, CONTEXT.md
- **diagnosing-bugs** (manual invoke): repro-loop-first debugging
- **handoff** (manual invoke): compact session state for a fresh session
- Superpowers plugin provides: TDD, planning, debugging, verification

### Agents = Autonomous Workers I Invoke
- **security-reviewer**: Audits code for OWASP vulnerabilities, CLI and TUI weaknesses and secrets
- **database-reviewer**: Reviews SQL, schema design, indexing, RLS
- **Explore**: Read-only search across many files, returns the conclusion
- **neovim-lua** (optional): Neovim config, plugins, colorschemes, Lua
- **python-pro** (optional): Python implementation
- **design-reviewer**: Reviews rendered web pages for craft and against the design file, read-only

## Gates

Required runs. **Auto-Invoke Guidelines** says when `security-reviewer` and `database-reviewer` fire.

| Task | Agent |
| --- | --- |
| Security audit | security-reviewer |
| SQL, schema, indexes, migrations | database-reviewer |
| Review of a running web page's look | design-reviewer |

## Optional specialists

Use one when a separate context helps, such as a long task that would crowd the session. The file's language alone is not a reason. The session decides and does not ask the user.

| Task | Agent |
| --- | --- |
| Broad read-only code search | Explore |
| Python implementation | python-pro |
| Neovim config, plugins, colorschemes, Lua | neovim-lua |

## Auto-Invoke Guidelines

**Claude should auto-invoke:**
- `security-reviewer` after writing auth, user input handling, API endpoints, or payment code, or CLI/TUI code that passes outside text to another program, a file path or the terminal, or that writes state or credential files
- `database-reviewer` after writing migrations or complex queries

## Parallel Invocation

Some agents work well in parallel:

```bash
# After backend feature with auth + DB
Invoke: security-reviewer + database-reviewer (in parallel)
```
