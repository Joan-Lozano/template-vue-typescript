# Component Devtools Policy

Use this policy when creating or updating a reusable React component.

## Scope
- Use this policy only for reusable components.
- Keep source, test, and Storybook synchronized.
- Do not colocate tests or stories next to the component source file.
- Do not introduce TypeScript-first artifacts unless the user explicitly requests TypeScript.

## Structure
- Source: `src/<path>/Component.jsx`
- Test: `src/devtools/tests/<path>/Component.test.jsx`
- Story: `src/devtools/storybook/<path>/Component.stories.jsx`

## Naming Rules
- React components and component `.jsx` files use PascalCase.
- Non-component files use camelCase.
- Keep file names aligned with the exported component symbol.

## Coverage Rules
- Update the mirrored test and story whenever the component behavior changes.
- Cover relevant states such as loading, empty, error, and disabled when applicable.
- Reuse existing test utilities, decorators, fixtures, mocks, and providers when available.

## Change Rules
- Only create or update files that belong to the requested component scope.
- Prefer existing patterns before introducing new abstractions.
