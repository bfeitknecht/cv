# cv

The knot is `origin`. Push only there. GitHub is a mirror. Tag only on request.

## Boundaries

- Content goes in `src/main.typ`, layout in `src/lib.typ`. Update [docs/api.md](docs/api.md) with the library.
- Never commit files from `.private/` or a PDF.
- A missing font is an error.

## Finish

- Run `just fmt`, then `just check`. CI runs the same checks.
- Look at the PDF after a layout change: `just compile`.
