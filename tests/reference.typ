// From the package root: typst compile --root . tests/reference.typ
#import "../lib.typ" as package
#import "../core.typ": records, sort-key
#let themes = (
  classic: package.classic,
  modern: package.modern,
  notebook: package.notebook,
)
#let (
  notes,
  contents,
  glossary,
  definition,
  method,
  example,
  theorem,
  proposition,
  lemma,
  note,
  convention,
  corollary,
  proof,
  demonstrations,
  exercise,
  exercise-ref,
  ilt,
  qed,
) = package.bind(themes.at(sys.inputs.at("theme", default: "classic")))

#show: notes.with(title: "Sets and functions", number: 2)

= Sets
#convention[All sets are finite.]
#definition[Zero][The size of the empty set.]
#definition[*Algebra*][A set equipped with operations.]
#method[Counting][List each element once.]
#example[The set $\{1,2\}$ has two elements.]
#example[Singleton][$\{1\}$ has one element.]
#note[Order does not matter.]
#theorem[Identity][Every set is a subset of itself.][Use the definition.][Check each element.]
#corollary[The empty set is a subset of itself.]
#lemma[Every element belongs to its singleton.][By construction.]
#proof[This proof ends with a formula. $ 1 = 1 $]
= Functions
#definition(key: "Map")[$f$][A function.]
#proposition[Composition][Identity preserves a function.][Evaluate at each point.]
#theorem[Identity][The identity is unique.]
#lemma(
  title: [Image],
)[The image of the empty set is empty.][There are no inputs.]
#exercise(
  target: <ex1>,
)[Identity][Find the identity.][#ilt[First answer] Use $x mapsto x$.][Use the diagonal.]
#exercise-ref(<ex1>, parts: ("i", "ii"), body: [Compare the two answers.])
#exercise[Counting][Count the elements of a singleton.]
#demonstrations(extra: ([A direct argument.],))
#glossary()
#glossary(order: "alphabetical")
#context {
  let results = records("math-statement")
  assert.eq(results.map(s => s.value.number), (1, 1, 1, 2, 2))
  let proofs = records("math-proof")
  assert.eq(
    results.map(s => proofs.filter(p => p.value.owner == s.location()).len()),
    (2, 1, 1, 1, 1),
  )
  assert.eq(query(<ex1>).len(), 1)
  assert.eq(query(<personal-notes-term>).map(sort-key), (
    "zero",
    "algebra",
    "map",
  ))
}
