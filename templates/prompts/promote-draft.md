# Prompt — promote a draft

The manual version of the `/promote-draft` skill. Drives one draft to its fate.

---

Process this draft: `docs/drafts/{{DRAFT_FILENAME}}`. (Set `{{DRAFT_FILENAME}}` to the draft's filename.)

1. Read it, including its front matter `target`.
2. Read the target doc so you understand where its content would land.
3. Tell me which fate you recommend and why:
   - **Promote** — fold its content into the draft's `target` doc (rewritten to fit that doc, not pasted), then archive or delete the draft.
   - **Archive** — move it verbatim to `docs/archive/YYYY-MM-<slug>.md` (a dated snapshot).
   - **Abandon** — delete it.
4. Wait for my explicit go. Default is: do nothing.

On "promote":
- Integrate the content into the target doc.
- Verify the promoted content actually exists in the target before removing it from the draft — never delete content that didn't land somewhere.
- Add a `docs/changelog/` entry recording the promotion.
- Move the draft to `archive/` (default) or delete it, as I said.

You do filesystem moves only. You do not `git commit` or `git rm` — I handle git.
