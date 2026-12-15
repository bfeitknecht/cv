#import "lib.typ": *

#let author = "Basil Feitknecht"
#let location = "Zürich, CH"
#let phone = `+41762116450`
#let email = link("mailto:bfeitknecht@ethz.ch", `bfeitknecht@ethz.ch`)
#let website = link(
  "https://0xbf.ch",
)[#icon("assets/portfolio.svg")#h(0.25em)`0xbf.ch`]
#let linkedin = link(
  "https://linkedin.com/in/bfeitknecht",
)[#icon("assets/linkedin.svg")#h(0.25em)`linkedin.com/in/bfeitknecht`]
#let github = link(
  "https://github.com/bfeitknecht",
)[#icon("assets/github.svg")#h(0.25em)`github.com/bfeitknecht`]
#let tangled = link(
  "https://tangled.org/0xbf.ch",
)[#icon("assets/tangled.svg")#h(0.25em)`tangled.org/0xbf.ch`]
#let bluesky = link(
  "https://bsky.app/profile/0xbf.ch",
)[#icon("assets/bluesky.svg")#h(0.25em)`bsky.app/profile/0xbf.ch`]
#let orcid = link(
  "https://orcid.org/0009-0008-5299-0778",
)[#icon("assets/orcid.svg")#h(0.25em)`orcid.org/0009-0008-5299-0778`]

#show: resume.with(
  author: author,
  contact: (
    (location, phone, email),
    (
      website,
      linkedin,
      github,
      // tangled,
      // bluesky,
      // orcid,
    ),
  ),
  font: "STIX Two Text",
  mono: "CommitMono Nerd Font Mono",
  size: 11pt,
  lang: "en",
)

== Education

#education(
  institution: "Kantonsschule Glarus",
  degree: "Matura (English Immersion)",
  location: "Glarus, CH",
  date: "August 2015 – June 2022",
  description: [
    - Auditorium technical team member
    - Exchange year in Phoenix AZ, USA
    - Student council member, president
  ],
)

#education(
  institution: "ETH Zürich",
  degree: "BSc Computer Science",
  location: "Zürich, CH",
  date: "September 2023 – Present",
)

// #education(
//   institution: "ETH Zürich",
//   degree: "MSc Computer Science",
//   location: "Zürich, CH",
//   date: "September 2027 – Present",
// )

== Experiences

#work(
  company: "Freelance",
  role: "Event Technician",
  date: "October 2020 – August 2023",
  location: "Various",
)

// TODO: match actual contract
#work(
  company: "Heilpädagogisches Zentrum",
  role: "Teaching Assistant",
  date: "September 2022 – December 2022",
  location: "Niederurnen, CH",
)

#work(
  company: "Wesser AG Schweiz",
  role: "Dialoguer",
  location: "Various",
  date: "April 2023 – August 2023",
)


== Extracurriculars

#project(
  name: link("https://sos.ethz.ch/vsos")[SOSETH / VSOS],
  role: "Active Member",
  date: "March 2024 – Present",
  description: [
    - Set up new blade center
    - Manage Proxmox cluster with over 200 user VMs
    - Integrate user identity system with Switch edu-ID
  ],
)

== Skills

#skill(
  category: "Languages",
  description: [
    Native German, Fluent English, Good French
  ],
)

#skill(
  category: "Programming Languages",
  description: [
    Rust, Python, C, Haskell, Java, JavaScript, Shell, (System)Verilog, LLVM
  ],
)

#skill(
  category: "Development and Operations",
  description: [
    Linux, Git, Docker, Kubernetes, CI/CD
  ],
)
