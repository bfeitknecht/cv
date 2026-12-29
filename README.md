# cv

My CV, written in [Typst](https://typst.app).

```mermaid
flowchart LR
  main[src/main.typ: content] --> pdf[(public/cv.pdf)]
  lib[src/lib.typ: layout] --> main
  assets[src/assets: icons] --> lib
```

`src/main.typ` holds the content. `src/lib.typ` holds the layout. The surface
of the library is in [docs/api.md](docs/api.md).

## Setup

The flake supplies Typst, just, treefmt and the fonts (STIX Two, Commit Mono
Nerd Font). Enter the shell with direnv (`direnv allow`) or `nix develop`.

## Develop

```sh
just serve         # rebuild public/cv.pdf on every change
just build         # build public/cv.pdf
just fmt           # format every file
just check         # everything CI runs: format, a build without warnings
just clean         # remove public/
```

`serve` and `build` take a target. Keep a private copy, for example with
more contact details, in `.private/` (git ignores it):

```sh
just serve .private/main.typ
```

Import the library from there with `#import "../src/lib.typ": *`.

## Layout

```text
src/main.typ   the content of the CV
src/lib.typ    the layout: resume, icon, education, work, project, skill
src/assets/    contact icons (SVG)
docs/api.md    the surface of the library
.private/      private copies, not in git
public/        the output, not in git
```
