# xl-sketch

Quantile sketches for the xlang programming language.

## Commits

- Never add `Co-Authored-By` trailers or any AI attribution to commits, pull requests, tags or release notes unless explicitly asked.
- Write short [Conventional Commits](https://www.conventionalcommits.org/) (`feat: ...`, `fix: ...`) that say what changed.
- release-please makes the releases from them; never edit `CHANGELOG.md` or `.release-please-manifest.json`, or push a version tag, by hand.

## Rules

- No input may end the program, and the memory of a sketch is bounded whatever is counted.
- `src/index.xl` is what the package gives out. A helper of tests stands under `#if test` together with the tests that use it.
