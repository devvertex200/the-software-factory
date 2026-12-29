# Process

How work moves from a requirement to production. IDs, paths and Jira mapping are in `conventions.md`.

## Stages and gates

| # | Stage | Agent produces | Gate (person decides) | First version |
|---|---|---|---|---|
| 1 | Requirements | Business analyst: `requirements.md` | Approve requirements | Yes |
| 1b | Backlog | Business analyst: `backlog.md`, then stories and subtasks in Jira | No formal gate; the user reviews the list before anything is created | Yes |
| 2 | Design | Systems analyst and architect: spec, data model, design | Approve design | Later |
| 3 | Plan | Delivery coordinator: plan and story order | Approve plan | Later |
| 4 | Build | Developer: code, unit tests, pull request, development report | Smoke test | Yes |
| 5 | Review | Reviewer, in a fresh context: review report | Approve and merge | Later |
| 6 | QA | QA: report against acceptance criteria | Approve QA | Later |
| 7 | Release | UAT support, release with health check and rollback | Sign off, then trigger the production deploy | Later |

Until stage 5 has an agent, a person reviews and merges pull requests directly.

## Who approves
`config/gates.yaml` in the framework sets the default gates and the roles that approve them.
Each application names the people in those roles, and can change the defaults, in its own `.factory/config.yaml`.
The requirements and merge gates cannot be switched off and always need at least one person.
People may approve work they asked for, unless `require_different_approver` is on. Agents never approve.
Every listed role must approve. Each role gets its own approval item in Jira, because an item has only one status.

## Intake
Open the application's repo in Claude Code and run `/software-factory:new-requirement` with a line of text or a file.
After approval, run `/software-factory:create-backlog REQ-nnn`.
The user creates the Jira space and repo beforehand. The first run asks which space to use and who approves.

The business analyst accepts a single line, a document, a meeting transcript or a mix.
1. **Read** what was given and draft what it supports, citing the source.
2. **Split** the material if it holds more than one requirement, and confirm the split with the person.
3. **Ask** about gaps and contradictions, a few questions at a time.
4. **Label** anything nobody said as an assumption.

Starting material is evidence, not approval. "We agreed" in a transcript does not pass a gate.

## Approving a gate
1. The agent commits the handoff file and a gate report (`templates/gate-report.md`).
2. One approval item per required role is created in Jira, naming the file and the exact commit to be approved.
3. The person reads the report and decides in Jira:
   - **Approve:** move the approval item to Done.
   - **Reject:** move it to Rejected, with a comment saying what must change.
4. The next stage starts only if every approval item is Done and the file is unchanged since the named commit.

A chat message such as "looks good" is feedback, not an approval.

## Changes after approval
- If an approved file changes, its approval is stale and the gate runs again on the new commit.
- A changed requirement also makes the designs, stories and tests that trace to it stale.
- An edit made to a story in Jira is a change request. It takes effect only after the repo file is updated and approved.

## Rejections
- Rejected work returns to the agent that produced it. From stage 4 onward it returns to the developer, and earlier checks rerun.
- After 3 failed rounds at the same gate (`max_rejection_rounds`), stop and escalate to a person holding the approver role.

## Checks before code review
Dependency, secret and code scans must pass before stage 5 starts.

## Risk lanes
Each requirement is small, standard or high risk. Gates can be changed per lane.
For now the lanes are identical, and every gate that has been built is on.

## Known gaps
- **Approver identity:** agents use the signed-in person's Jira login, so Jira cannot prove who approved.
  Interim control: a hook in the plugin blocks status changes by agents. Fix: a separate Jira account for agents.
- **Jira statuses:** a new Jira space has only To Do, In Progress and Done. The user must add Rejected.
- **Orchestrator:** does not exist until phase 1c. Until then people make every status change by hand.
- **Enforcement:** the plugin runs on each user's machine, so its rules guide people but cannot bind someone who
  changes or removes it. Binding checks need a protected branch and a shared service.
