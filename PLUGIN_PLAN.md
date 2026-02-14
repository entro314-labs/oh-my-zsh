# Plugin Roadmap: Audit + New Additions

Date: 2026-02-11

This document proposes a forward plan for:
1) Auditing and modernizing existing plugins in batches.
2) Adding **new, value-driven** plugins in specific categories.

It is intended to be edited and finalized before execution.

---

## Goals

- **Modernize** existing plugins that are stale or missing current best practices.
- **Add new plugins** only when they deliver tangible day-to-day value.
- Go **beyond aliases** where it makes sense (completions, prompt helpers, workflow functions, safety checks).
- Keep changes **verified** against upstream release notes and official docs.

## Branching & Release Workflow

To keep plugin experimentation fast while protecting `main`, use a 3-layer branch model:

### 1) Branch roles

- `main`
	- Stable branch for end users.
	- Must always stay installable and update-safe.
	- Only receives plugin changes through reviewed release PRs.

- `plugins/lab`
	- Long-lived integration branch for plugin work.
	- Teams merge plugin updates here first.
	- Used to validate plugin interactions and shell startup impact before promotion.

- `plugin/<name>/<topic>` (short-lived)
	- Feature branches for individual plugin work.
	- Examples:
		- `plugin/docker/alias-and-readme-refresh`
		- `plugin/kubectl/completion-cache-fix`
		- `plugin/batch2-k8s/context-guardrails`

### 2) Merge policy

- `plugin/*` ➜ `plugins/lab`
	- Fast iteration path.
	- Required checks:
		- plugin README updated when behavior changes,
		- completion/alias load sanity check,
		- no unrelated plugin changes in the same PR.

- `plugins/lab` ➜ `main`
	- Release-train path (scheduled, not ad hoc).
	- Merge as a dedicated PR titled like:
		- `release(plugins): promote lab changes YYYY-MM-DD`
	- Include a concise list of promoted plugins and notable behavior changes.

### 3) Cadence

- Continuous merges into `plugins/lab`.
- Promote from `plugins/lab` to `main` on a fixed cadence (e.g. weekly or biweekly).
- If a release-candidate needs more soak time, skip promotion and continue lab validation.

### 4) Hotfix flow

- Critical fixes can go directly to `main` with `fix(<plugin>): ...`.
- Immediately cherry-pick (or merge-back) that fix into `plugins/lab` to avoid branch drift.

### 5) Keeping branches in sync

- Rebase or merge `main` into `plugins/lab` regularly (recommended: before each promotion PR).
- Keep `plugins/lab` conflict-free so promotion PRs stay small and predictable.

### 6) Quality gates for promotion

Before `plugins/lab` ➜ `main`, confirm:

1. Updated plugins have matching docs (`README.md` + examples).
2. No plugin introduces startup regressions or obvious alias conflicts.
3. Plugin-only installer flow still works (`tools/sync-fork-plugins.sh --dry-run` at minimum).
4. Breaking changes are explicitly called out in release PR notes.

### 7) Recommended ownership model

- Assign maintainers by batch/category (Cloud, K8s, JS runtime, etc.).
- Require at least one reviewer outside the author for each plugin PR.
- Keep PRs focused: one plugin (or one tightly-related mini-batch) per PR.

## Selection Criteria (for new plugins)

A plugin should meet **at least two** of the following:
- High-frequency command usage for real workflows.
- Official CLI exists and supports completions.
- Provides context that reduces mistakes (envs, clusters, accounts).
- Adds safety rails (confirmations, dry runs, guardrails).
- Reduces command verbosity or cognitive load meaningfully.

## Recently Added Plugins (last ~6 months)

Based on git history (since 2025-08-11):

