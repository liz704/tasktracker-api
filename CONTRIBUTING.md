# Contributing to TaskTracker API

## Workflow (GitHub Flow)
1. Pick the top card in Ready, assign yourself, move it to In progress.
   WIP limits: In progress 2 (one per person), Review 2.
2. Branch from an up-to-date main, named type/short-name, for example
   feat/delete-task, fix/empty-title, docs/api-table, chore/release.
3. Commit with Conventional Commits: type(scope): summary
   Types: feat, fix, docs, test, refactor, style, chore, ci, build.
   Reference the story in the body, for example: Refs #1
4. Push, open a pull request with the template, write "Closes #<n>",
   request your partner as reviewer, move the card to Review.
5. The reviewer answers within the session. The author addresses every
   comment, then merges with "Create a merge commit" and deletes the
   branch. Never push to main directly.

## Definition of done

A story is done only when every box is ticked:

- [ ] Every acceptance criterion of the issue is met
- [ ] The new behaviour is covered by automated tests, and make test passes
- [ ] make lint passes
- [ ] The pull request is approved by a reviewer other than the author
- [ ] All review conversations are resolved
- [ ] The README is updated if the API changed
- [ ] The pull request is merged into main and the issue is closed
- [ ] The card of the story is in Done on the board
