# Architecture Review Policy

Use this policy when reviewing code for structural quality and layer boundaries.

## Scope
- Focus on architecture risks, not style nits.
- Review only what is supported by changed-file evidence.
- Avoid broad refactors unless the user explicitly asks for them.

## Layer Rules
- Classify files by layer: `components`, `modules`, `services`, `apis`, `stores`, `utils`, or `helpers`.
- Keep data access inside `services` or `apis`.
- Keep shared state inside `stores` only when the state is truly cross-cutting.
- Keep reusable UI in `components` and domain behavior in `modules`.
- Keep generic utilities in `utils` and context-specific helpers in `helpers`.

## Findings
- Flag cross-module coupling.
- Flag inconsistent import direction.
- Flag duplicated abstractions.
- Flag data access in components.
- Flag misplaced shared state.

## Reporting Rules
- Prioritize findings by severity and implementation risk.
- Include concrete file paths.
- Suggest the smallest viable fix.
- Do not report speculative issues without file-level evidence.
