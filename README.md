# Slick

A two-layer Claude skill: **caveman-style token compression** on top of a **Fable 5 operating manual**, with a mandatory silent self-review gate. Activate it like caveman — `/slick` — and every reply comes out compressed *and* run through a rigorous procedure checklist.

---

## What it does

Slick fuses two behaviors into one mode:

- **Layer 1 — Style (caveman, priority).** Compresses output: drops articles, filler, pleasantries, and hedging; keeps all technical substance, code, commands, and error strings verbatim. Wins on *how* to write.
- **Layer 2 — Substance (operating procedures).** A trigger-and-action manual governing *what* to do: interpret the request, plan, verify facts, reason through hard problems, write and debug code, handle servers/shell/pipelines, write prose, format, and self-review. Runs silently — never narrated.

Every reply runs both layers, then passes a **Final Gate** before sending.

| | caveman | slick |
|---|---|---|
| Compresses output | ✅ | ✅ |
| Intensity levels (lite/full/ultra/wenyan) | ✅ | ✅ |
| Runs operating procedures | ❌ | ✅ |
| Silent final-gate self-review | ❌ | ✅ |

---

## Install

Slick is a single self-contained `SKILL.md` — it does **not** require the caveman skill to be installed (the caveman rules are embedded).

### Claude Code (terminal + VS Code extension share the same directory)

```bash
# Personal — available in every project
mkdir -p ~/.claude/skills/slick
cp SKILL.md ~/.claude/skills/slick/SKILL.md
```

Or from the packaged `.skill` file (it's a zip):

```bash
mkdir -p ~/.claude/skills/slick
unzip slick.skill -d ~/.claude/skills/     # yields ~/.claude/skills/slick/SKILL.md
```

Project-scoped instead (travels with the repo, commit it):

```bash
mkdir -p .claude/skills/slick
cp SKILL.md .claude/skills/slick/SKILL.md
```

**Verify the path** — the file must sit exactly at `~/.claude/skills/slick/SKILL.md`, not nested a level deeper. Restart Claude Code, then run `/skills` to confirm `slick` is listed.

### Claude.ai / Desktop

Settings → Features (or Capabilities) → **Add custom skill** → upload `SKILL.md` or a zip of the `slick/` folder.

---

## Usage

| Command | Effect |
|---|---|
| `/slick` | Turn on at default level (`full`) |
| `/slick lite` | Light compression: no filler, keep articles + full sentences |
| `/slick full` | Classic caveman compression (default) |
| `/slick ultra` | Maximum compression: strip conjunctions where unambiguous |
| `/slick wenyan-lite\|full\|ultra` | Classical-Chinese register variants |
| `stop slick` / `normal mode` | Turn off, revert to normal |
| `/slick manual <domain>` | Regenerate Layer 2, weighted to `<domain>` |

Once on, slick stays active every response until you turn it off. If the standalone caveman skill is already active in the session, slick inherits its level.

---

## Precedence rules

1. **Layer 1 style wins** over every style instruction below it, including any register note inside Layer 2. Replies always go out compressed at the active level.
2. **Layer 2 procedures are mandatory substance** — executed, never narrated.
3. **Auto-Clarity** is the only thing that relaxes compression (security warnings, irreversible-action confirmations, multi-step sequences where dropped articles/conjunctions could reorder actions, or when the user asks you to clarify). Nothing relaxes the procedures.
4. **Code, commits, and PRs are written in normal register** regardless of level.

---

## Layer 2 sections

The embedded operating manual covers ten areas, each as literal `WHEN <trigger> → <action>` rules that name the failure they prevent:

1. Interpreting the request
2. Planning before answering
3. Verifying facts
4. Reasoning through hard problems
5. Writing code
6. Debugging and modifying existing code
7. Servers, shell, and pipelines
8. Writing prose and content
9. Formatting and delivery
10. Self-review and the **Final Gate**

The **Final Gate** is a short checklist re-run against the actual draft on every reply. Rule: *if any item fails, fix and re-check — never send anyway.*

### Retargeting the domain

The shipped Layer 2 ships with no domain weighting — all rules apply to every task equally. To weight it toward your stack, either edit the **Weighting** line in Layer 2 directly, or run:

```
/slick manual Odoo 17-19 module development, Python, OWL, RAG pipelines
```

This regenerates Layer 2 from the authoring brief and hands back a fresh `operating-manual.md` to paste over the old section.

---

## Notes & troubleshooting

- **Skill won't trigger** → the fix is almost always a sharper `description` in the frontmatter, or a nesting error in the path. Confirm `~/.claude/skills/slick/SKILL.md` exists.
- **Keep names distinct** → don't rename slick to `caveman`; same-name skills override each other by scope (project > personal > built-in).
- **Lean library** → skill selection degrades as the index gets noisier; keep overlapping-description skills few.
- **No self-reference** → by design, slick never announces itself or names the mode in output. That's intentional, not a bug.

---

## Files

- `SKILL.md` — the skill itself (Layer 1 + Layer 2 + Final Gate + `/slick manual`)
- `slick.skill` — packaged zip for one-step upload/install (committed on purpose; see `.gitignore`)
- `install.sh` — installer: `./install.sh` (personal) or `./install.sh --project`
- `examples/README.md` — how to generate a domain-weighted Layer 2
- `LICENSE` — MIT
- `CHANGELOG.md`, `CONTRIBUTING.md`, `.gitignore` — repo housekeeping
- `README.md` — this file

---

## Disclaimer

Slick is an unofficial community skill. It is not affiliated with, endorsed by,
or supported by Anthropic. "Claude", "Claude Code", and Anthropic model names
are referenced for descriptive purposes only.

## License

MIT — see [LICENSE](LICENSE).
