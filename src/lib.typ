// The CV template. The public names: `resume`, `icon`, `education`, `work`,
// `project`, `skill`. See docs/api.md.

// The page style. Use it as a show rule: `#show: resume.with(...)`.
#let resume(
  author: "Your Name",
  contact: (),
  font: "STIX Two Text",
  mono: "CommitMono Nerd Font Mono",
  size: 11pt,
  lang: "en",
  body,
) = {
  set document(author: author, title: author)
  set text(font: font, size: size, lang: lang, ligatures: false)
  show raw: set text(font: mono)
  set page(paper: "a4", margin: 1in)
  set par(justify: true)

  show link: underline

  set line(stroke: (cap: "round"))
  show heading.where(level: 1): set text(weight: "bold", size: 2 * size)
  show heading.where(level: 2): it => {
    set text(weight: "medium", size: size)
    line(length: 100%, stroke: 1pt)
    smallcaps(it.body)
  }

  heading(author)

  // `contact` is an array of lines, each line an array of items joined by " · ".
  // `none` items are skipped, and lines left empty are dropped.
  contact
    .map(line => line.filter(it => it != none).join(" · "))
    .filter(line => line != none)
    .join(linebreak())

  body
}

// An inline image, one line high. A string path is relative to this file.
#let icon(path) = box(image(path, height: 1em), baseline: 25%)

// The layout of every entry.
// left: title (bold) /over subtitle
// right: date /over place
// below: description
#let _entry(title, subtitle, date, place, description) = block(below: 1.5em, {
  grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    row-gutter: 0.5em,
    align: (left, right),
    text(weight: "bold", title), date,
    subtitle, place,
  )
  if description != none {
    block(above: 0.5em, description)
  }
})

#let education(
  institution: "School",
  degree: none,
  location: none,
  date: "Past – Present",
  description: none,
) = _entry(institution, degree, date, location, description)

#let work(
  company: "Company",
  role: none,
  location: none,
  date: "Past – Present",
  description: none,
) = _entry(company, role, date, location, description)

#let project(
  name: "Project",
  role: none,
  date: "Past – Present",
  description: none,
) = _entry(name, role, date, none, description)

// category (bold) /over description
#let skill(
  category: "Category",
  description: none,
) = block(below: 1.5em, {
  text(weight: "bold", category)
  if description != none {
    block(above: 0.5em, description)
  }
})
