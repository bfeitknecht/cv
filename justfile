# The commands for this repository.

# The PDF that `serve` and `build` write.
out := "public/cv.pdf"

# List the commands
default:
    @just --list

# Rebuild public/cv.pdf on every change. Open the PDF in a viewer that reloads.
serve target="src/main.typ":
    @mkdir -p "$(dirname "{{ out }}")"
    typst watch --root . "{{ target }}" "{{ out }}"

# Compile the CV into public/cv.pdf. `target` can be a private copy, such as .private/main.typ.
build target="src/main.typ":
    @mkdir -p "$(dirname "{{ out }}")"
    typst compile --root . "{{ target }}" "{{ out }}"

# Format every file (treefmt.toml). --check only reports.
[arg("check", long, value="--ci")]
fmt check="":
    treefmt {{ check }}

# Compile in a temporary directory. A warning, such as a missing font, is an error.
test:
    #!/usr/bin/env bash
    set -euo pipefail
    tmp="$(mktemp -d)"
    trap 'rm -rf "${tmp}"' EXIT
    typst compile --root . src/main.typ "${tmp}/cv.pdf" 2>"${tmp}/log" || { cat "${tmp}/log"; exit 1; }
    if [[ -s "${tmp}/log" ]]; then cat "${tmp}/log"; exit 1; fi

# Everything CI runs: format, test
check: (fmt "--ci") test

# Remove build output
clean:
    rm -rf public
