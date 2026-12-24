// Red Blas: #f20d0d
// Orange Blas: #ff9b0e
// Blue Blas: #0d79f2
// Purple Blas: #9f00ff
// Ogre: #0d79f2
// Idol: #e40df2
// Hound: #ff0808
// Centipede: #9f00ff
// Toad: #f2af0d
// Lord: #91ffef
// Information provided by TBD.

#let template(doc) = [
  #let column-count = 1
  #set page(
    width: 2.75in,
    height: 4.25in,
    margin: (x: 5mm, y: 5mm),
    // margin: (x: 1mm, y: 3mm),
    // fill: black,

    columns: column-count,
    // numbering: "1",
    // footer: grid(
    //   align: center,
    //   columns: (1fr,) * column-count,
    //   ..([
    //     #counter("column").step()
    //     #context counter("column").display()
    //   ],) * column-count,
    // )
  )

  #set text(
  font: "New Computer Modern",
  size: 7pt,
    // fill: white
  )
  #set par(
    leading: 0.55em, 
    spacing: 0.55em, 
    first-line-indent: 1.8em, 
    justify: true
  )
  #show heading: set block(above: 1.4em, below: 0.3em)

  #let keywords = ("test",
    ).map(x => "(\bY\b)".replace("Y", x)).join("|")

  // All keywords are bolded regardless of other effect
  #show regex(keywords): it => text(weight: "bold")[#it]

  #show title: it => block(width: 100%, align(center)[
    #text(size: 16pt)[#it]
  ], below: 1%)

  #doc
]

#let z-stack(..items) = {
  grid(
    columns: items.pos().len() * (1fr,),
    column-gutter: -100%,
    rows: 1,
    ..items
  )
}
#let overlay(img, color) = layout(bounds => {
  let size = measure(img, ..bounds)
  img
  place(top + left, block(..size, fill: color))
})