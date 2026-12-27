#import "../core.typ": caption, translate
#import "../paged.typ": demonstrations, ilt, qed, with-qed
#let ink = rgb("#172643")
#let blue = rgb("#3549cc")
#let coral = rgb("#ff7659")
#let green = rgb("#086355")
#let mint = rgb("#dcf7ed")
#let mono = "DejaVu Sans Mono"
#let page-number(n) = if n < 10 { "0" + str(n) } else { str(n) }

#let layers = image(
  bytes(
    ```
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 146 96">
      <defs>
        <path id="layer" d="M37 24 Q32 21 37 18 L72 2 Q76 0 80 2 L115 18 Q120 21 115 24 L80 40 Q76 42 72 40 Z"/>
      </defs>
      <g stroke="#172643" stroke-width="1.8" stroke-linejoin="round" stroke-linecap="round">
        <use href="#layer" y="46" fill="#172643"/>
        <use href="#layer" y="42" fill="#ff896c"/>
        <use href="#layer" y="28" fill="#172643"/>
        <use href="#layer" y="24" fill="#79e3bc"/>
        <use href="#layer" y="10" fill="#172643"/>
        <use href="#layer" y="6" fill="#4659ed"/>
        <path d="M65 23 L56 27 L65 31 M82 19 L70 35 M87 23 L96 27 L87 31"
              stroke="white" fill="none" stroke-width="3"/>
        <path d="M22 11 Q23 22 33 23 Q23 24 22 35 Q21 24 11 23 Q21 22 22 11 Z" fill="#ffd367"/>
        <path d="M126 53 v12 M120 59 h12" stroke="#3549cc" stroke-width="2.6"/>
        <circle cx="125" cy="12" r="3" fill="#ff896c"/>
        <circle cx="24" cy="65" r="2.6" fill="#79e3bc"/>
      </g>
    </svg>
    ```.text,
  ),
  width: 110pt,
  alt: "Three layers of code",
)

#let book = image(
  bytes(
    ```
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 26">
      <g stroke="#086355" stroke-width="1.6" stroke-linejoin="round">
        <path fill="#66d6ae" d="M1 5 H31 V24 Q23 22 16 25 Q9 22 1 24 Z"/>
        <path fill="white" d="M3 2 Q10 1 16 5 Q22 1 29 2 V20 Q22 19 16 23 Q10 19 3 20 Z M16 5 V23"/>
        <path fill="#ffbc60" d="M20 3 L25 2 V13 L22.5 11 L20 14 Z"/>
      </g>
    </svg>
    ```.text,
  ),
  width: 20pt,
  alt: "",
)

#let flask = image(
  bytes(
    ```
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 28">
      <g stroke="#873d21" stroke-width="1.6" stroke-linejoin="round" stroke-linecap="round">
        <path fill="white" d="M10 4 H18 V10 L27 23 Q28 26 24 26 H4 Q0 26 2 23 L10 10 Z"/>
        <path fill="#ff896c" d="M7 15 Q11 13 14 15 T21 15 L27 23 Q28 26 24 26 H4 Q0 26 2 23 Z"/>
        <rect x="8" y="1" width="12" height="4" rx="2" fill="#ffd367"/>
        <path d="M26 3 V9 M23 6 H29"/>
      </g>
      <circle cx="10" cy="21" r="2" fill="white"/>
      <circle cx="16" cy="19" r="1.2" fill="white"/>
    </svg>
    ```.text,
  ),
  width: 20pt,
  alt: "",
)

#let bulb = image(
  bytes(
    ```
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32">
      <g stroke="#46368c" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" fill="none">
        <path d="M16 1 V3 M5 5 L7 7 M1 15 H4 M27 5 L25 7 M31 15 H28"/>
        <path fill="#ffd367" d="M12 24 C12 20 7 20 7 14 A9 9 0 1 1 25 14 C25 20 20 20 20 24 Z"/>
        <path d="M16 24 V17 L13 14 M16 17 L19 14"/>
        <path d="M11 12 Q12 9 15 9" stroke="white" stroke-width="2.2"/>
        <path fill="#b9a7ff" d="M12 24 H20 V27 Q20 30 16 31 Q12 30 12 27 Z"/>
        <path d="M12 27 H20"/>
      </g>
    </svg>
    ```.text,
  ),
  width: 21pt,
  alt: "",
)

