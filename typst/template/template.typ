#let template(doc) = [
  #set page(
    paper: "jis-b5",
    margin: (top: 0.8cm, bottom: 0.8cm, inside: 1.2cm, outside: 0.6cm),
    number-align: center,
  )

  // allow smallcaps inside math equations
  // https://github.com/typst/typst/issues/3977
  #show math.equation: it => {
    show smallcaps: set text(font: "linux libertine")
    it
  }
  
  #set text(10pt)
  #doc
]