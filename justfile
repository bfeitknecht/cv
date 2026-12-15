# The commands for this repository.

# The PDF that `compile` and `watch` write.
out := "public/cv.pdf"

# List the recipes
default:
    @just --list

# Compile the CV into public/cv.pdf. `target` can be a private copy, such as .private/main.typ.
compile target="src/main.typ":
    @mkdir -p "$(dirname "{{ out }}")"
    typst compile --root . "{{ target }}" "{{ out }}"

# Recompile public/cv.pdf on every change. Open the PDF in a viewer that reloads.
watch target="src/main.typ":
    @mkdir -p "$(dirname "{{ out }}")"
    typst watch --root . "{{ target }}" "{{ out }}"

# Format every file (treefmt.toml). `just fmt --check` only reports (CI uses it).
fmt *flags:
    treefmt {{ if flags == "--check" { "--ci" } else { flags } }}

# Do the format check and compile. Writes no files in the repository.
check: (fmt "--check")
    #!/usr/bin/env bash
    set -euo pipefail
    tmp="$(mktemp -d)"
    trap 'rm -rf "${tmp}"' EXIT
    typst compile --root . src/main.typ "${tmp}/cv.pdf" 2>"${tmp}/log" || { cat "${tmp}/log"; exit 1; }
    # A missing font is only a warning in Typst. Here it is an error.
    if [ -s "${tmp}/log" ]; then cat "${tmp}/log"; exit 1; fi
    echo "check: passed"

# Remove the files that the recipes make
clean:
    rm -rf public
