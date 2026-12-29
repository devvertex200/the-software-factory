# Agents

What each agent does, and how they differ. The definitions the agents follow are in `plugin/agents/`.
If this page and a definition disagree, the definition is right.

## The pattern
Each kind of work has an **author** and an **independent reviewer**, and then a person decides.

| Work | Author | Reviewer | Status |
|---|---|---|---|
| Requirements and stories | Business analyst | Requirements checker | Written, not yet tested |
| Code | Developer | Code reviewer, then QA | Planned |

## Business analyst and requirements checker

| | Business analyst | Requirements checker |
|---|---|---|
| **Job** | Find out what is needed and write it down | Find what is wrong with what was written |
| **Talks to the user** | Yes, interviews them | No, reports to the analyst |
| **Sees** | The source material and the whole conversation | Only the files, not the conversation |
| **Can change things** | Yes: requirement files and Jira items, but not Jira status | No, read-only |
| **Produces** | Requirements, then stories and subtasks | `PASS`, or a list of issues |
| **Runs** | In the user's chat, through the `new-requirement` and `create-backlog` commands | Separately, started by those commands |
| **Can approve** | No | No |

### Why they are separate
After a long interview the analyst knows what the user meant, and can read that meaning into vague wording.
The checker was not in the conversation, so it sees only what a developer would see.

**Example:** a user says "the page should load quickly".
1. The analyst writes "The dashboard loads quickly".
2. The checker flags it, because nobody can test "quickly".
3. The analyst asks the user for a number.
4. The criterion becomes "The dashboard loads within 2 seconds".

### How they work together
1. The analyst interviews the user and drafts the requirements.
2. The checker reviews the draft. The analyst fixes the issues or asks the user.
3. A person approves or rejects in Jira. Unresolved findings are listed in the gate report.
4. After approval, the analyst drafts the stories.
5. The checker confirms that every acceptance criterion is covered.
6. The user reviews the stories, and the analyst creates them in Jira.

### What the checker does not do
A `PASS` is not an approval. The checker is also an AI and can miss things. It catches unclear or missing
detail so that the person can concentrate on whether this is the right thing to build.

## Adding an agent
1. Add its definition to `plugin/agents/`: what it does, what it must not do, and only the tools it needs.
2. Decide who reviews its work. It cannot be the same agent.
3. If it must talk to the user, run it through a command in `plugin/skills/` that reads the definition.
4. Update this page, and the stage table in `plugin/docs/process.md`.
5. Run the checks in `CLAUDE.md`, and raise the plugin version.
