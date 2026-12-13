#!/usr/bin/env bash
# Usage: bash WORKSPACE/articles/build-pdf.sh [path/to/article.tex]
# No installation, system format generation, or writes to HOME are required.
set -euo pipefail

die() { printf 'build-pdf: %s\n' "$*" >&2; exit 1; }
[[ $# -le 1 ]] || die 'usage: build-pdf.sh [article.tex]'
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
source_file=${1:-"$script_dir/nierozstrzygalnosc-slabej-bisymilarnosci-bpp.tex"}
[[ -f "$source_file" && "$source_file" == *.tex ]] || die "missing .tex source: $source_file"
source_dir=$(cd -- "$(dirname -- "$source_file")" && pwd -P)
source_name=$(basename -- "$source_file")
job_name=${source_name%.tex}
for tool in xelatex latexmk kpsewhich mktemp; do
    command -v "$tool" >/dev/null || die "required command not found: $tool"
done

# Each invocation owns its format and auxiliary files. Rebuilding the format
# avoids stale formats after a TeX upgrade and allows concurrent invocations.
mkdir -p -- "$source_dir/.build"
build_dir=$(mktemp -d "$source_dir/.build/xelatex.XXXXXXXX")
printf 'Build files and logs: %s\n' "$build_dir"
staged_pdf=
trap 'status=$?; if [[ -n "$staged_pdf" ]]; then rm -f -- "$staged_pdf"; fi; if (( status != 0 )); then printf "Build failed; diagnostics retained in %s\n" "$build_dir" >&2; fi' EXIT

export TEXMFHOME="$build_dir/texmf-home"
export TEXMFVAR="$build_dir/texmf-var"
export TEXMFCONFIG="$build_dir/texmf-config"
export TEXMFCACHE="$build_dir/texmf-cache"
export XDG_CACHE_HOME="$build_dir/cache"
export VARTEXFONTS="$build_dir/texfonts"
export TEXMFOUTPUT="$build_dir"
export TMPDIR="$build_dir/tmp"
mkdir -p -- "$TEXMFHOME" "$TEXMFVAR" "$TEXMFCONFIG" "$TEXMFCACHE" \
    "$XDG_CACHE_HOME" "$VARTEXFONTS" "$TMPDIR" "$build_dir/format" "$build_dir/output"

# No !! prefixes: search the installed trees directly, bypassing broken ls-R.
export TEXMF='{.,/etc/texmf,/usr/share/texmf,/usr/share/texlive/texmf-dist}'
export TEXFORMATS="$build_dir/format"
export MKTEXFMT=0 MKTEXTFM=0 MKTEXPK=0

# The installed fallback language.dat may contain only English. Supply an
# explicit local configuration so Polish hyphenation is compiled into XeLaTeX.
printf '%s\n' 'english loadhyph-en-us.tex' '=usenglish' '=american' \
    'polish loadhyph-pl.tex' > "$build_dir/format/language.dat"
(
    cd -- "$build_dir/format"
    xelatex -ini -etex -interaction=nonstopmode -halt-on-error \
        -no-shell-escape -jobname=xelatex xelatex.ini
) > "$build_dir/format-build.log" 2>&1 || {
    tail -n 60 "$build_dir/format-build.log" >&2
    die 'local XeLaTeX format generation failed'
}
[[ -s "$build_dir/format/xelatex.fmt" ]] || die 'format generation produced no format'

# Run beside the source for relative inputs/images. Ignore global, user and
# project latexmk rc files; use only the explicit engine and local format.
(
    cd -- "$source_dir"
    latexmk -norc -pdfxe -interaction=nonstopmode -halt-on-error -file-line-error \
        '-xelatex=xelatex -fmt=xelatex -no-shell-escape %O %S' \
        -outdir="$build_dir/output" "./$source_name"
) > "$build_dir/latexmk.log" 2>&1 || {
    tail -n 80 "$build_dir/latexmk.log" >&2
    die 'article compilation failed'
}
[[ -s "$build_dir/output/$job_name.pdf" ]] || die 'compilation produced no PDF'

# Publish only a successful build, atomically, preserving an earlier PDF on
# errors. Keep local logs/auxiliaries for inspection (nothing goes into HOME).
staged_pdf=$(mktemp "$source_dir/.build-pdf.XXXXXXXX")
cp -- "$build_dir/output/$job_name.pdf" "$staged_pdf"
mv -f -- "$staged_pdf" "$source_dir/$job_name.pdf"
staged_pdf=
printf 'PDF: %s\n' "$source_dir/$job_name.pdf"
printf 'Compilation log: %s\n' "$build_dir/latexmk.log"
