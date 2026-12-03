# Ghost Inspect: sources reviewed

What this file is: the outside sources the Ghost Inspect pack (`skills/ghost-inspect/`)
was written against, what was actually read, and what was not. Read on **2026-12-03**
from the build sandbox with `curl`. Nothing is copied from these sources; the skills are
written from scratch for this pack.

## Read

### Agent Skills specification

- `https://agentskills.io/specification` did **not** answer: the sandbox could not
  resolve the host (`curl: (6) Could not resolve host: agentskills.io`).
- Read instead: `https://raw.githubusercontent.com/agentskills/agentskills/main/docs/specification.mdx`
  (answered 200). This is the specification's source file in the `agentskills/agentskills`
  repository, not the website page. Its commit was not recorded.
- Facts taken from it, all checked against the text returned:
  - `SKILL.md` frontmatter needs `name` and `description`; `license`, `compatibility`,
    `metadata` and `allowed-tools` (marked experimental) are optional.
  - `name`: 1-64 characters, lower-case letters, digits and hyphens, no leading or
    trailing hyphen.
  - `description`: 1-1024 characters, says what the skill does and when to use it.
  - `compatibility`: 1-500 characters when given.
  - Keep `SKILL.md` under 500 lines; move detail into `references/`.
- Used here as the metadata rule for the five new skills. The repository's own lint
  (`.github/workflows/skills-lint.yml`) applies the same checks to the game skills only.

### REA (`morluto/rea`)

- `README.md`, `LICENSE` and `package.json` read from
  `raw.githubusercontent.com/morluto/rea/HEAD/` (all answered 200).
- The commit feed `https://github.com/morluto/rea/commits/main.atom` answered 200; its
  newest entry was commit `42337906b67218635d3e7d2c69311e04cc08a112`, updated
  `2026-12-03T15:19:37Z`. The README and package files were fetched from `HEAD` a moment
  apart, and the exact commit they came from was **not** pinned.
- Facts taken from it:
  - Licence: MIT (`LICENSE` text and `package.json` both say so). The copyright line
    names its author, not this repository.
  - npm package name `rea-agents`, version `7.0.0` in `package.json`.
  - It describes itself as one CLI and MCP server for inspecting native binaries,
    JavaScript and Electron apps, .NET assemblies and websites.
  - Setup is `npx rea-agents setup`; the README says setup registers the MCP connection
    and installs an investigation skill, and that native analysis can use an existing
    Hopper, Ghidra, IDA or Kuna installation.
  - The README warns that only `morluto/rea`, `rea.tools` and the npm package are
    official sources.
  - `package.json` states a Node range of `^22.23.4 || ^24.22.1 || >=26.12.1`.
- **How it is used here:** as an example of an optional external tool a host might
  connect. The pack does not install it, depend on it, or copy its text. Nothing in this
  repository claims REA was run.

## Not read

- `https://rea.tools/`: host not resolvable from the sandbox. Its pages, showcase and
  get-started guide were not read.
- REA's own docs folder, its investigation skill text, its tool list, its security model
  and the published npm tarball: not opened. No claim in this pack depends on them.
- Whether REA's output is accurate, or how it behaves on any target: not tested. The
  pack makes no claim either way.
- The GitHub API (`api.github.com`) was not reachable from the sandbox, so stars,
  archived flag and default branch were not read. This is why REA is **not** added to
  the verified table in `docs/repositories.md`; it is recorded here only.

## Our design versus upstream facts

- Verified upstream facts are only the ones listed under "Facts taken from it".
- The five-skill split, the evidence record, the three operating modes and the
  templates are this pack's own design from `docs/plans/ghost-inspect-skills-brief.md`.
  They are not REA's design and have not been compared with it.

## Re-check before relying on this

Open the two sources again and read the commit you rely on. Versions and rules change.