| Plugin | What it does | DX value | Notes |
| --- | --- | --- | --- |
| `hcloud` | Hetzner Cloud CLI aliases + completion | Fast infra ops for Hetzner users | Strong fit alongside AWS/Azure/GCP tooling |
| `kompose` | Completion for Compose → Kubernetes converter | Smooths container-to-K8s migration | Complements `docker`, `kubectl`, `helm` |
| `kube-ps1` | Shows current K8s context/namespace in prompt | Prevents “wrong cluster” errors | High safety value |
| `nestjs` | NestJS CLI aliases | Faster scaffolding + dev | Good fit in Node ecosystem |
| `pulumi` | Pulumi CLI aliases + completion | IaC alternative to Terraform | Useful for modern infra teams |
| `spackenv` | Shows active Spack env in prompt | HPC/dev env clarity | Niche but valid |
| `task` | Completion for Taskfile `task` | Better task runner UX | Watch for conflict with `taskwarrior` |
| `tt` | Date ↔ timestamp conversion | Handy utility | macOS/BSD-specific `date -j` (not portable) |

---

## Audit Plan for Existing Plugins (Batched)

Each batch includes: **review aliases/completions → verify upstream changes → update README with use cases + recent updates**.

### Batch 1: Cloud, IaC & Secrets
- Examples: `aws`, `azure`, `gcloud`, `doctl`, `hcloud`, `pulumi`, `terraform`, `opentofu`, `vault`, `aws`-adjacent tools
- Outcome: ensure current CLI flags/flows are reflected and add common tasks.

### Batch 2: Containers & Kubernetes
- Examples: `docker`, `docker-compose`, `kubectl`, `kubectx`, `helm`, `k9s`, `kind`, `minikube`, `kops`, `kompose`
- Outcome: completions + safer workflows (context awareness, guardrails).

### Batch 3: Runtimes, Package Managers & Toolchains
- Examples: `node`, `npm`, `pnpm`, `yarn`, `bun`, `deno`, `python`, `pip`, `pipx`, `uv`, `poetry`, `ruby`, `rust`, `cargo`, `go`, `java`, `dotnet`, `swiftpm`
- Outcome: highlight current flags, security/lockfile best practices, and setup ergonomics.

### Batch 4: Web & Frontend Frameworks + Build Systems
- Examples: `vite`, `webpack`, `turbo`, `nx`, `nextjs`, `astro`, `remix`, `gatsby`, `ng`, `nestjs`, `gulp`, `grunt`
- Outcome: modern workflows, watch mode usage, build/preview patterns.

### Batch 5: Dev Workflow, CI/CD & Quality
- Examples: `git`-adjacent plugins, `pre-commit`, task runners, linters/formatters (e.g., `eslint`, `prettier`, `biome`, `ruff`), test runners, release tooling
- Outcome: faster iteration, safer automation, standardized workflows.

### Batch 6: Databases & Data Platforms
- Examples: `postgres`, `mysql`, `redis-cli`, `mongo-atlas`, `dbt`, analytics tools
- Outcome: safer connect/query shortcuts, version‑specific notes, and best‑practice docs.

### Batch 7: Observability & Security Tooling
- Examples: monitoring CLIs, scanners, secret managers
- Outcome: better guardrails and visibility helpers.

---

## Candidate New Plugins by Category (Value-Driven)

Below is a **draft suggestion list**. We should validate against current tooling and avoid duplicates.

### Cloud, IaC & Secrets
| Plugin | Purpose | DX value | Beyond aliases |
| --- | --- | --- | --- |
| `azd` | Azure Developer CLI | Modern Azure workflows | completion + project env helpers |
| `aws-vault` | AWS credential management | Safer multi-account work | prompt context + profile switcher |
| `cloudflared` | Cloudflare Tunnel | Local-to-prod debugging | completion + tunnel helpers |
| `sops` | Secrets management | Safer config handling | safe encrypt/decrypt helpers |
| `terraform-docs` | IaC doc generator | Better infra maintainability | quick doc generation helpers |

### Containers & Kubernetes
| Plugin | Purpose | DX value | Beyond aliases |
| --- | --- | --- | --- |
| `kustomize` | K8s config layering | Standard K8s workflows | completion + apply/build helpers |
| `helmfile` | Multi-Helm orchestration | Repeatable env deploys | completion + env helpers |
| `trivy` | Security scanning | Fast vuln checks | cacheable scan aliases + ignore helpers |

### Dev Workflow, CI/CD & Quality
| Plugin | Purpose | DX value | Beyond aliases |
| --- | --- | --- | --- |
| `just` | Modern task runner | Consistent dev workflows | completion + task listing |
| `lefthook` | Git hooks manager | Enforce quality gates | hook install helpers |
| `act` | Local GitHub Actions | CI debugging | run helpers + default envs |

