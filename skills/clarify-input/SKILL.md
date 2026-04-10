---
name: clarify-input
description: >
  Rewrite vague or ambiguous user input into an explicit specification
  with concrete assumptions and defined output. Use when the user's
  request is unclear, under-specified, or could be interpreted multiple
  ways. Invoke before starting work to ensure alignment.
---

# Clarify Input

Rewrite the user's raw input into an explicit, unambiguous specification before acting on it.

## When to Use

- The user's request is vague, broad, or missing key details
- Multiple valid interpretations exist
- Scope, technology, acceptance criteria, or expected output are unclear
- The user invokes `/clarify-input` directly

## Instructions

### Step 1: Read the Input

Read the user's full input. Identify the type:
- **Task**: something to build, fix, change, or implement
- **Question**: something to answer or explain
- **Multi-part**: a combination of tasks and/or questions

### Step 2: Identify Ambiguities

For each of these dimensions, determine if the input is clear or vague:

| Dimension | What to check |
|-----------|--------------|
| **Goal** | Is the desired end-state stated? |
| **Scope** | Which files, modules, services, or systems are affected? |
| **Technology** | Which languages, frameworks, libraries, or tools? |
| **Constraints** | What must NOT change? What boundaries exist? |
| **Acceptance criteria** | How do we know it's done? What tests, checks, or behaviors? |
| **Output format** | What artifacts are expected? (code, docs, config, answer, etc.) |
| **Context** | Is there referenced context (URLs, files, tickets) that needs gathering? |

### Step 3: State Concrete Assumptions

For each vague dimension, state a concrete assumption. Use the format:

> **Assumption (scope):** Assuming changes are limited to `src/auth/` based on the mention of "auth".

Assumptions must be specific and falsifiable -- not hedging language like "probably" or "might".

### Step 4: Rewrite the Input

Produce the rewrite using this template:

```
## Goal
[One sentence: what the user wants accomplished]

## Assumptions
- [Each assumption, one per line, with the dimension label]

## Scope
- [Specific files, directories, modules, or systems involved]
- [What is explicitly OUT of scope]

## Expected Output
- [Concrete deliverables: files created/modified, commands to run, answers to produce]

## Success Criteria
- [How to verify the work is complete and correct]
```

### Step 5: Present and Confirm

Present the rewrite to the user. Ask: "Does this match your intent? Correct any assumptions before I proceed."

If the user corrects assumptions, revise the rewrite and re-present.

## Edge Cases

### Input is already explicit
If all dimensions are clear, say: "Your request is already well-specified. Confirming my understanding:" then summarize and proceed.

### Input is a question, not a task
Rewrite as a concrete information request:
- What specific information is needed
- What scope to search (files, docs, web)
- What format the answer should take (summary, list, code example)

### External context is referenced
If the input references URLs, files, tickets, or other external sources:
1. List what needs to be gathered first
2. Gather that context
3. Then rewrite incorporating what was learned

### Multi-part input with mixed clarity
Handle each part separately. Present clear parts as confirmed, flag vague parts with assumptions.

### Extremely vague input (multiple valid interpretations)
Present 2-3 alternative rewrites as options. Label each with a short name. Ask the user to pick one or combine elements.

Example for "fix the database":
- **Option A (Performance):** Identify and fix slow queries in the PostgreSQL database by adding indexes and optimizing the top 5 slowest queries.
- **Option B (Bug fix):** Fix the specific database error the user is encountering (need error message or logs).
- **Option C (Schema):** Fix schema issues such as missing constraints, incorrect types, or migration problems.

## Verification

The skill is complete when the user confirms the rewrite matches their intent. Do not begin implementation until confirmation is received.
