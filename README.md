# AI Software Factory

Template for projects in which an AI team of Claude Code agents turns **user stories, features, NFRs and quality goals** into software: plan, develop, test, document, release.

## About the book

This template goes with the book *Your AI Software Factory* by Klaus Weigand. It is the empty factory from which you create your own project, and the English edition of the template [`software-fabrik`](https://github.com/thekweigon/software-fabrik) that the book names. Some file names differ from the German original: the templates are in `docs/templates/`. You can find a finished example, the Material Compass, in the repository [werkstoffkompass](https://github.com/thekweigon/werkstoffkompass/blob/main/README.en.md) (completed and archived).

> **Book version:** This template is no longer developed. You can keep using it, copy it and adapt it for your project.

## Quick start

Your own factory in four steps (in detail in chapter 7 of the book, checklist A5 in `docs/templates/`):

1. **Check whether the template is up to date.** You will find the current version here: it is the version that goes with the book, and no newer ones will follow. If you maintain a copy of your own, add new experience there first.
2. **Create your project from the template.** On GitHub, choose “Use this template” → “Create a new repository”, a short name, visibility **private**. Leave “Include all branches” unchecked: you only need the main version.
3. **Start a session with Claude Code** for your new project (claude.ai/code or the Claude app). If the project does not appear in the selection, grant the Claude app access to it on GitHub.
4. **Introduce yourself to the team:** who you are, language, form of address, your role as product owner, the plan in one sentence. Then: “Record language and form of address in the CLAUDE.md.”

After that, continue with the vision (`docs/vision.md`, `docs/nfr.md`, `docs/quality-goals.md`). Before that, decide in `docs/team-setup.md` how your AI team works. In everyday work, three commands are enough: `/story <briefing>`, `/deliver US-001`, `/release`.

You approve at two points: **architecture and plan** (Approval 1) and **release** (Approval 2, the merge of the release pull request). You do the merge yourself or approve it explicitly in the chat. Everything in between runs automatically.

## Working as a product owner

How to write briefings, answer clarifying questions, check approvals and cut releases is described in the [playbook for product owners](docs/playbook-product-owner.md). Templates and checklists A1–A15 are in [`docs/templates/`](docs/templates/README.md).

## Before you start

- [ ] Git identity set (`git config --global user.name` / `user.email`, preferably the GitHub noreply address).
- [ ] License of the project decided (`LICENSE`, see “License” below), rights to reference and test data clarified.
- [ ] Languages decided: English only or multilingual? Decide on multiple languages early, by ADR.
- [ ] Secrets only in `.env`; example values in `.env.example`.
- [ ] Business baseline and test data named (what must the product achieve at a minimum?).
- [ ] Team setup decided (`docs/team-setup.md`): one chat or several teams, supervision, reporting lines, confidentiality.

## The team (`.claude/agents/`)

| Agent | Role |
|---|---|
| (main session) | **Supervisor** – plans, delegates, checks gates, obtains approvals |
| `requirements-analyst` | checks stories, NFRs and quality goals for gaps |
| `architect` | technology, arc42, ADRs, check chain (`scripts/check.d`) |
| `backend-dev` / `frontend-dev` / `fullstack-dev` | implementation |
| `data-analyst` | data model, analyses, data quality |
| `tester` | tests from acceptance criteria, independent of development |
| `reviewer` | code, security and NFR review (read-only) |
| `tech-writer` | user manual, developer documentation |
| `release-manager` | version, changelog, pull request, tag |

## Quality assurance

- `scripts/check.sh` runs all checks in `scripts/check.d/` (the architect creates them for each stack). Individual stages: `scripts/check.sh 10 30`, overview: `scripts/check.sh --list`.
- Agents work in parallel in Git worktrees; `scripts/worktree-setup.sh` links installed dependencies from the main checkout there.
- Hook after every file change: formatting. Hook before completion: `check.sh` must be green.
- CI (`.github/workflows/ci.yml`) runs the same check chain on every pull request.
- `scripts/trace.sh`: which story has tests, which does not? It also reports unknown status words and finished stories without recognizable acceptance criteria.

## Notes on the check chain

- **Empty check chain:** As long as `scripts/check.d/` is empty, CI is green without checking anything. The architect creates the checks for your stack at the first `/deliver`. Until then, “green” only means: there is nothing to check yet.
- **Branch protection:** For private repositories, rules that technically block a merge without green CI on GitHub are only available in paid GitHub plans. On the free plan, the rule in `CLAUDE.md` protects you: only what is green gets uploaded and merged.

## Running without cloud AI

Limits and recommendations for working with a local model are in `docs/architecture/tech-radar.md` → “Local operation”. The setup depends on your own computer and is not part of this template.

## License

This template is licensed under the [MIT License](LICENSE). A project you create with “Use this template” takes over the `LICENSE` file unchanged. You can adapt it for your project: put your name in the copyright line, choose another license or, for an internal project, replace it with a note about your rights. Decide this before the first release (checklist “Before you start”).
