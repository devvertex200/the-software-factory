# The Software Factory

A Claude Code plugin with a team of AI agents that takes a requirement towards production, with a person approving each stage.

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
- Claude Code. On Windows, also Git for Windows, which provides the Bash the plugin's safety check uses.
- A Jira Cloud space for your application, with Epic, Story, Task and Subtask types. Add a **Rejected** status.
- A Git repo for your application, cloned to your machine

**Install**
1. Open **your application's repo** in Claude Code.
2. Type `/plugins`. On the Marketplaces tab, add `devvertex200/the-software-factory`.
3. On the Plugins tab, install `software-factory` for this project. While it is on, agents cannot change the
   status of any Jira item, so avoid installing it for all your projects.
4. Start a new chat, run `/mcp`, and sign in to `atlassian`.

**Use**
1. Run `/software-factory:new-requirement` with a one-line idea or the path to a document or transcript.
   The first time, it also asks which Jira space to use and who approves.
2. Answer the analyst's questions, and confirm when the draft is ready to submit.
3. Approve or reject it in Jira.
4. Once it is approved, run `/software-factory:create-backlog REQ-001`, using your requirement's ID.
5. Review the proposed stories. They are created in Jira when you agree.

Your settings are saved in `.factory/config.yaml` and your requirements in `work/`, both in your repo.

## Find your way around

| Path | What it holds |
|---|---|
| [docs/agents.md](docs/agents.md) | What each agent does and how they differ |
| [docs/decisions.md](docs/decisions.md) | What was decided and why |
| [plugin/docs/process.md](plugin/docs/process.md) | Stages, approvals, rejections and known gaps |
| [plugin/docs/conventions.md](plugin/docs/conventions.md) | IDs, file locations, Jira mapping and branch names |
| [plugin/config/gates.yaml](plugin/config/gates.yaml) | Default approvals, which an application can override |
| [plugin/templates/](plugin/templates/) | Starting points for requirements, reports and settings |
| [plugin/agents/](plugin/agents/) | Agent role definitions |
| [plugin/skills/](plugin/skills/) | The commands people run |
| [plugin/hooks/](plugin/hooks/) | Rules enforced by code |

## Known limits
- Agents currently use the signed-in person's Jira account, so Jira cannot prove whether a person or an agent
  made a change. Separate agent accounts are planned.
- Code stops agents changing Jira status. The other approval checks are instructions the agent follows.
- The plugin runs on your own machine, so it guides people but cannot bind someone who changes or removes it.
