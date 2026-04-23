# agents

Guidelines and skill playbooks for AI agents working in this repository.

## Available Skills

| File                     | Purpose                                                    |
|--------------------------|------------------------------------------------------------|
| `MainAgent.md`           | Project context, architecture, and build reference         |
| `skill_plan.md`          | How to plan a feature like a senior C++ developer          |
| `skill_develop.md`       | How to implement C++ code with Google style best practices  |
| `skill_unit_test.md`     | How to write GTest and GMock unit tests                    |
| `skill_review.md`        | How to review C++ and CMake code as an expert              |
| `skill_advanced_test.md` | Benchmarking, profiling, sanitisers, and fuzz testing      |

## How to Use a Skill

Before starting a task, identify which skill applies and read it first:

```
Planning a new feature      → agents/skill_plan.md
Writing C++ or CMake code   → agents/skill_develop.md
Writing unit tests          → agents/skill_unit_test.md
Reviewing code or a PR      → agents/skill_review.md
Benchmarking / profiling    → agents/skill_advanced_test.md
```

Follow the skill's **Process** steps in order. Apply its **Rules** without
exception. Produce the **Output / Deliverables** it specifies.

---

## Creating a New Skill

When a recurring task is not covered by an existing skill, create a new one
by following these steps:

### 1. Location

Place the new skill file in this folder (`agents/`) with the prefix `skill_`:

```
agents/skill_<name>.md
```

Examples: `skill_refactor.md`, `skill_release.md`, `skill_debug.md`.

### 2. Required Sections

Every skill file must contain these sections in this order:

```markdown
# <Skill Name> Skill

One-sentence description of what this skill accomplishes.

## When to Use
Conditions or triggers for applying this skill.

## Process
Numbered, ordered steps an agent must follow.

## Rules
Non-negotiable constraints — things the agent must never skip.

## Output / Deliverables
What this skill produces when applied correctly.
```

### 3. Format Rules

- Write steps as imperatives ("Do X", not "X should be done").
- Keep each step focused on one action.
- Rules must be observable — an agent or reviewer can check whether each
  rule was followed.
- Do not include project-specific hardcoded names; keep the skill generic
  enough to apply across similar projects.

### 4. Register the Skill

After creating the file, add a row for it in both:

- The **Files** table in this `README.md`
- The **Skills** table in `agents/MainAgent.md`