#let tag-text(body) = text(
  font: mono,
  size: 8pt,
  weight: "bold",
  tracking: 1pt,
  upper(body),
)

#let block-header(icon, title, kind, color, background) = block(
  width: 100%,
  sticky: true,
  below: 8pt,
  {
    set text(fill: color)
    grid(
      columns: (auto, 1fr, auto),
      column-gutter: 9pt,
      align: horizon,
      icon,
      text(size: 15pt, weight: "bold", title),
      box(
        fill: background,
        inset: (x: 8pt, y: 4pt),
        radius: 10pt,
        tag-text(kind),
      ),
    )
  },
)

#let card(kind, title, body) = block(
  width: 100%,
  fill: rgb("#fff2df"),
  radius: (rest: 15pt, bottom-right: 3pt),
  inset: (x: 17pt, y: 13pt),
  above: 13pt,
  below: 17pt,
  breakable: true,
  {
    block-header(flask, title, kind, rgb("#873d21"), rgb("#ffd5af"))
    body
  },
)

#let definition(title, body) = block(
  width: 100%,
  fill: mint,
  radius: (rest: 15pt, bottom-left: 3pt),
  inset: (x: 17pt, y: 13pt),
  above: 13pt,
  below: 17pt,
  breakable: true,
  {
    block-header(book, title, [#caption("Definition")], green, rgb("#b2eed8"))
    body
    place(left + bottom, dx: -8pt, dy: 21pt, curve(
      fill: mint,
      stroke: none,
      curve.move((0pt, 0pt)),
      curve.quad((1pt, 7pt), (-4pt, 12pt)),
      curve.quad((9pt, 10pt), (16pt, 0pt)),
      curve.close(),
    ))
  },
)

#let note(body) = block(
  width: 100%,
  fill: rgb("#f1edff"),
  radius: 15pt,
  inset: (x: 17pt, y: 13pt),
  above: 13pt,
  below: 17pt,
  grid(
    columns: (auto, 1fr),
    align: horizon,
    inset: (x, y) => if x == 0 { (right: 13pt) } else { (left: 13pt) },
    stack(dir: ttb, spacing: 5pt, align(center, bulb), text(
      fill: rgb("#46368c"),
      tag-text([#caption("Note")]),
    )),
    grid.vline(stroke: 1pt + rgb("#cdc1f6")),
    body,
  ),
)

#let table-style(body) = {
  set table(
    stroke: none,
    inset: (x: 13pt, y: 6pt),
    align: left + horizon,
    fill: (_, y) => if y == 0 {
      ink
    } else if calc.even(y) {
      rgb("#f2f5fc")
    } else {
      white
    },
  )
  show table: it => {
    set text(size: 10.5pt, number-type: "lining", number-width: "tabular")
    show table.cell.where(y: 0): set text(fill: white, weight: "bold")
    block(
      width: 100%,
      radius: 8pt,
      clip: true,
      breakable: true,
      above: 10pt,
      below: 10pt,
      it,
    )
  }
  body
}

#let bar(end, start: 0%, color: blue) = box(
  width: 105pt,
  height: 5pt,
  radius: 3pt,
  fill: rgb("#dce2f3"),
  clip: true,
  place(left + top, dx: start, rect(
    width: end - start,
    height: 5pt,
    fill: color,
    radius: 2pt,
  )),
)

#let percentage(p) = grid(
  columns: (auto, 1fr),
  align: (left + horizon, right + horizon),
  bar(p / 100 * 100%), [#p %],
)

