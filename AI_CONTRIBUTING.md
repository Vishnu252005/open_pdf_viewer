# AI Contributor Guide (Antigravity, Claude Code, Cursor, Copilot, Codex, OpenCode)

This guide makes it easy for **anyone** to contribute to `open_pdf_viewer` using an AI coding assistant — from finding an open issue to opening a clean, passing PR.

All AI assistants read the same shared instructions:
- [`AGENTS.md`](AGENTS.md) — universal context (OpenCode, Codex, Cursor, Copilot, Antigravity)
- [`CLAUDE.md`](CLAUDE.md) — Claude Code entrypoint
- [`GEMINI.md`](GEMINI.md) — Antigravity & Gemini CLI entrypoint

---

## 1. One-time setup

1. **Star & Fork** the repo on GitHub: `https://github.com/Vishnu252005/open_pdf_viewer`
2. **Clone your fork** and enter the folder:

```bash
git clone https://github.com/<YOUR_USERNAME>/open_pdf_viewer.git
cd open_pdf_viewer
git remote add upstream https://github.com/Vishnu252005/open_pdf_viewer.git
flutter pub get
```

3. *(Optional)* Sign in to GitHub CLI (`gh auth login`) if you want your AI to check issues and open the PR for you.

---

## 2. Copy-paste prompt for your AI

Open this folder in **Antigravity**, **Claude Code**, **Cursor**, **OpenCode**, **Codex**, or **VS Code Copilot**, and paste the prompt below:

```text
Read AGENTS.md, CONTRIBUTING.md, and doc/good-first-issues.md first.
1. List the open "good first issue" issues in Vishnu252005/open_pdf_viewer (using `gh issue list` if available) and pick one that has no open PR yet.
2. Create a new branch from latest upstream/main (e.g. feat/issue-<number>-short-name).
3. Implement a clean, minimal fix strictly scoped to that single issue. Follow our design rules (crisp rectangular radii via theme.controlRadius, no oval/pill buttons, support light/dark/sepia themes).
4. Add or update unit/widget tests under test/.
5. Run `flutter analyze --no-fatal-infos` and `flutter test` and fix any issues.
6. Show me `git diff` so I can review everything before committing.
7. Once I confirm, commit, push to my fork, and open a PR against Vishnu252005/open_pdf_viewer referencing `Closes #<number>`, including the test results and a one-line AI disclosure.
```

---

## 3. Tool-specific quick tips

- **Antigravity / Gemini CLI:** Automatically loads `GEMINI.md` and `AGENTS.md`. Just open the folder and paste the prompt above.
- **Claude Code:** Run `claude` in the repo root. It reads `CLAUDE.md` -> `AGENTS.md` automatically.
- **Cursor:** Open the repo folder and use Agent/Composer mode. Mention `@AGENTS.md` if needed.
- **Codex / OpenCode:** Reads `AGENTS.md` automatically from the repo root.
- **GitHub Copilot:** Attach `#file:AGENTS.md` in Copilot Chat and paste the prompt above.

---

## 4. Verify locally before pushing

```bash
flutter analyze --no-fatal-infos
flutter test
git diff --stat
```

Both commands should pass before you open a PR.

---

## 5. Open your Pull Request

```bash
git add -A
git commit -m "feat: <short description> (#<issue_number>)"
git push -u origin <your-branch-name>
gh pr create --repo Vishnu252005/open_pdf_viewer --base main --fill
```

In your PR description, include:
- `Closes #<issue_number>`
- A short summary of what changed
- Confirmation that `flutter analyze --no-fatal-infos` and `flutter test` passed
- One line disclosing which AI tool assisted you and confirming you reviewed the diff

---

## 6. Good PR etiquette

- **One issue per PR** — small PRs get reviewed and merged fastest.
- **Check open PRs first** so two people don't work on the same issue.
- **Don't touch unrelated files** or add heavy dependencies without asking in the issue.
- **Never commit secrets** or generated build artifacts.
- Leave a quick comment on the issue (e.g. *"I'd like to work on this!"*) when you start.
