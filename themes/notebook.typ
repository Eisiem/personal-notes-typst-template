#import "../core.typ": caption
#import "../paged.typ": demonstrations, glossary, ilt, qed

// Notebook footer drawings and heading ornament.
#let _paths = (
  "M32 22 C40 3 82 6 84 30 Q85 44 61 43 L40 43 C33 42 39 35 50 36 Q71 37 67 28 M14 29 L16 14 L25 22 Q30 20 34 22 L42 15 L43 30 Q44 43 27 43 Q11 43 14 29 M19 31 q3 4 6 0 M32 31 q3 4 6 0 M27 35 l2 1 1-1 M17 35 l-9-2 M17 37 l-8 2 M40 35 l8-2 M40 37 l7 2 M66 7 l4-1 -3 5 5-1 M77 4 l6-1 -5 7 7-1",
  "M34 33 C17 4 72 -5 66 23 M65 30 Q56 50 37 37 M30 25 C0 43 17 46 53 31 S101 2 69 14 M41 17 q4-5 10-5 M18 7 v10 M13 12 h10 M80 33 v9 M76 38 h8",
  "M25 37 C13 19 39 3 53 16 C67 32 45 45 34 34 C24 23 43 15 46 25 Q48 31 41 29 M25 37 Q19 42 11 42 Q15 47 53 45 C77 45 83 34 77 25 Q70 17 64 29 L58 36 M67 24 L64 15 M75 24 L80 14 M64 15 a3 3 0 1 0-.1 0 M80 14 a3 3 0 1 0-.1 0 M70 31 q2 3 5 0",
  "M32 22 L87 6 L62 39 L50 31 L43 42 L42 27 Z M43 27 L87 6 L50 31 M8 39 l6-3 M20 33 l5-2 M31 29 l3-1",
  "M76 31 Q66 39 58 26 C45 3 10 16 15 32 C20 51 71 48 78 32 Q91 32 92 20 Q82 18 78 26 Q75 17 65 18 Q66 28 76 31 M16 34 Q23 38 29 33 M29 26 v2 M41 36 q9 10 15 0 M39 10 Q37 2 32 6 M43 10 Q45 2 50 5",
  "M27 21 Q48 24 68 20 Q68 43 51 43 Q27 45 27 21 M68 23 C85 15 83 36 65 34 M18 43 Q51 51 80 42 M40 16 C48 11 33 9 42 4 M52 16 Q57 12 52 9 Q49 6 55 3",
  "M50 44 Q55 24 32 17 M51 37 Q51 25 66 14 M47 27 Q29 34 22 10 Q44 7 47 27 M53 25 Q52 4 78 6 Q75 28 53 25 M30 46 Q46 39 66 45",
  "M30 43 C31 33 23 9 46 8 C70 7 61 33 74 40 Q68 47 61 39 Q55 49 49 40 Q42 48 38 40 Q35 45 30 43 Z M39 21 v3 M53 21 v3 M44 26 q2 3 5 0 M20 17 l-6-4 M20 23 l-8 1 M72 17 l5-6 M74 23 l9-2",
)

#let sketch(i) = image(
  bytes(
    "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 52'>"
      + "<path fill='none' stroke='#57618b' stroke-width='2.1' stroke-linejoin='round' stroke-linecap='round' d='"
      + _paths.at(calc.rem(i, _paths.len()))
      + "'/></svg>",
  ),
  format: "svg",
  width: 21mm,
)

#let sparkle = image(
  bytes(
    "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 42 36'>"
      + "<path d='M4 13 L11 4 M7 19 L19 16 M6 25 L14 30' stroke='#ffa9a3' stroke-width='3' stroke-linecap='round'/>"
      + "<path d='M30 8 Q30 21 21 22 Q30 23 30 34 Q31 23 40 22 Q31 21 30 8Z' fill='#c1a8eb'/></svg>",
  ),
  format: "svg",
  width: 10mm,
)

#let ink = rgb("#30334d")
#let pen = rgb("#48588d")
#let rose = rgb("#a45b72")
#let pencil = rgb("#686580")
#let handwriting(body, size: 17pt, color: pen) = text(
  font: ("Caveat", "Libertinus Serif"),
  size: size,
  fill: color,
  weight: "regular",
  body,
)

#let paper = tiling(size: (10mm, 8mm), {
  place(top, dy: 4mm, line(length: 10mm, stroke: .35pt + rgb("#eceaf5")))
})
#let dots = (
  paint: rgb("#cbbde1"),
  thickness: 1pt,
  dash: "dotted",
  cap: "round",
)
#let highlight(body, thickness: 7pt, color: rgb("#ccf3e5")) = underline(
  stroke: (paint: color, thickness: thickness, cap: "round"),
  offset: -1.5pt,
  evade: false,
  background: true,
  body,
)

