# Library surface

`src/lib.typ` has six public names. Import them all:

```typst
#import "lib.typ": *
```

| Name        | Kind      | Use                                                     |
| :---------- | :-------- | :------------------------------------------------------ |
| `resume`    | show rule | The page style, the name heading and the contact block. |
| `icon`      | inline    | A small image, one line high, for contact links.        |
| `education` | entry     | A school or a degree.                                   |
| `work`      | entry     | A job.                                                  |
| `project`   | entry     | A project or an extracurricular activity.               |
| `skill`     | entry     | A skill category with a description.                    |

A name that starts with `_` is internal. Do not use it.

## `resume`

```typst
#show: resume.with(
  author: "Ada Lovelace",
  contact: (
    ("London, UK", `+44 20 0000 0000`),
    (link("https://example.org")[`example.org`],),
  ),
)
```

| Parameter | Default                       | What it does                                        |
| :-------- | :---------------------------- | :-------------------------------------------------- |
| `author`  | `"Your Name"`                 | The heading, and the PDF author and title.          |
| `contact` | `()`                          | An array of lines. Each line is an array of items.  |
| `font`    | `"STIX Two Text"`             | The body font.                                      |
| `mono`    | `"CommitMono Nerd Font Mono"` | The font of raw text (`` `...` ``).                 |
| `size`    | `11pt`                        | The body size. The name heading is twice this size. |
| `lang`    | `"en"`                        | The text language (hyphenation, quotes).            |

The contact block joins the items of a line with `·`. It skips `none` items.
It drops a line with no items. Thus you can disable an item with `none` and keep
the layout.

The rule also sets:

- A4 paper, 1 in margins, justified paragraphs, no ligatures.
- Underlined links.
- `== Heading`: a rule above, then the title in small caps.

## `icon`

```typst
#icon("assets/github.svg")
```

The image is 1 em high and sits on the baseline of the text. A string path is
relative to `src/lib.typ`. Thus `"assets/github.svg"` is `src/assets/github.svg`,
also when you call `icon` from a file in an other directory.

## Entries

`education`, `work` and `project` have the same layout:

```text
title (bold)                      date
subtitle                         place
description
```

| Function    | title         | subtitle | place      |
| :---------- | :------------ | :------- | :--------- |
| `education` | `institution` | `degree` | `location` |
| `work`      | `company`     | `role`   | `location` |
| `project`   | `name`        | `role`   | (none)     |

All three also take:

| Parameter     | Default            | What it does                           |
| :------------ | :----------------- | :------------------------------------- |
| `date`        | `"Past – Present"` | The top right cell.                    |
| `description` | `none`             | Content below the entry, often a list. |

Every parameter accepts content. For a linked project name, give a link:

```typst
#project(
  name: link("https://example.org")[Example],
  role: "Maintainer",
  date: "2024 – Present",
  description: [
    - Did a thing
  ],
)
```

`skill` has a bold `category` and a `description` below it. It has no date.

```typst
#skill(category: "Languages", description: [German, English])
```