#let interval-table(sample: none, ..data) = {
  let cells = data.pos()
  table(
    columns: (1fr, 1fr, 0.7fr),
    align: (left + horizon, center + horizon, left + horizon),
    table.header(..cells.slice(0, 3)),
    ..cells
      .slice(3)
      .chunks(4)
      .map(((interval, start, end, name)) => {
        let selected = sample != none and start <= sample and sample < end
        (
          interval,
          bar(end, start: start, color: if selected { green } else { blue }),
          if selected { text(fill: green, strong(name)) } else { name },
        )
      })
      .flatten(),
  )
}

#let topic-row(h, show-page: false) = context {
  let loc = h.location()
  let number = counter(heading).at(loc).first()
  block(
    width: 100%,
    breakable: false,
    sticky: true,
    above: if show-page { 16pt } else { 0pt },
    below: if show-page { 0pt } else { 10pt },
    fill: rgb("#edf0ff"),
    radius: 10pt,
    inset: (x: 13pt, y: 10pt),
    link(loc, grid(
      columns: (auto, 1fr, auto),
      align: horizon,
      column-gutter: 12pt,
      box(fill: blue, radius: 6pt, inset: (x: 8pt, y: 6pt), text(
        font: mono,
        size: 12pt,
        fill: white,
        numbering("01", number),
      )),
      text(size: 15pt, weight: "bold", h.body),
      if show-page {
        text(font: mono, size: 10pt, fill: blue, page-number(loc.page()))
      },
    )),
  )
}

