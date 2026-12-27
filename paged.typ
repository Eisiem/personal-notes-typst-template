#import "core.typ": caption
#let qed = [#h(1fr)#box(sym.square.stroked)]

#let _qed-inline(body) = layout(size => {
  let closed = body + qed
  if (
    measure(closed, width: size.width).height
      > measure(body, width: size.width).height
  ) {
    body + linebreak() + qed
  } else {
    closed
  }
})

#let with-qed(body) = {
  if body.func() == [].func() {
    let children = body.children
    while (
      children.len() > 0
        and children.last().func() in ([ ].func(), parbreak, linebreak)
    ) {
      let _ = children.pop()
    }
    if children.len() == 0 { return qed }
    let last = children.pop()
    if (
      last.func() in (list.item, enum.item, terms.item, block, align)
        or (
          last.func() == math.equation and last.block
        )
    ) {
      return children.join() + with-qed(last)
    }
    return _qed-inline(children.join() + last)
  }
  if body.func() in (list.item, enum.item, terms.item, block, align) {
    let fields = body.fields()
    let inner = fields.remove("body")
    return (body.func())(..fields, with-qed(inner))
  }
  if body.func() == math.equation and body.block {
    let fields = body.fields()
    fields.numbering = (..numbers) => hide(sym.square.stroked)
    fields.number-align = right + bottom
    let inner = fields.remove("body")
    return block(width: 100%, {
      math.equation(..fields, inner)
      place(right + bottom, sym.square.stroked)
    })
  }
  _qed-inline(body)
}

#let ilt(body) = block(
  width: 100%,
  inset: (x: 1em, y: 0.45em),
  align(center, [
    #text(size: 1.15em, weight: "bold")[‹]#h(0.7em)
    #text(size: 1.1em, weight: "bold", body)#h(0.7em)
    #text(size: 1.15em, weight: "bold")[›]
  ]),
)

#let demonstrations(body) = {
  pagebreak(weak: true)
  heading(level: 1, [#caption("Proofs")])
  body
  pagebreak(weak: true)
}

#let glossary(entries) = {
  heading(level: 1)[#caption("Glossary")]
  for entry in entries {
    let section = entry.section
    if section != none {
      heading(level: 2, section.body)
    }
    block(sticky: true, link(entry.destination, strong(entry.title)))
    block(entry.body)
  }
}
