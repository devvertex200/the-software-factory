---
name: create-backlog
description: Turn an approved requirement into Jira stories and subtasks, after the user reviews them.
argument-hint: "REQ-nnn"
disable-model-invocation: true
---

# Create backlog

Take on the role in `.claude/agents/business-analyst.md`. Read it first; its limits apply throughout.
Turn one approved requirement into stories and subtasks in Jira.

Input: $ARGUMENTS

Read first: `docs/process.md`, `docs/conventions.md`, `config/gates.yaml`, `config/applications.yaml`.
Find the requirement's folder in the application's repo. If the ID exists in more than one application, ask which.

If the approved requirement is missing something the stories need, stop and say so. Do not fill the gap yourself.

## 1. Confirm the approval
Use the latest round of `approval` tasks under the epic. Stop at the first check that fails, say which one,
and do not offer a way around it.
1. There is a task for every role in `gates.requirements.approvers`.
2. Every one has the status Done.
3. In `listJiraIssueChangelogs`, the move to Done was made by a person holding that role.
   `owner` in the config means the current Jira user.
4. The description was not edited after the move to Done, and every task names the same commit.
5. `git diff --quiet <commit> -- <requirements.md>` in the application's repo reports no change.
6. If `require_different_approver` is true, someone other than the epic's reporter approved.

Tell the user who approved, when, and which commit. While agents share the user's Jira login, also say that
check 3 cannot tell the user and an agent apart.

## 2. Draft
Write `backlog.md` in the requirement's folder:
- **Stories:** each is a slice a user could see working, small enough for one pull request. Do not split by
  technical layer. Include the title, the user need, the criteria IDs with their full text, and what it depends on.
- **Subtasks:** the technical steps, only where they help. No design decisions the requirement does not make.
- **Coverage table:** each criterion ID and the stories that cover it.
- Leave a Jira key column empty.

Run the `requirements-checker` agent in backlog mode with both file paths. Fix every gap it finds.

## 3. Review
Show the user the stories in order, with their subtasks and the coverage table. Ask whether to create them.
Revise until they clearly say yes. Create nothing before that.

## 4. Create
1. Search under the epic for items that already exist, and reuse them so that a rerun makes no duplicates.
2. Update the epic description with the outcome and the path to `requirements.md`.
3. Create each Story under the epic, then its Subtasks. Put the requirement path, approved commit and
   criteria in each story. Write each key into `backlog.md` as soon as the item is created.
4. Read the items back from Jira and compare them with `backlog.md`.
5. Commit only `backlog.md`. Do not push.

Report the links, the counts, and anything that failed or does not match.
