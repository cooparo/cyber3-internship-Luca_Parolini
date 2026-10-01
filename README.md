# Internship Report

This report is written in [Typst](https://typst.app), a modern alternative to LaTeX. You don't need to know Typst's language to compile the PDF yourself — just install the `typst` CLI and run one command.

## 1. Install Typst

Pick whichever matches your OS:

- **Windows:** `winget install --id Typst.Typst`
- **macOS:** `brew install typst`
- **Linux (Arch):** `pacman -S typst`
- **Linux (other) / no package manager:** download a prebuilt binary from the [Typst releases page](https://github.com/typst/typst/releases), unzip it, and put the `typst` executable somewhere on your `PATH`.
- **Any OS, if you have Rust installed:** `cargo install --locked typst-cli`

Check it worked:

```sh
typst --version
```

## 2. Compile the PDF

From the root of this repository (the folder containing `main.typ`), run:

```sh
typst compile main.typ main.pdf
```

This produces `main.pdf` in the same folder. Re-run this command any time you edit a `.typ` file to regenerate the PDF.

## 3. (Optional) Auto-recompile while editing

Instead of re-running the compile command every time, you can run Typst in watch mode — it recompiles automatically whenever a file changes:

```sh
typst watch main.typ main.pdf
```

Leave this running in a terminal and just keep a PDF viewer open on `main.pdf`; it'll refresh as you save edits.

## 4. (Optional) Editor preview

If you use VS Code, the [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) extension gives you a live side-by-side PDF preview plus autocomplete, without needing to run anything in a terminal.

## Project structure

- `main.typ` — entry point; assembles the whole report and controls page numbering per section.
- `setup/` — document styling (`preamble.typ`) and reusable layout macros (`macros.typ`).
- `sections/` — the actual chapter content, one file per chapter/front-page element.
- `assets/` — images (e.g. the AAU logo).

## Automatic builds

Every push to `main` on GitHub automatically compiles the report and publishes the resulting PDF on the repository's [`latest` release](../../releases/tag/latest) — so you can always grab an up-to-date PDF without compiling anything locally.
