#import "@preview/mmdr:0.2.1": mermaid-svg

#let in-book = state("in-book", false)

#let divider = block(above: 1.6em, below: 1.2em, line(length: 100%, stroke: 0.5pt + luma(170)))

#let base(body) = {
  set text(size: 11pt)
  set page(paper: "us-letter", margin: 1in, numbering: "1")
  show raw.where(block: true): it => block(
    fill: luma(245), inset: 8pt, radius: 4pt, width: 100%, it,
  )
  show raw.where(lang: "mermaid"): it => align(center, layout(size => {
    let svg = bytes(mermaid-svg(it.text.replace("'", "’")))
    let w = measure(image(svg, format: "svg")).width * 70%
    image(svg, format: "svg", width: calc.min(w, size.width))
  }))
  body
}

#let problem-set(title: none, body) = context if in-book.get() {
  heading(level: 3, title)
  set heading(offset: 3)
  show heading.where(level: 4): it => { divider; it }
  body
} else {
  set document(title: title)
  show: base
  show heading.where(level: 1, outlined: true): it => { divider; it }
  align(center, text(size: 18pt, weight: "bold", title))
  outline(title: "Problems", depth: 1)
  body
}

#let book(title: none, body) = {
  set document(title: title)
  show: base
  in-book.update(true)
  align(center, text(size: 22pt, weight: "bold", title))
  outline(title: "Contents", depth: 3)
  body
}
