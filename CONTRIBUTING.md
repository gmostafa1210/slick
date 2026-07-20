# Contributing

Thanks for improving **slick**. It's a single-file skill (`SKILL.md`), so
contributions are small and easy to review.

## Ground rules

1. **Keep it self-contained.** `SKILL.md` must work without any other skill
   installed. Don't add runtime dependencies on `caveman` or external files.
2. **Two layers stay separated.** Style rules go in Layer 1, procedures in
   Layer 2. Don't put "how to write" rules in Layer 2 or "what to do" rules in
   Layer 1.
3. **Layer 2 rules are `WHEN <trigger> -> <action>`.** Every rule must be
   executable with zero judgment calls and must name the failure it prevents.
   Rewrite any advice-sounding rule into a testable action.
4. **Don't reintroduce personal profile data** into the Weighting line. Keep it
   generic; domain weighting is the user's job via `/slick manual`.

## Testing a change

1. Copy your edited `SKILL.md` to `~/.claude/skills/slick/SKILL.md`.
2. Restart Claude Code.
3. Run `/skills` and confirm `slick` loads without validation errors.
4. Run `/slick`, then a few sample prompts, and confirm:
   - output is compressed at the active level,
   - code / commands / error strings stay verbatim,
   - Auto-Clarity kicks in on warnings and destructive-action confirmations,
   - the mode is never named in the output.

## Pull requests

- One logical change per PR.
- Update `CHANGELOG.md` under an `## [Unreleased]` heading.
- Keep the `description` frontmatter sharp — vague descriptions hurt triggering.
