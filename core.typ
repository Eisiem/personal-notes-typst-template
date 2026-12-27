// Only generated labels are translated. Document content stays untouched.
#let spanish = (
  "Contents": "Índice",
  "Section": "Sección",
  "Chapter": "Tema",
  "Definition": "Definición",
  "definition": "definición",
  "definitions": "definiciones",
  "Example": "Ejemplo",
  "Convention": "Convención",
  "Note": "Nota",
  "Corollary": "Corolario",
  "Method": "Método",
  "Theorem": "Teorema",
  "Proposition": "Proposición",
  "Lemma": "Lema",
  "Proof": "Demostración",
  "Proofs": "Demostraciones",
  "Additional proofs": "Otras demostraciones",
  "Exercise": "Ejercicio",
  "Solution": "Solución",
  "Glossary": "Glosario",
  "Page": "Pág.",
  "Source page": "Pág. de origen",
  "Thm.": "teor.",
  "Prop.": "prop.",
  "Lem.": "lema.",
)

#let translate(label, short: false) = {
  if text.lang == "es" {
    if short and label == "Proof" { "Dem." } else { spanish.at(label) }
  } else {
    label
  }
}

#let caption(label, short: false) = context translate(label, short: short)

#let result-label(info) = {
  let prefix = translate(info.kind)
  if text.lang == "es" { [#prefix#info.number] } else { [#prefix~#info.number] }
}

// Locations distinguish statements even when their titles coincide.
#let records(role, before: none) = {
  let selected = if before == none {
    metadata
  } else {
    selector(metadata).before(before)
  }
  query(selected).filter(it => (
    type(it.value) == dictionary and it.value.at("role", default: none) == role
  ))
}

#let chapter-at(loc) = query(
  selector(heading.where(level: 1)).before(loc),
).at(-1, default: none)

#let statement(kind, title, proofs, render, badge) = {
  let sequence = counter("statement-" + kind)
  sequence.step()
  let anchor = context metadata((
    role: "math-statement",
    kind: kind,
    number: sequence.get().first(),
    title: title,
    proofs: proofs,
  ))
  let reference = context {
    let source = records("math-statement", before: here()).last()
    let targets = records("math-proof").filter(it => (
      it.value.owner == source.location()
    ))
    let label = result-label(source.value)
    badge(if targets.len() > 0 {
      link(targets.first().location(), label)
    } else {
      label
    })
  }
  render(anchor, reference)
}

#let collect(theme, extra) = context {
  let chapter = none
  for source in records("math-statement", before: here()) {
    let section = chapter-at(source.location())
    let next = if section != none { section.location() }
    if next != chapter {
      if section != none { heading(level: 2, section.body) }
      chapter = next
    }
    let info = source.value
    let proofs = if info.proofs.len() == 0 { ([TODO],) } else { info.proofs }
    for body in proofs {
      let anchor = metadata((role: "math-proof", owner: source.location()))
      let back = link(source.location(), [(#result-label(info))])
      theme.collected(anchor, back, info.title, body)
    }
  }
  if extra.len() > 0 {
    heading(level: 2, [#translate("Additional proofs")])
    for body in extra { theme.proof(body) }
  }
}

#let term(title, body, key) = [#metadata((
    title: title,
    body: body,
    key: key,
  ))<personal-notes-term>#title]

#let plain(value) = {
  if type(value) == str {
    value
  } else if value.has("text") {
    value.text
  } else if value.has("children") {
    value.children.map(plain).join("")
  } else if value.has("body") {
    plain(value.body)
  } else if value.func() == [ ].func() {
    " "
  } else {
    ""
  }
}

#let sort-key(entry) = {
  let key = entry.value.key
  let name = lower(if key == none { plain(entry.value.title) } else { key })
  for (letter, replacement) in (
    ("á", "a"),
    ("é", "e"),
    ("í", "i"),
    ("ó", "o"),
    ("ú", "u"),
    ("ü", "u"),
    ("ñ", "n~"),
  ) {
    name = name.replace(letter, replacement)
  }
  name.trim()
}

#let render-glossary(render, order: "thematic") = context {
  assert(
    order in ("thematic", "alphabetical"),
    message: "Unknown glossary order",
  )
  let entries = query(<personal-notes-term>)
  if entries.len() == 0 { return }
  // A section belongs to the first entry in its group only.
  let previous = none
  if order == "alphabetical" { entries = entries.sorted(key: sort-key) }
  let rows = ()
  for entry in entries {
    let section = if order == "thematic" { chapter-at(entry.location()) }
    rows.push((
      section: if section != previous { section },
      destination: entry.location(),
      title: entry.value.title,
      body: entry.value.body,
    ))
    previous = section
  }
  render(rows)
}

// Bind once per document. No global mutable theme or layout-dependent dispatch.
#let bind(theme, inline-proofs: false, show-numbers: true) = {
  let result(kind, render, title, body, proofs) = {
    statement(
      kind,
      title,
      proofs,
      (anchor, reference) => {
        render(title, body, anchor, if show-numbers { reference })
      },
      theme.badge,
    )
    if inline-proofs {
      for item in proofs { theme.proof(item) }
    }
  }
  let glossary = render-glossary.with(theme.glossary)
  let notes(
    title: none,
    lang: "en",
    author: none,
    subtitle: none,
    number: none,
    contents: true,
    terms: none,
    body,
  ) = {
    set text(lang: lang)
    theme.document-layout(
      title,
      author,
      subtitle,
      number,
      if contents { theme.contents() },
      body,
      if terms != none { glossary(order: terms) } else { [] },
    )
  }
  let definition(title, body, key: none) = theme.definition(
    term(title, body, key),
    body,
  )
  let theorem(title, body, ..proofs) = result(
    "Thm.",
    theme.theorem,
    title,
    body,
    proofs.pos(),
  )
  let proposition(title, body, ..proofs) = result(
    "Prop.",
    theme.proposition,
    title,
    body,
    proofs.pos(),
  )
  let lemma(body, title: none, ..proofs) = result(
    "Lem.",
    theme.lemma,
    title,
    body,
    proofs.pos(),
  )
  let example(first, ..rest) = {
    let body = rest.pos().at(0, default: none)
    assert(rest.pos().len() <= 1)
    if body == none {
      theme.example(none, first)
    } else {
      theme.example(first, body)
    }
  }
  let exercise(title, statement, target: none, ..answers) = {
    let anchor = if target != none { [#metadata(title)#target] }
    theme.exercise(title, statement, anchor, answers.pos())
  }
  let exercise-ref(target, body: none, parts: ()) = {
    let reference = str(target)
    if parts.len() > 0 { reference += " (" + parts.map(str).join(", ") + ")" }
    theme.exercise-ref(target, reference, body)
  }
  let demonstrations(extra: ()) = theme.demonstrations(collect(
    theme,
    extra,
  ))
  (
    notes: notes,
    contents: theme.contents,
    glossary: glossary,
    definition: definition,
    method: theme.method,
    example: example,
    theorem: theorem,
    proposition: proposition,
    lemma: lemma,
    note: theme.note,
    convention: theme.convention,
    corollary: theme.corollary,
    proof: theme.proof,
    demonstrations: demonstrations,
    exercise: exercise,
    exercise-ref: exercise-ref,
    ilt: theme.ilt,
    qed: theme.qed,
  )
}
