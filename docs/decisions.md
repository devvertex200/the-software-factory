# Decisions

Newest last. Do not rewrite an old entry; add a new one that replaces it.
D-006, D-009 and D-010 are unused.

## D-001: Agents get their own Jira identity
2026-12-28, accepted, not yet in place.
Agents will use a separate Jira account. Until then their status-change tool is blocked.
**Why:** agents share the owner's login, so an agent's approval would look the same as a person's.

## D-002: Each application has its own repo and Jira project
2026-12-28, accepted.
The factory repo holds agents, templates and process. An application's `work/` folder lives with its code.
**Why:** the factory must be reusable across applications.

## D-003: The repo wins over Jira on content
2026-12-28, accepted.
Edits to a story in Jira after approval are change requests.
**Why:** approvals name a commit, so the approved text must be the text in the repo.

## D-004: First version scope
2026-12-28, accepted.
Requirement -> approval -> Jira stories -> pull request. Later stages are added as each part is completed.
**Why:** one working path end to end is more useful than many partial stages.

## D-005: Build the factory before choosing the test app
2026-12-28, accepted.
The owner will pick the test app requirement when the agents are ready to test.
**Consequence:** agents and templates must not assume a particular application.

## D-007: Gates and approvers are configurable
2026-12-28, accepted.
`config/gates.yaml` sets which gates run, how many approvals each needs and which roles give them.
**Why:** teams and risk levels differ, and too many approvals lead to rubber-stamping.

## D-008: The analyst accepts any starting material
2026-12-28, accepted.
Input can be a single line built up through chat, or a document, meeting transcript or similar.
All of them end in the same `requirements.md` and the same gate.
**Why:** requirements rarely start in one format.

## D-011: Two gates can never be switched off
2026-12-28, accepted.
Requirements and merge always need at least one person. Every other gate is configurable.
**Why:** if every gate were optional, "human-governed" would be optional too.

## D-012: People may approve work they asked for
2026-12-28, accepted.
Requiring a different approver is a setting, off by default. Agents still never approve their own work.
**Why:** people sometimes propose and build their own ideas.

## D-013: Raw source files stay out of Git
2026-12-28, accepted.
Requirements record a source's title, date and location, with short quotes where needed.
**Why:** transcripts can hold names and side comments, and Git history is hard to erase.

## D-014: Stories are reviewed before they are created in Jira
2026-12-28, accepted.
The user reviews the proposed list in chat. This is a preview, not a formal gate.
**Why:** cleaning up bad tickets is tedious.

## D-015: The user creates each application's Jira space
2026-12-28, accepted.
The user creates the space and gives its name at the start. Agents never create spaces.
Test requirements go in their own space, not in TSF.

## D-016: The interview is a command, and the check is a separate agent
2026-12-28, accepted.
`/new-requirement` and `/create-backlog` run in the user's chat. `requirements-checker` runs separately, read-only.
**Why:** a subagent cannot easily hold a conversation, and a checker should not see the author's reasoning.
**Influences:** Spec Kit and BMAD-METHOD (both MIT) for ideas only; neither is installed.

## D-017: Every role has a file in the agents folder
2026-12-28, accepted. Adds to D-016.
`business-analyst.md` holds the analyst's role and limits. The two commands hold the steps and read that file.
The interview still runs in the user's chat.
**Why:** the team is visible in one place, and the rules are written once.

## D-018: The framework is a Claude Code plugin
2026-12-28, accepted.
Users install the plugin and run its commands from their own application's repo. This repo is both the
marketplace and the source; only `plugin/` is installed.
**Why:** many people will use the framework to build their own apps, and none of them should have to edit it.

## D-019: An application's settings live in its own repo
2026-12-28, accepted. Adds to D-002, D-007 and D-015.
`.factory/config.yaml` holds the Jira space, the approvers and any changes to the default gates. The first run
asks for these and writes the file.
**Why:** the framework should know nothing about the applications built with it.

## D-020: The orchestrator starts as a command in the plugin
2026-12-28, accepted, not yet built.
It comes after the developer agent. Its rules will be a script that a shared service can reuse later.
**Why:** a plugin on a user's machine can guide people but cannot enforce rules on them.

## D-021: A hook blocks agents from changing Jira status
2026-12-28, accepted. Interim control for D-001.
**Why:** the block has to reach every user, and permission settings in this repo do not travel with the plugin.