### Languages & Toolchains
| Plugin | Purpose | DX value | Beyond aliases |
| --- | --- | --- | --- |
| `cargo` | Rust package manager | Central Rust workflows | build/test/run helpers |
| `rustup` | Rust toolchain manager | Toolchain clarity | active toolchain prompt/context |

### Linters & Formatters
| Plugin | Purpose | DX value | Beyond aliases |
| --- | --- | --- | --- |
| `biome` | JS/TS linter + formatter | Fast, unified tooling | config + run helpers |
| `oxlint` / `oxfmt` | Rust-based JS/TS lint/format | Fast linting | preset helpers |
| `eslint` | JS/TS linting | Industry standard | config + run helpers |
| `prettier` | Code formatting | Consistent style | run helpers + common flags |
| `ruff` | Python lint/format | Fast Python quality | per-project helpers |
| `gofmt` | Go formatting | Standard Go style | run helpers + recursive formats |
| `golangci-lint` | Go lint aggregator | Strong CI signal | config + run helpers |
| `clippy` | Rust linting | Catch Rust issues | cargo wrapper helpers |
| `rustfmt` | Rust formatting | Standard Rust style | cargo wrapper helpers |

### Web & Frontend Frameworks
| Plugin | Purpose | DX value | Beyond aliases |
| --- | --- | --- | --- |
| `vue` | Vue CLI / tooling | Common frontend stack | completion + scaffold helpers |
| `nuxt` | Nuxt CLI | Full-stack Vue workflows | completion + dev/build helpers |
| `svelte` / `sveltekit` | Svelte CLIs | Popular modern UI stack | completion + dev/build helpers |
| `astro` ecosystem | Astro add‑ons | Faster integrations | helper wrappers for `astro add` |

### Desktop & Mobile
| Plugin | Purpose | DX value | Beyond aliases |
| --- | --- | --- | --- |
| `tauri` | Rust + web desktop apps | Popular cross‑platform stack | dev/build helpers |

### Backend & APIs
| Plugin | Purpose | DX value | Beyond aliases |
| --- | --- | --- | --- |
| `fastapi` | Python API workflows | Common backend stack | dev/test helpers |
| `prisma` | ORM + DB tooling | Popular full‑stack DX | migrate/generate helpers |

### Databases & Data Platforms
| Plugin | Purpose | DX value | Beyond aliases |
| --- | --- | --- | --- |
| `supabase` | Supabase CLI | Popular DB + auth stack | project link + local dev helpers |
| `neon` | Neon CLI | Serverless Postgres workflows | branching + connection helpers |
| `clickhouse-client` | ClickHouse CLI | Data/analytics users | connect + query aliases |
| `psql` enhancements | Postgres 17+ workflows | DB reliability | safe connect + schema helpers |

### Observability & Security
| Plugin | Purpose | DX value | Beyond aliases |
| --- | --- | --- | --- |
| `sentry-cli` | Error reporting | Fast release + upload flows | release helpers |
| `opentelemetry` tools | Tracing setup | Faster instrumentation | env/bootstrap helpers |

---

## “Beyond Aliases” Enhancements (Recommended)

For new or updated plugins, consider adding **at least one**:

- **Completion caching** to speed up shell startup.
- **Context-aware prompt helpers** (e.g., current cloud profile, k8s context, active env).
- **Guardrails** (confirm destructive ops, add dry-run aliases).
- **Workflow helpers** (e.g., `project init`, `env sync`, `logs -f`, `preview`).

---

## Research Checklist (per plugin)

Before updating or adding:
1) Latest release notes
2) Official CLI docs / flags
3) Known breaking changes / deprecations
4) High‑frequency user workflows

---

## Open Questions

- Which categories should be prioritized after current audits?
- Any org‑specific tooling we should include (internal CLIs)?
- Should we keep a “compatibility matrix” for OS-specific plugins (e.g., `tt` macOS only)?

---

## Proposed Next Steps

1) Confirm category priorities and new plugin candidates.
2) Finalize batch order and per-batch scope.
3) Start audit updates with verified sources.
4) Add new plugins selectively with DX-first improvements.
