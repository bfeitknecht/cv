#import "lib.typ": *

#let author = "Basil Feitknecht"
#let location = "Zürich, CH"
#let email = link("mailto:bfeitknecht@ethz.ch")
#let phone = "+41762116450"
#let portfolio = link("https://0xbf.ch")[`0xbf.ch`]
#let linkedin = link("https://linkedin.com/in/bfeitknecht", icon("assets/linkedin.svg"))
#let github = link("https://github.com/bfeitknecht", icon("assets/github.svg"))
// #let orcid = link("https://orcid.org/0009-0008-5299-0778", icon("assets/orcid.svg"))

#show: resume.with(
  author: author,
  contact: (
    location,
    phone,
    email,
    portfolio,
    github,
    linkedin,
    // orcid,
  ),
  // font: "Helvetica Neue",
  size: 10pt,
  lang: "en",
)

== Skills

#skill(
  category: "Languages",
  items: ("Native German", "Fluent English", "Good French"),
)

#skill(
  category: "Programming Languages",
  items: ("Java", "Rust", "Haskell", "Python", "C", "JavaScript"),
)

#skill(
  category: "Development and Operations",
  items: ("Docker", "Kubernetes", "Linux", "Git", "CI/CD", "Nix"),
)

== Education

#education(
  institution: "Kantonsschule Glarus",
  degree: "Matura (English Immersion)",
  location: "Glarus, CH",
  date: "August 2015 – June 2022",
)

// #education(
//   institution: "Cesar Chavez High School",
//   degree: "Exchange Year",
//   location: "Phoenix AZ, USA",
//   date: "August 2019 – April 2020",
// )

#education(
  institution: "ETH Zürich",
  degree: "BSc Computer Science",
  location: "Zürich, CH",
  date: "September 2023 – June 2027",
)

// #education(
//   institution: "ETH Zürich",
//   degree: "MSc Computer Science",
//   location: "Zürich, CH",
//   date: "September 2027 – June 2029",
// )

== Experiences

#work(
  company: "Verein Kulturzentrum Holästei, Glarus",
  role: "Event Technician",
  date: "October 2020 – August 2023",
  location: "Glarus, CH",
  description: [
    - Set up and operated light and sound equipment for live events.
    - Maintained and troubleshooted light and sound systems.
    - Collaborated with event organizers to meet specified requirements.
  ],
)

#work(
  company: "Heilpädagogisches Zentrum, Niederurnen",
  role: "Teaching Assistant",
  date: "September 2022 – December 2022",
  location: "Niederurnen, CH",
)

#work(
  company: "Wesser AG Schweiz, CH",
  role: "Dialoguer",
  location: "Various",
  date: "April 2023 – August 2023",
)

== Projects, Extracurriculars

#project(
  name: link("https://github.com/bfeitknecht/impli")[`impli`],
  date: "April 2025 – March 2026",
  description: [
    - Interpreter for the IMP programming language in Haskell.
    - Web-based frontend with WASM and Preact framework.
    - CI/CD pipelines for testing and deployment using GitHub Actions.
  ],
)

#project(
  name: link("https://github.com/bfeitknecht/infra")[Home Infra],
  date: "August 2026 – Present",
  description: [
    - Talos Linux nodes running Kubernetes cluster.
    - Deployment with Helm, and via Flux CD.
  ],
)

#project(
  name: link("https://sos.ethz.ch/vsos")[SOSETH/vsos],
  role: "Active Member",
  date: "March 2024 – Present",
  description: [
    - Manage Proxmox cluster with over 200 user VMs.
    - Set up new blade center.
    - Research and implement integration of user identity system with Switch Edu-ID.
  ],
)