#let glossary(entries) = {
  heading(level: 1)[#translate("Glossary")]
  let count = if entries.len() == 1 {
    [1 #translate("definition")]
  } else {
    [#entries.len() #translate("definitions")]
  }
  set text(size: 11.5pt)
  set par(leading: 0.64em, spacing: 6pt)
  show math.equation.where(block: true): set block(above: 6pt, below: 6pt)
  table(
    columns: (1fr,),
    stroke: none,
    inset: 0pt,
    table.header(
      grid(
        columns: (auto, 1fr, auto),
        align: horizon,
        column-gutter: 12pt,
        text(fill: blue, tag-text[#translate("Glossary") · #count]),
        line(length: 100%, stroke: 0.6pt + rgb("#ccd3ea")),
        text(fill: blue, tag-text[#translate("Source page")]),
      ),
    ),
    ..entries.map(it => {
      let destination = it.destination
      let topic = it.section
      table.cell(
        breakable: false,
        inset: (y: 10pt),
        stroke: (bottom: 0.5pt + rgb("#dce2f3")),
        {
          if topic != none { topic-row(topic) }
          block(width: 100%, inset: (x: 13pt))[
            #link(destination, grid(
              columns: (auto, 1fr, auto),
              align: horizon,
              column-gutter: 9pt,
              book,
              text(size: 14pt, weight: "bold", fill: green, it.title),
              box(
                radius: 5pt,
                fill: rgb("#edf0ff"),
                inset: (x: 7pt, y: 4pt),
                text(
                  font: mono,
                  fill: blue,
                  size: 9pt,
                )[p. #page-number(destination.page()) ↗],
              ),
            ))
            #v(4pt)
            #it.body
          ]
        },
      )
    }),
  )
}

#let document-layout(title, author, subtitle, number, index, body, appendix) = {
  set document(title: title, author: if author == none { () } else { author })
  set text(font: "Bricolage Grotesque", size: 11.5pt, fill: ink)
  set par(leading: 0.72em)
  set page(
    paper: "a4",
    margin: (x: 23mm, top: 17mm, bottom: 23mm),
    footer: {
      set text(fill: blue)
      line(length: 100%, stroke: 0.6pt + rgb("#ccd3ea"))
      v(4pt)
      tag-text(title)
      h(1fr)
      context tag-text(page-number(here().page()))
    },
  )

  set heading(numbering: "01.1", supplement: [#caption("Section")])
  show heading.where(level: 1): it => (
    pagebreak(weak: true)
      + block(
        width: 100%,
        above: 28pt,
        below: 12pt,
        sticky: true,
        grid(
          columns: (auto, auto, 1fr),
          align: horizon,
          column-gutter: 9pt,
          text(font: mono, size: 14pt, fill: blue, context counter(
            heading,
          ).display("01")),
          text(fill: coral, size: 19pt, [/]),
          text(size: 20pt, it.body),
        ),
      )
  )
  show heading.where(level: 2): set text(size: 14pt, fill: blue)
  show heading.where(level: 2): set block(above: 22pt)
  show heading.where(level: 3): set block(above: 17pt)

  show raw: set text(font: mono, size: 9.5pt)
  show raw.where(block: false): it => box(
    fill: rgb("#edf0ff"),
    radius: 3pt,
    inset: (x: 3pt),
    outset: (y: 2pt),
    text(fill: blue, it),
  )
  show raw.where(block: true): it => block(
    width: 100%,
    fill: rgb("#f0f2ff"),
    radius: 9pt,
    inset: (x: 15pt, y: 12pt),
    layout(size => {
      set par(leading: 0.7em)
      if it.lang != none {
        let language = text(fill: blue, tag-text(it.lang))
        if measure(it).width + 12pt + measure(language).width <= size.width {
          place(right + top, language)
        }
      }
      it
    }),
  )

  let header = {
    if subtitle != none {
      block(below: 12pt, text(fill: blue, tag-text(subtitle)))
    }
    block(above: 0pt, text(
      size: 36pt,
      weight: "bold",
      tracking: -0.8pt,
    )[#title#text(fill: coral)[.]])
  }
  grid(
    columns: (1fr, auto),
    align: horizon,
    column-gutter: 8pt,
    header, layers,
  )
  v(8pt)
  line(length: 100%, stroke: 1pt + ink)
  table-style({
    index
    body
  })
  appendix
}
#let contents() = {
  v(32pt)
  grid(
    columns: (auto, 1fr, auto),
    align: horizon,
    column-gutter: 12pt,
    text(size: 24pt, weight: "bold")[#caption("Contents")#text(fill: coral)[.]],
    line(length: 100%, stroke: 0.6pt + rgb("#ccd3ea")),
    text(fill: blue, tag-text([#caption("Page")])),
  )

  show outline.entry: it => context {
    if it.level == 1 {
      topic-row(it.element, show-page: true)
    } else {
      let destination = it.element.location()
      let number = counter(heading).at(destination)
      block(
        width: 100%,
        breakable: false,
        above: 4pt,
        below: 0pt,
        inset: (x: 13pt, y: 5pt),
        link(destination, grid(
          columns: (auto, 1fr, auto),
          align: horizon,
          column-gutter: 12pt,
          {
            h((it.level - 2) * 20pt)
            text(font: mono, size: 9pt, fill: blue, numbering("01.1", ..number))
          },
          {
            it.element.body
            h(8pt)
            box(width: 1fr, repeat(text(fill: rgb("#a4aecb"))[.]))
          },
          text(font: mono, size: 10pt, fill: blue, page-number(
            destination.page(),
          )),
        )),
      )
    }
  }
  outline(title: none, depth: 3)
}

#let badge(body) = text(font: mono, size: 9pt, fill: blue, body)
#let example(title, body) = card(
  [#caption("Example")],
  if title == none { [] } else { title },
  body,
)
#let convention = card.with([#caption("Convention")], [])
#let corollary = card.with([#caption("Corollary")], [])
#let method = card.with([#caption("Method")])
#let result(kind, title, body, anchor, reference) = card(
  kind,
  [#anchor#title #reference],
  body,
)
#let theorem = result.with([#caption("Theorem")])
#let proposition = result.with([#caption("Proposition")])
#let lemma = result.with([#caption("Lemma")])
#let proof(body) = card([#caption("Proof")], [], with-qed(body))
#let collected(anchor, back, title, body) = card(
  [#caption("Proof")],
  [#anchor#back #title],
  with-qed(body),
)
#let exercise-ref(target, reference, body) = card(
  [#caption("Exercise")],
  link(target, reference),
  body,
)
#let exercise(title, statement, anchor, answers) = {
  card([#caption("Exercise")], [#anchor#title], statement)
  for answer in answers { card([#caption("Solution")], [], answer) }
}