#let display-title(body, size, thickness) = {
  highlight(handwriting(body, size: size), thickness: thickness)
  h(3mm, weak: true)
  box(sparkle)
}

#let margin-label(kind, size: 16pt, color: rose) = place(
  top + left,
  dx: -42mm,
  block(width: 36mm, align(right, rotate(-3deg, handwriting(
    kind,
    size: size,
    color: color,
  )))),
)

#let document-layout(title, author, subtitle, number, index, body, appendix) = {
  set document(title: title, author: if author == none { () } else { author })
  set text(
    font: ("Kalam", "Libertinus Serif"),
    size: 13pt,
    fill: ink,
  )
  set page(
    paper: "a4",
    margin: (left: 44mm, right: 23mm, y: 25mm),
    fill: paper,
    footer-descent: 20%,
    footer: context align(right + horizon, {
      let n = counter(page).get().first()
      let start = if number == none { 0 } else { (number + 6) * 3 }
      grid(
        columns: (auto, auto),
        align: horizon,
        gutter: 5mm,
        sketch(start + n - 1),
        highlight(handwriting(str(n)), thickness: 10pt, color: rgb("#ffdeea")),
      )
    }),
  )
  set par(leading: .65em, spacing: 1.1em)
  set heading(numbering: "1.1")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(sticky: true, below: 8mm)[
      #margin-label(counter(heading).display(), size: 28pt, color: pen)
      #display-title(it.body, 30pt, 11pt)
    ]
  }
  show heading.where(level: 2): it => block(
    sticky: true,
    above: 8mm,
    below: 4mm,
  )[
    #margin-label(counter(heading).display(), size: 19pt, color: pen)
    #handwriting(it.body, size: 22pt)
  ]
  v(8mm)
  if number != none {
    handwriting(
      [#caption("Chapter") #numbering("I", number)],
      color: rose,
      size: 20pt,
    )
  }
  if author != none {
    h(1fr)
    handwriting(author, color: pencil)
  }
  block(above: 5mm, below: 2mm, display-title(title, 39pt, 14pt))
  v(17mm)
  if index != none {
    index
    pagebreak(weak: true)
  }
  body
  appendix
}

#let contents() = {
  handwriting[#caption("Contents")]
  v(4mm)
  set outline.entry(fill: repeat[ #text(fill: rgb("#bdb1d5"))[·] ])
  show outline.entry.where(level: 1): it => block(
    above: 7mm,
    below: 4mm,
    text(14pt, fill: pen, weight: "bold", it),
  )
  outline(title: none, depth: 2)
}

#let brief(kind, body, color: pencil) = block(above: 5mm, below: 5mm)[
  #margin-label(kind, color: color)#body
]
#let convention = brief.with([#caption("Convention")])
#let example(title, body) = brief(
  [#caption("Example")],
  {
    if title != none {
      strong(title)
      [. ]
    }
    body
  },
  color: pen,
)
#let note = brief.with([#caption("Note")], color: rose)
#let corollary = brief.with([#caption("Corollary")], color: rose)
#let proof(body) = brief([#caption("Proof", short: true)], [#body #h(1fr)#box(
    sym.square.stroked,
  )])

#let featured(
  kind,
  title,
  body,
  framed: false,
  color: rgb("#e9dffd"),
  anchor: none,
  reference: none,
) = {
  block(
    above: 6mm,
    below: 5mm,
    breakable: true,
    width: 100%,
    radius: 4mm,
    outset: if framed { (x: 3mm) } else { 0pt },
    inset: if framed { (y: 3mm) } else { 0pt },
    stroke: if framed {
      (paint: rgb("#c4ade8"), thickness: 1pt, dash: (5pt, 4pt), cap: "round")
    },
  )[
    #anchor#margin-label([#kind#if reference != none { [ #reference] }])
    #if title != none {
      block(sticky: true, below: 2.5mm, highlight(strong(title), color: color))
    }
    #body
  ]
}
#let definition = featured.with([#caption("Definition")], color: rgb("#d5ebff"))
#let method = featured.with([#caption("Method")], color: rgb("#ffe4d0"))

#let badge(body) = text(size: 9pt, body)
#let result(kind, title, body, anchor, reference) = featured(
  kind,
  title,
  body,
  framed: true,
  anchor: anchor,
  reference: reference,
)
#let theorem = result.with([#caption("Theorem")])
#let proposition = result.with([#caption("Proposition")])
#let lemma = result.with([#caption("Lemma")])
#let collected(anchor, back, title, body) = proof([#anchor#back #body])
#let exercise-ref(target, reference, body) = brief(
  [#caption("Exercise")],
  [#link(
      target,
      reference,
    ) #body],
)
#let exercise(title, statement, anchor, answers) = {
  block(above: 7mm, below: 4mm, line(length: 100%, stroke: dots))
  brief([#caption("Exercise")], [#anchor#strong(title). #statement])
  for r in answers { brief([#caption("Solution")], r) }
}
