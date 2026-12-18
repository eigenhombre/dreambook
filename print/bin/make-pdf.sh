#!/bin/bash
# Export book.org to build/book.pdf with Emacs Org mode and LuaLaTeX.

# Set EMACS in the environment to use a different Emacs.

set -euo pipefail

emacs=${EMACS:-/Applications/Emacs.app/Contents/MacOS/Emacs}

cd "$(dirname "$0")/.."

mkdir -p build
rm -f build/book.{pdf,tex} # a failed export must not leave stale output

"$emacs" --batch -Q --eval '
(progn
  (require (quote ox-latex))
  (push (list "memoir"
              "\\documentclass{memoir}"
              (cons "\\chapter{%s}" "\\chapter*{%s}")
              (cons "\\section{%s}" "\\section*{%s}")
              (cons "\\subsection{%s}" "\\subsection*{%s}"))
        org-latex-classes)
  (setq org-latex-compiler "lualatex"
        org-latex-pdf-process
        (list (concat "latexmk -lualatex -interaction=nonstopmode"
                      " -halt-on-error -output-directory=%o %f"))
        ;; Show <1985-01-20 Sun> as "Sunday, January 20":
        org-latex-active-timestamp-format "%s"
        org-time-stamp-custom-formats
        (cons "%A, %B %-d" "%A, %B %-d %H:%M"))
  (setq-default org-display-custom-times t)
  ;; Org 9.7 keeps the angle brackets around custom formats:
  (push (lambda (s _backend _info) (replace-regexp-in-string "[<>]" "" s))
        org-export-filter-timestamp-functions)
  (find-file "book.org")
  (org-export-to-file (quote latex) "build/book.tex"
    nil nil nil nil nil (function org-latex-compile)))'

echo "Wrote $PWD/build/book.pdf"
