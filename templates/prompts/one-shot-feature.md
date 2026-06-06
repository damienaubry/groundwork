# Prompt — one-shot feature build

For handing the agent a whole feature. The point is that it decides *nothing* on its own — it reads the docs, follows your phases, and stops when it's unsure.

---

Build: {{FEATURE_DESCRIPTION}}

**Ground rules**

- The source of truth for this session is `CLAUDE.md` + the docs it points to. Read them first. If anything I say below contradicts the docs, stop and flag it — don't silently pick one.
- Decide nothing on product, design, copy, or architecture that isn't already settled in the docs. If a decision is needed and undocumented, ask me; don't invent.
- Follow the project's house rules (type safety, i18n, SSoT in `kpis.md`, no quality shortcuts).
- You do not commit, push, or deploy. Leave that to me.

**Execute in phases. Stop after each and show me the diff before continuing.**

1. **Plan.** Restate the feature in your words, list the files you'll touch, and note any doc you'll need to update. Write this as a draft at `docs/drafts/{{DATE}}-{{SLUG}}.md`.
2. **Schema / data.** <what changes>
3. **Logic.** <what changes>
4. **Surface (API / UI).** <what changes>
5. **Tests.** Real tests, no mocked-away core logic.
6. **Docs.** Update the relevant doc(s), add a `docs/changelog/` entry, and promote or close the draft from step 1.

If at any phase you hit something the docs don't answer, stop and ask.
