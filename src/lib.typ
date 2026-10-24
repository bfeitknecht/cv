#let resume(
  author: "Your Name",
  contact: (),
  // font: "New Computer Modern
  font: "Libertinus Serif",
  size: 11pt,
  lang: "en",
  body,
) = {
  set document(author: author, title: author)
  set text(
    font: font,
    size: size,
    lang: lang,
    ligatures: false,
  )
  set page(
    paper: "a4",
    margin: 1in,
  )
  set par(justify: true)

  show link: underline
  show heading.where(level: 1): set text(weight: "bold", size: 2 * size)
  show heading.where(level: 2): it => {
    set text(weight: "medium", size: 11pt)
    line(length: 100%, stroke: 1pt)
    smallcaps(it.body)
  }

  heading(author)

  contact.filter(it => it != none).join(" · ")

  body
}

#let icon(path) = {
  box(image(path, height: 1em), baseline: 25%)
}

// left: degree /over institution
// right: date /over location
#let education(
  institution: "School",
  degree: none,
  location: none,
  date: "Past – Present",
) = block(
  below: 1.5em,
  grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    row-gutter: 0.5em,
    align: (left, right),
    text(weight: "bold", institution), date,
    degree, location,
  ),
)

// left: role /over company
// right: date /over location
#let work(
  company: "Company",
  role: none,
  location: none,
  date: "Past – Present",
  description: none,
) = block(below: 1.5em, {
  grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    row-gutter: 0.5em,
    align: (left, right),
    text(weight: "bold", company), date,
    role, location,
  )
  if description != none {
    block(above: 0.5em, description)
  }
})

// left: project + link /over role
// right: date
#let project(
  name: "Project",
  link: none,
  role: none,
  date: "Past – Present",
  description: none,
) = block(below: 1.5em, {
  let head = text(weight: "bold", name)
  // if link != none {
  //   head += h(0.5em) + link
  // }
  grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    row-gutter: 0.5em,
    align: (left, right),
    head, date,
    role, none,
  )
  if description != none {
    block(above: 0.5em, description)
  }
})

// left: category
// right: items
#let skill(
  category: "Category",
  items: (),
) = block(
  below: 0.8em,
  grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    text(weight: "bold", category), items.join(", "),
  ),
)
