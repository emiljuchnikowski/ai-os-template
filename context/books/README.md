# Books — sources for reference skills

Raw text of books/courses you own and want the OS to *know* (not just grep). The pattern (book-to-skill):

1. Raw TXT lands here as the source of truth (one folder per book). **It stays out of any public repo — this content is copyrighted.** The `.gitignore` blocks `context/books/**` content by default; lift that only if your OS repo is private and you own the material.
2. Verify the extraction before distilling — two silent-corruption checks learned the hard way:
   - `pdfimages -list` on the source PDF: tables and figures are often JPEGs that `pdftotext` drops without a trace; recover them visually (e.g. `pdftoppm -r 200` + reading the renders) into a `tabele-zrodlowe.md` companion file.
   - grep the TXT for `fi` and `fl`: some fonts carry no ToUnicode map for ligatures and every `fi`/`fl`/`ff` vanishes (`firma`→`rma`). If so, re-extract with a tool that preserves them and keep the extraction script next to the TXT — a corrupt source poisons every agent that reads it.
3. Distill into a reference skill: `.claude/skills/<book>/SKILL.md` with the core ideas + an index, and a `chapters/` folder loaded on demand — plus a calibration/critique section per chapter (what aged badly, what never applied to you).
4. **A reference skill is not done until its consumers point at it**: edit the SKILL.md of every skill that should use it as an education layer. The consuming skill references the reference skill — a one-directional link the other way is invisible at runtime.
