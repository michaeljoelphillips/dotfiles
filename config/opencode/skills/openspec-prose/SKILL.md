---
name: OpenSpec Prose
description: Write or revise the prose of OpenSpec change artifacts so a proposal reads as a self-contained, repo-grounded snapshot of a point in time. Use when drafting or editing proposal.md, delta specs, design.md, or tasks.md, and when auditing an OpenSpec proposal for references to conversations, sessions, task files, or other context that cannot be derived from the repository.
---

# OpenSpec Proposal Prose

## The rule

An OpenSpec change is a durable repository artifact. A reader who checks out
the repository at the change's base commit must be able to reconstruct the
problem, the intended behavior, and the impact from the repository alone.

The only inputs to the prose are:

1. Past proposals in the archive, as precedent for structure and level of
   detail.
2. The repository at the time of writing: the code being modified, its tests,
   the existing specs, and committed in-repo documentation.

Nothing else. The conversation that produced the change, task files, dispatch
prompts, session transcripts, agent instructions, scratch notes, and material
outside the repository are not sources for the artifact - even when they are
where the idea came from.

You may ask questions while drafting. The answers enter the artifact only as
requirements or as claims justified by the repository; the exchange itself
never appears.

## Point-in-time snapshot

- Describe the change as it will exist, not the history of how it was decided.
- Cite repository paths and symbols, not people, messages, sessions, or tasks.
  Prefer paths relative to the repository root; use `path:line` or a symbol
  name when a claim is specific to a location.
- Every path you cite must exist at the base commit, or be an artifact this
  change adds. Do not cite temporary directories, home-directory paths,
  uncommitted drafts, or files another change will add.
- The proposal carries its own scope, decisions, and open questions. A
  reviewer must not need to know what was said beforehand.
- A decision with no repository-grounded justification is not a proposal
  fact. Either the requirement follows from the code or an existing spec, or
  it belongs in an open-questions section.

## Replace conversation with repository fact

| Do not write | Write instead |
| --- | --- |
| "As discussed, we will ..." | State the behavior directly. |
| "The user asked for ..." / "The operator wants ..." | The requirement, or the problem the code demonstrates. |
| "Settled by user decision." | The decision and its repository-grounded reason, or omit it if it is not material. |
| "Per the task / session / ticket ..." | A repository path, a spec requirement, or nothing. |
| "After our conversation / in the follow-up ..." | A task dependency, a design constraint, or nothing. |
| "See the notes in ..." pointing outside the repository | Inline the fact, or leave it out. |
| "TODO: ask ..." | An open question naming the decision and its consequences. |
