# Personal Notes

Personal Notes is a [Typst](https://typst.app/) package for writing lecture notes, study guides, and problem sets. Write your definitions, examples, theorems, and exercises once, then switch themes without changing the content.

## Choose a theme

- **Classic** pairs serif headings with framed statements and a formal title page.
- **Notebook** uses ruled paper, handwritten headings, and labels in the margins.
- **Modern** uses illustrated cards, bold typography, and color-coded tables.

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

For the intended typography, use Bitter and Bricolage Grotesque for Classic, Kalam and Caveat for Notebook, or Bricolage Grotesque and DejaVu Sans Mono for Modern.
