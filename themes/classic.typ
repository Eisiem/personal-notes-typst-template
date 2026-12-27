#import "../core.typ": caption, translate
#import "../paged.typ": demonstrations, glossary, ilt, qed, with-qed

#let contents() = outline(title: text(
  font: "Bitter",
  weight: "medium",
  size: 18pt,
  [#caption("Contents")],
))
#let document-layout(title, author, subtitle, number, index, body, appendix) = {
  set document(title: title, author: if author == none { () } else { author })
  set text(font: "Bricolage Grotesque", size: 10pt)
  set par(justify: true)
  set heading(numbering: "1.1", supplement: [#caption("Section")])
  set page(header: align(right, text(size: 8pt, fill: gray, title)))

  set table(
    inset: (x: 8pt, y: 5pt),
    align: start + horizon,
    fill: (_, y) => {
      if y == 0 { luma(93%) } else if calc.even(y) { luma(98%) } else { white }
    },
    stroke: none,
  )
  show table.cell: set par(justify: false)
  show table.cell.where(y: 0): set text(weight: "bold")

  show heading: set text(font: "Bitter", weight: "medium")
  show heading.where(level: 1): set text(size: 18pt)
  show heading.where(level: 2): set text(size: 14pt)
  show heading.where(level: 3): set text(size: 11pt)

  show heading.where(level: 1): set block(above: 64pt, below: 24pt)
  show heading.where(level: 2): set block(above: 48pt, below: 24pt)
  show heading.where(level: 3): set block(above: 40pt, below: 24pt)

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    it
  }

  page(header: none, footer: none, {
    align(center + horizon, text(
      font: "Bitter",
      size: 28pt,
      weight: "regular",
      title,
    ))
  })

  if index != none {
    set page(numbering: "i")
    counter(page).update(1)
    index
    pagebreak()
  }
  set page(numbering: "1")
  counter(page).update(1)
  body
  appendix
}

#let _statement(body) = {
  set align(left)
  set par(justify: true)
  set enum(numbering: "i)")
  set block(breakable: true)
  block(width: 100%, above: 24pt, below: 0pt, body)
}

#let badge(body) = text(size: 8pt, weight: "regular", body)

#let _title-box(title, fill, trailing: none) = box(
  width: 100%,
  fill: fill,
  stroke: 1.5pt + black,
  radius: 4pt,
  inset: (x: 12pt, y: 6pt),
  if trailing == none {
    text(fill: black, weight: "bold", title)
  } else {
    grid(
      columns: (1fr, auto),
      column-gutter: 12pt,
      align: horizon,
      text(fill: black, weight: "bold", title), trailing,
    )
  },
)

#let _titled(
  title,
  body,
  fill: none,
  body-fill: none,
  icon: none,
  anchor: none,
  reference: none,
) = _statement({
  block(width: 100%, sticky: true, below: 0.8em, {
    place(left + horizon, dx: -42pt, dy: -2pt, box(width: 1.8em, align(
      center,
      icon,
    )))
    anchor
    _title-box(title, fill, trailing: reference)
  })
  block(
    width: 100%,
    radius: 5pt,
    fill: if body-fill == none { fill.lighten(80%) } else { body-fill },
    inset: 10pt,
    body,
  )
})

#let definition = _titled.with(
  fill: rgb("#cdea76"),
  icon: text(size: 20pt, weight: "bold", "🕮"),
)
#let method = _titled.with(
  fill: rgb("#F3C1A1"),
  body-fill: rgb("#FFF0E6"),
  icon: text(font: "DejaVu Sans", size: 22pt, weight: "bold", fill: black, "⚙"),
)

#let theorem(title, body, anchor, reference) = _titled(
  title,
  body,
  fill: rgb("#87ceea"),
  icon: text(size: 22pt, weight: "bold", "⚝"),
  anchor: anchor,
  reference: reference,
)
#let proposition(title, body, anchor, reference) = _titled(
  title,
  body,
  fill: rgb("#87ceea"),
  icon: text(size: 24pt, weight: "bold", "○"),
  anchor: anchor,
  reference: reference,
)

#let _runin(
  title,
  body,
  trailing: none,
  anchor: none,
  target: none,
) = _statement({
  block(
    width: 100%,
    sticky: body != none,
    below: if body == none { 0pt } else { 8pt },
    {
      if anchor != none { anchor }
      let header = grid(
        columns: if trailing == none { (auto, 1fr) } else { (auto, 1fr, auto) },
        column-gutter: 20pt, align: horizon,
        text(weight: "bold", title),
        line(length: 98%, stroke: 0.6pt + black),
        ..if trailing == none { () } else { (trailing,) },
      )
      if target == none {
        header
      } else {
        link(target, box(width: 100%, header))
      }
    },
  )
  if body != none { block(width: 100%, body) }
})

#let convention = _runin.with([#caption("Convention")])
#let note = _runin.with([#caption("Note")])
#let example(title, body) = _runin(
  if title == none { [#caption("Example")] } else { title },
  body,
)
#let lemma(title, body, anchor, reference) = _runin(
  if title == none { [#caption("Lemma")] } else { title },
  body,
  trailing: reference,
  anchor: anchor,
)
#let corollary = _runin.with([#caption("Corollary")])
#let proof(body) = _runin([#caption("Proof")], with-qed(body))

#let collected(anchor, back, title, body) = {
  let reference = text(weight: "regular", back)
  let proof-title = if title != none and title != [] { badge(title) }
  _runin(
    [#translate("Proof") #reference],
    with-qed(body),
    trailing: proof-title,
    anchor: anchor,
  )
}

#let exercise(title, statement, anchor, answers) = _statement({
  set enum(numbering: n => text(weight: "bold", numbering("i)", n)))
  block(width: 100%, sticky: true, below: 0.8em, {
    anchor
    _title-box(title, rgb("#f6ace8"))
  })
  block(
    width: 100%,
    below: if answers.len() == 0 { 0pt } else { 0.8em },
    if answers.len() == 0 { with-qed(statement) } else { statement },
  )
  for answer in answers {
    block(
      width: 100%,
      radius: 5pt,
      fill: gray.lighten(90%),
      inset: 10pt,
      with-qed(answer),
    )
  }
})

#let exercise-ref(target, reference, body) = _runin(
  [#caption("Exercise")],
  body,
  trailing: text(size: 8pt, reference),
  target: target,
)
