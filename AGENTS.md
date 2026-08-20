# AGENTS.md

A Typst typesetting template for undergraduate theses/dissertations at China University of Geosciences (Beijing), producing PDFs that conform to the university's *Undergraduate Thesis/Dissertation Format Template (2022 Edition)*.

## File Map

| File | What It Is |
| :--- | :--- |
| `main.typ` | Entry point. All metadata (title, author, college, supervisor, abstract, keywords, acknowledgments, task sheet content) goes here. The main body is also included sequentially via this file. |
| `lib.typ` | Core typesetting `thesis()` function, implementing the cover page, declaration, task sheet, font settings, and numbering. Read-only in general. |
| `examples/01-text.typ` | Text formatting examples: section headings, emphasis, lists, footnotes, blockquotes, `#qizhong` for no-indent paragraphs. |
| `examples/02-equations.typ` | Equation examples: inline equations, numbered equations, `@eq:xxx` cross-referencing, explanatory text after equations. |
| `examples/03-figures.typ` | Figure examples: image insertion, captions, `@fig:xxx` cross-referencing. |
| `examples/04-tables.typ` | Three-line table examples: top line 1.5pt / header line 0.75pt / bottom line 1.5pt, captions, `@tab:xxx` cross-referencing. |
| `examples/05-citations.typ` | Citation examples: single citations, `#multicite(...)` for combined citations. |
| `references.bib` | References in GB/T 7714-2015 format. Chinese references use Chinese titles. |
| `gb7714-bilingual/` | Implementation of GB/T 7714 bibliography rendering. Dependency, read-only. |
| `docs/` | Official university format templates and writing guides – the basis for formatting requirements. |
| `figures/` | Image directory, supporting PNG/JPG/PDF/SVG. |

Note: The five files in `examples/` are usage examples of components, not actual thesis content; students should replace them with real content following their writing style when writing.

## Important Notes

- Do not write Typst syntax or template APIs from memory. Before taking action, consult `.agents/skills/typst/` (`basics.md` for getting started, `tables.md` for tables, `academic.md` for thesis elements, `debug.md` for debugging). You may also use `npx ctx7 library typst "what to query"` to get the library ID, then `npx ctx7 docs <library-id> "what to query"` to pull the latest documentation directly. If `npx` is not available in the terminal (Node.js not installed), remind the user to install Node.js and retry; do not skip verification.
- Do not assume university formatting requirements from memory. The `docs/` folder contains the official formatting template and writing guide; defer to them.
- The Agent cannot see PDF rendering results. After compilation, you **must** use `pdftotext main.pdf -` to spot-check text and numbering. Do not claim "rendered correctly" without verification.
- The content in `examples/` is purely for typesetting demonstration and is not real thesis content. Do not get misled by the example text when replacing it.
- `lib.typ` is read-only by default, unless the student explicitly requests changes to fixed content such as the university name or declaration text.
- When compilation fails, fonts are missing (checkable via `--diagnostics-format human`), or any other issue occurs, report it honestly and fix it. Do not pretend it succeeded.
