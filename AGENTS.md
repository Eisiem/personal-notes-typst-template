# Project Instructions

## Architecture

- Separate semantic structure, rendering logic, and visual presentation.
- Maintain a single shared semantic core.
- Implement themes as independent modules with a consistent public interface.
- Never introduce theme-specific dependencies into the core.
- Avoid duplicated logic and unnecessary abstractions.
- Keep output-specific rendering logic separate from document semantics.

## Compatibility

- Preserve public API compatibility whenever possible.
- All themes must support the shared semantic block interface.
- Theme changes must not require modifications to document content.
- Preserve numbering, references, glossaries, and other semantic behavior across themes.

## Code conventions

- Use English for all identifiers, comments, documentation, and filenames.
- Follow idiomatic Typst conventions.
- Prefer composition over complex conditional logic.

## Verification

- Compile representative documents for every affected theme.
- Check for functional and visual regressions.
- Test shared features across all themes.
- Never consider a refactoring complete until its compatibility has been verified.

## Documentation

- Keep documentation consistent with the implementation.
- Document public API changes and architectural decisions.
- Do not advertise unimplemented features as available.

## Theme implementation

- Each theme must explicitly implement its supported components.
- Do not use implicit fallbacks or inheritance between themes.
- Unimplemented components must raise an explicit error when used.
- Shared implementation utilities are allowed to avoid unnecessary duplication.
- Maintain a common semantic API across themes.
- Use Classic as the default theme, not as a fallback implementation.

## Testing

- Maintain a shared, comprehensive test suite for all themes.
- Compile the same reference documents under every theme, changing only the theme configuration.
- Reference documents must cover every public semantic block and shared feature, including numbering, references, glossaries, and indices.
- Verify that all themes produce semantically equivalent results.
- Maintain theme-specific visual regression baselines.
- Every new semantic feature must include corresponding shared tests.

