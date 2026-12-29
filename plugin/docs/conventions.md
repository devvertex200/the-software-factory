# Conventions

## Where things live

| What | Home |
|---|---|
| Agents, commands, templates, process, default gates | The framework plugin |
| An application's code, its `work/` folder and `.factory/config.yaml` | That application's own repo |
| Requirements, designs, plans, reports | Repo files |
| Status, assignment, approvals | Jira |

There is no status file in the repo. Look in Jira.

## Folder per requirement

    work/REQ-001-short-name/
      requirements.md
      backlog.md           (after approval, before Jira stories are created)
      design.md            (later stage)
      plan.md              (later stage)
      reports/
        01-requirements.md
        04-build-APP-12.md

Reports are named by stage number, plus the story key when they cover one story.

Raw source files such as transcripts are never committed. Record their title, date and location.

## IDs

| Item | Format | Example |
|---|---|---|
| Requirement | `REQ-nnn` | `REQ-001` |
| Acceptance criterion | `REQ-nnn-AC-nn` | `REQ-001-AC-03` |
| Decision | `D-nnn` | `D-004` |

- Requirement numbers are unique within an application's repo.
- Never renumber or reuse an ID. Mark a dropped item "Withdrawn" and keep it.
- Every acceptance criterion appears in at least one story.
- Stories, tests, pull requests and QA reports cite the criteria they cover.

## Jira mapping

| Factory concept | Jira item |
|---|---|
| Requirement | Epic, created empty at intake; summary starts with the `REQ` ID |
| Slice of user value | Story under the epic |
| Technical step | Subtask under the story (Jira's name is `Subtask`) |
| Gate on a whole requirement | Task under the epic, label `approval` |
| Gate on one story | Subtask under the story, label `approval` |

- Each story links to `requirements.md` and lists its criteria IDs.
- Each approval item names the file, the commit and the gate report.
- Before creating items, search for the `REQ` ID so a rerun does not create duplicates.

## Git
- Branch: `<story key>-short-name`, for example `APP-12-login-form`.
- Commit messages and pull request titles start with the story key.
- No direct pushes to `main` for application code. One story per pull request.

## Definition of done for a story (first version)
- The code meets every criterion the story lists.
- Unit tests pass and name the criteria they cover.
- The pull request is open, with a development report.
- The smoke test is approved.
