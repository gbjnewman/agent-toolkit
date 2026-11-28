# Vimscript conventions

Evidence: the inspected Vim configuration in the user's dotfiles repository.

## Naming and scope

- Use descriptive variable names.
- Use script-local scope (s:) for values that are private to the script when that is the intended scope.
- Preserve Vim's established option and mapping conventions rather than inventing a new abstraction around them.

## Layout

- The inspected configuration uses explicit line continuation with a leading backslash on continuation lines.
- It uses section banners to separate plugin configuration, settings, mappings, autocommands, and other groups.
- The file contains both tabs and spaces in different areas, so there is not enough evidence to impose one indentation rule on every Vimscript file. Preserve the local file's formatting.

## Comments

The configuration uses short comments to explain settings, mappings, and non-obvious behavior. Follow commenting.md, but preserve Vimscript-specific syntax and the surrounding file's conventions.
