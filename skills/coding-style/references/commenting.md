# Commenting

Comments should help another developer understand the code. They should explain intent and reasoning, not repeat the implementation.

## Use comments to explain

- Why a block or operation exists.
- The intent of a non-obvious operation.
- Constraints, edge cases, or external behavior.
- Why a workaround is necessary.
- A temporary limitation or future consideration that would otherwise be unclear.

## Tone and placement

- Use direct, plain language.
- Keep comments close to the code they explain.
- Put a short explanation before a logical block when it applies to several lines.
- Use an inline comment for a local clarification.
- Prefer a short paragraph over several fragmented comments when one explanation covers the whole block.

## Grouping

- Use section headings to separate major areas in longer files.
- Keep section labels descriptive and consistent with the language's comment syntax.
- Do not add section banners to short files or small functions that do not need them.

## Comment density

- Do not comment every line.
- Do not translate obvious syntax into English.
- Do not leave comments that describe behavior which has since changed.
- Update or remove comments when the implementation changes.
- Do not turn every private function or local variable into a documentation exercise.
- Follow the language and repository's documentation-comment requirements for public APIs.

## Labels and workarounds

Use labels such as NOTE, TODO, or FIXME only when they add useful information. A workaround comment should explain why the workaround exists. If the reason is unknown, investigate it or state that it is unknown rather than inventing an explanation.
