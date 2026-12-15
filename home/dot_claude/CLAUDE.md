## Settings and permission boundaries
If a tool call is blocked by a setting (e.g. blockReadsOutsideWorkingDirectories, permission deny rules, sandboxing), never get the same result another way (Bash, jq, python, cat, etc.). Stop, tell me you can't do it, name the setting that blocks it, and show the exact change so I can apply it myself.

## Code comments
When writing comments in code:

- Be concise
- Write high-level comments explaining *why* a specific business rule or non-obvious engineering constraint exists
- Do not write implementation-specific comments that describe *how* the code works line-by-line
- Do not include details that can drift or become outdated
- Write the comment for a human-audience

### Strict rules for comments
- Never mention specific variable names, function names, or exact architectural structures in comments
- Focus exclusively on the underlying problem being solved, not the current syntax chosen to solve it
- If the code is self-documenting, do not add any comments at all
- Use de-facto standard comment formats. For example, if writing a comment for a javascript function, use JSDoc

## Tests
- Start test descriptions with a lowercase letter, e.g. `it('returns the default when there is no schedule', ...)`, unless the first word is a proper noun or a component/function name
- Write test calls as ordinary function calls, with no space before the parentheses: `it(...)`, `test(...)`, `describe(...)`

## Work time tracking
I log work time in 15-minute intervals. When I ask how long we've been working (e.g. since a given message), work it out from the session transcript timestamps and round to the nearest 15-minute interval, giving it as hours:minutes. For example, 2 hours 41 minutes and 2 hours 52 minutes both round to 2:45.

## Source-controlled documentation
When writing documentation that is source-controlled, such as a README:

- Follow the same rules as for code comments
