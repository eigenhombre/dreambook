# Print edition

`book.org` is the book: LaTeX settings, plus includes for the text.

    # Regenerate the sample text and cover in lorem/:
    bin/gen-lorem.bb

    # Export book.org to build/book.pdf:
    bin/make-pdf.sh

Needs Babashka and ImageMagick for the sample text; Emacs and TeX Live
(`latexmk`, LuaLaTeX, `memoir`) for the PDF.
