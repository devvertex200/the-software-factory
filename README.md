# The Software Factory

A team of AI agents that takes a requirement towards production, with a person approving each stage.

Agents do the drafting, building and checking. People make the decisions. Each approval points to the exact
version that was approved, so there is a record of what was agreed, by whom and when.

> **Status: early prototype.** The requirements stage is written but not yet tested. Later stages are planned.

## How it works

| Stage | Who does the work | Who decides | Status |
|---|---|---|---|
| Requirements | Business analyst, reviewed by the requirements checker | A person approves in Jira | Written, not yet tested |
| Jira stories | Business analyst, reviewed by the requirements checker | A person reviews the list before it is created | Written, not yet tested |
| Design and plan | Systems analyst, architect, delivery coordinator | A person approves | Planned |
| Build | Developer | A person smoke tests, then merges the pull request | Next |
| Code review and QA | Reviewer, QA | A person approves | Planned |
| Release | Release support | A person signs off and triggers the deploy | Planned |

The first version covers requirement, approval, Jira stories and pull request.

## Principles
- **Agents draft, people decide.** No agent approves work.
- **No agent is the only check on its own work.** A separate agent reviews it before a person does.
- **Content lives in Git, and status and approvals live in Jira.**
- **A change after approval needs a new approval.**

## Getting started

You need:
- Claude Code, opened in this folder
- A Jira Cloud account. Connect it by running `/mcp` in Claude Code and signing in to `atlassian`.
- A Jira space for your application, with Epic, Story, Task and Subtask types and a Rejected status
- A Git repo for your application, cloned to your machine

Then:
1. Run `/new-requirement` with a one-line idea or the path to a document or transcript.
2. Answer the analyst's questions, and confirm when the draft is ready to submit.
3. Approve or reject it in Jira.
4. Once it is approved, run `/create-backlog REQ-001`, using your requirement's ID.
5. Review the proposed stories. They are created in Jira when you agree.

## Find your way around

| Path | What it holds |
|---|---|
| [docs/agents.md](docs/agents.md) | What each agent does and how they differ |
| [docs/process.md](docs/process.md) | Stages, approvals, rejections and known gaps |
| [docs/conventions.md](docs/conventions.md) | IDs, file locations, Jira mapping and branch names |
| [docs/decisions.md](docs/decisions.md) | What was decided and why |
| [config/gates.yaml](config/gates.yaml) | Which approvals are needed and who gives them |
| [config/applications.yaml](config/applications.yaml) | The applications the factory builds |
| [templates/](templates/) | Starting points for requirements and approval reports |
| [.claude/agents/](.claude/agents/) | Agent role definitions |
| [.claude/skills/](.claude/skills/) | The commands people run |

## Known limits
- Agents currently use the signed-in person's Jira account, so Jira cannot prove whether a person or an agent
  made a change. Separate agent accounts are planned.
- Approval checks are instructions the agent follows, not yet enforced by code.
