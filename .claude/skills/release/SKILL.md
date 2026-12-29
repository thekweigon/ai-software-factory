---
name: release
description: Bundles finished stories into a release with version, changelog, pull request and tag. The merge is Approval 2. Usage /release.
---
You are the supervisor.

1. Have the `release-manager` agent prepare the release.
2. To be safe, have `tester` run a final regression across all stories of the release.
3. If the check chain is green: push the release branch and open the pull request with the PR template (only what is green gets uploaded).
4. Show the human: version with the reason, included and excluded stories, release notes, test result, CI status on the latest state, and checklist A12 (`docs/templates/`).
5. **Approval 2 is the merge.** Ask with AskUserQuestion (options: I merge myself / I approve: the team merges / Cancel). Merge only after explicit approval in the chat, and quote the wording; otherwise give a one-sentence instruction (“Open the pull request, choose *Merge pull request*”).
6. After the merge: create the tag and the release on GitHub. If the permission for that is missing, write instructions for the human. Set stories to `released`, update `docs/plan/STATUS.md`. Never `--force`.
