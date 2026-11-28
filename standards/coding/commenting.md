# Commenting conventions

These observations are based on the user's existing Vimscript configuration, CMake configuration, and Windows batch script.

## Purpose

Use comments to explain:

- Why a block exists.
- The intent of a non-obvious operation.
- A constraint, edge case, or external behavior.
- A workaround and the reason it is necessary.
- A temporary limitation or future consideration that would otherwise be unclear.

Do not use comments to repeat an obvious statement of what the next line does.

## Tone

- Use direct, plain language.
- Write comments as explanations to another developer, not as formal documentation for its own sake.
- Keep comments close to the code they explain.
- Prefer a short paragraph before a logical block when the explanation applies to several lines.
- Use short inline comments for a local clarification.
- Keep spelling and grammar clear; do not imitate incidental typos in older files.

## Grouping

The inspected files use visible section dividers to separate larger areas:

- The CMake file uses uppercase section labels.
- The Vim configuration uses repeated comment characters and descriptive section names.
- The batch script uses short REM comments before logical blocks.

This is a useful navigation convention for files with several distinct sections, but it is not mandatory for every file. Use the comment syntax and conventions of the language.

## Comment density

- Do not comment every line.
- Do not add comments that merely translate code into English.
- Do not leave comments that describe behavior which has since changed.
- Update or remove comments when the implementation changes.
- Do not turn every private function or local variable into a documentation exercise.
- Follow the language and repository's documentation-comment requirements for public APIs.

## Notes and temporary workarounds

Use labels such as NOTE, TODO, or FIXME only when they add useful classification.

A workaround comment should explain the reason for the workaround, not merely announce that it is a workaround. If the reason is not known, investigate it or state that it is unknown rather than inventing an explanation.
