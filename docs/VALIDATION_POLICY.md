# Validation Policy

Use this policy when validating a change before merge.

## Scope
- Run only the minimum checks relevant to the task.
- Do not run unrelated heavy checks when the change scope is small.
- Do not report a check as passed unless it was actually executed.

## Check Selection
- Small UI change: validate imports, rendering assumptions, and affected component states.
- Reusable component change: validate imports, update affected tests and stories, and check relevant states.
- Logic or data-flow change: validate the affected behavior with tests or another direct verification path.
- Broad or release-oriented change: prefer the existing project scripts.

## Reporting Rules
- Report the exact command and result for each check run.
- If a script is missing or broken, report the blocker and a practical workaround.
- Include residual risk for anything not verified.

## Validation Expectations
- Keep checks aligned with the repository validation matrix.
- Use the minimal check that can confirm or reject the current hypothesis.
