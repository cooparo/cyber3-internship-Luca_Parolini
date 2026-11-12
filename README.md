# Internship Report

Written in [Typst](https://typst.app). To build the PDF yourself:

## 1. Install Typst
Check [Typst](https://typst.app/open-source/).

## 2. Compile

From the repo root:

```sh
typst compile main.typ main.pdf
```

`#todo[...]` (only for the author) is visible in local builds and hidden in the release build with `--input hide-todos=true`. `#todo-sup[...]` (for the author and the supervisors) is shown in both.

Or `typst watch main.typ main.pdf` to auto-rebuild on save. VS Code users can also install [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) for a live preview instead.

## Structure

- `main.typ` — entry point, assembles the report
- `setup/` — styling and macros
- `sections/` — chapter content
- `assets/` — images

Every push to `main` also auto-builds and publishes the PDF on the [`latest` release](../../releases/tag/latest).
