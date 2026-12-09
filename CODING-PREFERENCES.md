# Repository Coding Preferences

These conventions are repository-wide so work stays consistent across machines and developers.

## 4D Parameter Style

- Prefer named parameters only in 4D methods.
- Never use numbered parameters ($0, $1, etc.) in new or refactored code.
- Do not mix named and numbered parameter styles in the same method.
- In #DECLARE methods with optional parameters, initialize defaults using Choose(Count parameters<...; default; namedParam), and update all parameter-count handling when adding new optional parameters.

## Header Change Notes

- Document meaningful method changes in the method header at least once per day or once per feature.
- Use concise change-note format:
  - <Developer Name>, YYYY-MM-DD - <short description>
- Date should reflect when the bulk of the work occurred (it can be a prior day).
- For wrapped continuation lines, assume fixed-width font and optionally indent wrapped lines for readability.

## Prefer the native command

- **If a native 4D command does what a method does by hand, use the command and let the method become a wrapper.** The public name and signature stay; the implementation shrinks to a few lines. Foundation carries a lot of code written before the command existed — `Generate digest` replaced 359 lines of hand-written MD5, `BASE64 ENCODE`/`BASE64 DECODE` another 160.
- **Prove equivalence before and after, every time.** Write the assertions against the *existing* implementation first and confirm they pass, then swap and confirm they still do. Assertions written after the change only describe the replacement.
- Choose a corpus for where the two could disagree, not where they obviously agree: empty input, block and padding boundaries, characters above 127, embedded line endings, and something long. Every real difference found so far in this work — an ISO-8859-1 digest, a stray leading carriage return, a decoder that silently ignored whitespace — came from a boundary case, not from reading the code.
- Where the command does less than the method did, keep the difference deliberately and say so in the header. `BASE64 ENCODE` does not wrap at 76 characters, so the wrapping stayed in the wrapper.

## Spelling

- **Anything exposed uses US spelling** — `Initialized`, not `Initialised`. That means method names, object and `Storage` keys, and anything else resolved by name at runtime or read across the component boundary. Foundation was written by an American in 2003 and its provenance decides this, not the author of the moment.
- **Local variables and prose are the author's choice** — method header comments included. A `$localisedString_t` that never leaves its method is fine, as are British comments and notes. The one exception is a comment naming an existing identifier: quote it as it is actually spelled, or the comment stops matching the code.
- The line falls there because exposed names are matched, not just read. `Fnd_Gen_Reset` builds `<module>_Initialized_b` as a formula and swallows the errors by design, so a module that spells its own flag `Initialised` is silently never reset. A slip in an exposed name is a defect; in a local or a comment it is nothing.

## Compatibility

- For 4D 20 LTS compatibility, keep Compiler_xxx method declarations for #DECLARE methods; do not remove or comment out those entries.

## Scope

- Preserve existing method header blocks during refactors; avoid large stylistic rewrites when not required by the task.

## Tooling

- 4D rewrites source on its own — opening the project under a different version flips the declaration toggles and restyles command tokens. That churn is committed rather than discarded, so that a real edit cannot be lost inside it.
- `.githooks/pre-commit` sorts each staged `.4dm` into 4D's own rewrites, an expected declaration toggle, a hand comment, or a real edit. It reports and never blocks. Enable it once per clone:

```
git config core.hooksPath .githooks
```
