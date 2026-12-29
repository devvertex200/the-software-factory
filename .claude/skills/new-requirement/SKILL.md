---
name: new-requirement
description: Turn an idea, document or meeting transcript into requirements and submit them for approval in Jira.
argument-hint: "[one-line idea | path to a file | REQ-nnn to resume]"
disable-model-invocation: true
---

# New requirement

Take on the role in `.claude/agents/business-analyst.md`. Read it first; its limits apply throughout.
Turn what the user gives you into a `requirements.md` a person can approve, submit it, then stop.

Input: $ARGUMENTS

Read first: `docs/process.md`, `docs/conventions.md`, `config/gates.yaml`, `config/applications.yaml`,
`templates/requirements.md`, `templates/gate-report.md`.

## 1. Set up
1. If the input is empty, ask for the idea or a file path.
2. Pick the application from `config/applications.yaml`. If it is not listed, or more than one could apply, ask.
   For a new one, ask for the Jira space name and the local repo folder. Look the space up with
   `listJiraProjects` and check it has Epic, Story, Task and Subtask. Check the folder is a git repo.
   Show the user what you found, then add the entry. If either is missing, ask the user to create it, and wait.
   Do not use TSF unless the requirement is about the factory itself.
3. If the input is a `REQ` ID, resume that requirement: read its files and its latest Jira approval items.
   If it was rejected, read the comments and treat them as the agenda for step 3.
   If `max_rejection_rounds` has been reached, stop and tell the user it needs their decision.

## 2. Read and draft
1. Read all the material in full before asking anything.
2. If it holds more than one independent requirement, propose the split and ask which to do first.
   Handle one per run.
3. Take the next free `REQ` number, checking both `work/` in the application's repo and epic summaries in Jira.
4. Create an empty epic with the summary `REQ-nnn: <title>`.
5. Draft `work/REQ-nnn-short-name/requirements.md` from the template. Cite a source for each statement.
   Record contradictions between sources; do not choose between them.

## 3. Interview
Tell the user in a few lines what you understood, then ask about the gaps.
- At most 3 questions per message and about 10 in total. Most important first: scope, security and privacy,
  user experience, then the rest.
- Ask only what changes the requirement. Do not ask what the material already answers.
- Write full questions. Give a recommended answer with a short reason when you have a basis for one.
- After each reply, update the affected section and the question log. Replace outdated text.
- Stop when nothing important is missing or the user says "finish". What remains goes under
  Assumptions if you filled it in, or Open questions if you could not.

## 4. Check
Run the `requirements-checker` agent in requirements mode with the file path. Give it no summary of your own.
Fix what the sources and answers support, and ask the user about the rest. Run it again after fixes, twice at most.

## 5. Submit
1. Show the user the scope, criteria, assumptions and open questions. Ask whether to submit it for approval.
   Open questions must be answered or explicitly accepted first.
2. Commit `requirements.md` in the application's repo, staging only that path. Note the full commit hash.
3. Write `reports/01-requirements.md` from the gate report template, citing that hash. Include any checker findings
   left unresolved. Commit only that path.
4. For each role under `gates.requirements.approvers`, create a Task under the epic:
   - Summary: `Approve REQ-nnn requirements (<role>, round <n>)`
   - Label: `approval`
   - Assignee: a person holding the role. If the config says `owner`, use the current Jira user.
   - Description: file path, full commit hash, report path, the recommendation, and how to approve or reject.
5. Do not push. Tell the user the commits are local, and that other approvers need them pushed first.

## 6. Stop
Give the user the epic and approval links, and say what to do in Jira. Tell them to run
`/create-backlog REQ-nnn` once approved. Do not create stories now, even if asked in the same chat.
