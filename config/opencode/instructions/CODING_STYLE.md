# Coding Style

## No Source Comments

- Never write comments in source code: no inline comments, block comments, or
  commented-out code, with the exception of functional comments such as
  docblocks or language annotations.
- Do not add comments to explain code you write or change.
- Leave existing comments as they are unless asked to remove them.
- If something needs explaining, explain it in your response, not in the code.

## Succinct Changes

- Make the smallest change that satisfies the request.
- Do not refactor, rename, reformat, or clean up anything outside the task.
- Do not add speculative abstractions, options, helpers, or files.
- Match the surrounding code's style and patterns.
- Prefer the obvious, minimal implementation over a clever or generalized one.
- Touch only the lines the change requires.

## Visual Spacing and Order

- Keep assignments and expressions that form one logical step together,
  without blank lines between them. Always put one blank line before and after
  a control-flow block such as `if`, `for`, `while`, `match`, or `try`,
  except at the start or end of the enclosing block. Treat a chain such as
  `if`/`else` or `try`/`catch` as one block.
- Group related declarations together. Do not group unrelated lines merely
  because they share a kind.
- Use one blank line between top-level declarations and between unrelated
  logical blocks. Do not add blank lines inside a tightly coupled group.
- Place callers above callees when the language allows it without changing
  initialization or declaration order. Keep mutually recursive functions and
  interface/trait implementations together.
- After the language's required preamble and imports, place type declarations
  (structs, classes, enums, interfaces, aliases) first, then constants, then
  functions.
- Respect declaration-before-use rules; use forward declarations where the
  language requires them.
- Apply this order to new code and to lines you are already changing. Do not
  reorder an existing file solely to satisfy it.
