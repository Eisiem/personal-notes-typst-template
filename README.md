# Personal Notes

Personal Notes is a [Typst](https://typst.app/) package for writing lecture notes, study guides, and problem sets. Write your definitions, examples, theorems, and exercises once, then switch themes without changing the content.

## Choose a theme

- **Classic** pairs serif headings with framed statements and a formal title page.
- **Notebook** uses ruled paper, handwritten headings, and labels in the margins.
- **Modern** uses illustrated cards, bold typography, and color-coded tables.

| Theme | Fonts |
|---|---|
| Classic | [Bitter](https://fonts.google.com/specimen/Bitter) (Regular and Medium) for the title and headings, [Bricolage Grotesque](https://fonts.google.com/specimen/Bricolage+Grotesque) (Regular and ExtraBold) for text, and DejaVu Sans for the method icon. |
| Notebook | [Kalam](https://fonts.google.com/specimen/Kalam) (Regular and Bold) for text and [Caveat](https://fonts.google.com/specimen/Caveat) for handwritten headings and margin labels. Libertinus Serif is the fallback. |
| Modern | [Bricolage Grotesque](https://fonts.google.com/specimen/Bricolage+Grotesque) (Regular and ExtraBold) for text and DejaVu Sans Mono for code, labels, and page numbers. |

Install the fonts for your chosen theme in your user account before compiling.
On Linux, copy the font files into `~/.local/share/fonts/` and run
`fc-cache`, then use `typst fonts` to check that Typst sees them. The Typst
CLI includes Libertinus Serif and DejaVu Sans Mono. If DejaVu Sans is
missing for Classic, install it from the [DejaVu project](https://dejavu-fonts.github.io/).

Local installation is temporary while we wait for Typst to handle package
font dependencies automatically. [Typst issue #2469](https://github.com/typst/typst/issues/2469)

## Try it out

Save the following example as `example.typ` next to `lib.typ` and run `typst compile example.typ`.

```typst
#import "lib.typ": *
#show: notes.with(title: "Number theory", terms: "alphabetical")

= Parity

#definition[Even integer][An integer is even if it is divisible by two.]

#theorem[Adding even integers][
  The sum of two even integers is even.
][
  Write the integers as $2a$ and $2b$. Their sum is $2(a + b)$,
  which is divisible by two.
]

#demonstrations()
```

Classic is the default. To try Notebook, replace the import with these two lines. Use `modern` in both places for Modern.

```typst
#import "lib.typ": bind, notebook
#let (notes, definition, theorem, demonstrations, ..) = bind(notebook)
```

Typst builds a linked table of contents from your headings. The theorem number links to its proof, and the proof links back. Definitions appear in an alphabetical glossary. Use `terms: "thematic"` to group them by chapter instead.
