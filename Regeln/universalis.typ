#import "@preview/in-dexter:0.7.0": *

#let version = "0.8.0"

#let symbols = (
  activity: (
    ap: text("⊙", font: "Noto Sans Symbols 2"),
    aktion: image("Grafiken/Allgemein/aktion.svg", alt: "Aktion", height: 10pt),
    reaktion: image("Grafiken/Allgemein/reaktion.svg", alt: "Reaktion", height: 10pt),
    voraussetzung: image("Grafiken/Allgemein/voraussetzung.svg", alt: "Voraussetzung", width: 20pt),
  ),
)

#let main_font = "Nova Flat"

#let color = (
  primary: rgb("#495664ff"),
  secondary: rgb("#f8fcebff"),
)

#let _table_line_width = 0.1pt

#let _base_table = table.with(
  stroke: (x, y) => (
    top: _table_line_width,
    bottom: _table_line_width,
    left: if x > 0 { _table_line_width },
    rest: none,
  ),
)

#let table_h = _base_table.with(fill: (_, y) => (if y == 0 { luma(240) }))
#let table_v = _base_table.with(fill: (x, _) => (if x == 0 { luma(240) }))
#let table_n = _base_table

#let lnk(label_name, alt: "") = {
  let label = label(label_name.replace(" ", "-"))

  context {
    if query(label).len() > 0 {
      let display_name = if alt.len() > 0 { alt } else { label_name }
      underline(link(label)[#display_name])
      " ("
      ref(label, form: "page")
      ")"
    } else {
      box(
        fill: red,
        outset: 4pt,
        radius: 3pt,
        stroke: luma(1),
        text(
          "LNK LABEL '" + label_name + "' NOT FOUND",
          weight: "bold",
          fill: black,
        ),
      )
    }
  }
}

#let example(body, caption: "") = {
  block(
    breakable: false,
    stroke: gray + 1pt,
    radius: 2pt,
    inset: 0.5em,
    width: 100%,
    fill: luma(250),
    figure(
      gap: 1em,
      supplement: [
        #text(font: "Noto Emoji", emoji.info)
        Beispiel
      ],
      kind: "Beispiel",
      caption: caption,
      text(size: 8pt, body),
    ),
  )
}

#let illustration(body, caption: "") = {
  block(
    width: 100%,
    breakable: false,
    figure(
      gap: 1em,
      supplement: "Abbildung",
      kind: "Abbildung",
      caption: caption,
      body,
    ),
  )
}

#let token = (
  brennen: (
    source: "brennen.svg",
    name: "Brennen",
    label_name: "Brennen",
  ),
  feuerbereitschaft: (
    source: "feuerbereitschaft.svg",
    name: "Feuerbereitschaft",
    label_name: "Aktionen/Feuerbereitschaft",
  ),
  panik: (
    source: "panik.svg",
    name: "Panik",
    label_name: "Panik",
  ),
  vergiftet: (
    source: "gift.svg",
    name: "Vergiftet",
    label_name: "Vergiftet",
  ),
  nachladen: (
    source: "nachladen.svg",
    name: "Nachladen",
    label_name: "Nachladen",
  ),
  schnell: (
    source: "schnell.svg",
    name: "Schnell",
    label_name: "Schnelle Bewegungen",
  ),
  schock: (
    source: "schock.svg",
    name: "Schock",
    label_name: "Schock",
  ),
  getarnt: (
    source: "tarnung.svg",
    name: "Getarnt",
    label_name: "Tarnung",
  ),
  verteidigung: (
    source: "verteidigung.svg",
    name: "Verteidigung",
    label_name: "Aktionen/Verteidigung",
  ),
)

#let display_token(token) = {
  block(
    radius: 0.3em,
    stroke: luma(64) + 1pt,
    clip: true,
    image("Grafiken/Token/" + token.source, alt: token.name),
  )
}

#let _display_token_inline(token) = {
  box(
    height: 1.55em,
    radius: 0.3em,
    stroke: luma(64) + 1pt,
    clip: true,
    [
      #box(
        baseline: 26%,
        image("Grafiken/Token/" + token.source, alt: token.name),
      )
      #text(size: 0.86em, weight: "semibold", fill: luma(64))[#token.name]
      #h(3pt)
    ],
  )
}

#let display_token_inline(token, as_link: true, with_page: true) = {
  if as_link {
    let label = label(token.label_name.replace(" ", "-"))

    link(label)[
      #_display_token_inline(token)
    ]

    if with_page {
      " ("
      ref(label, form: "page")
      ")"
    }
  } else {
    _display_token_inline(token)
  }
}

#let _activity(icon, type, name, points, content, condition) = {
  block(
    stroke: black,
    radius: 3pt,
    breakable: false,
    clip: true,
    [
      // header
      #table(
        columns: (15%, 1fr, 20%),
        stroke: (x, y) => (
          top: if y > 0 { black },
          left: if x > 0 { black },
          bottom: black,
        ),
        fill: color.primary,
        align: alignment.center,
        table.cell(
          align: horizon,
          icon,
        ),
        table.cell(
          align: horizon,
          [#text(name, weight: "bold", fill: color.secondary) #index(type, name) #label(str(type) + "/" + name.text.replace(" ", "-"))],
        ),
        table.cell(
          align: horizon,
          text(points + " " + symbols.activity.ap, weight: "bold", fill: color.secondary),
        ),
      )

      #v(0pt, weak: true)

      #block(
        inset: 5pt,
        content,
      )

      #if condition != "" {
        v(0pt, weak: true)

        // footer
        table(
          columns: (15%, 1fr),
          stroke: (x, y) => (
            top: black,
            left: if x > 0 { black },
          ),
          fill: luma(240),
          align: alignment.center,
          table.cell(symbols.activity.voraussetzung),
          table.cell(
            align: left + horizon,
            condition,
          ),
        )
      }
    ],
  )
}

#let _action(name, points, content, condition: "") = {
  _activity(symbols.activity.aktion, "Aktionen", name, points, content, condition)
}

#let _reaction(name, points, content, condition: "") = {
  _activity(symbols.activity.reaktion, "Reaktionen", name, points, content, condition)
}

#let actions(action_group) = {
  for action in action_group.activities {
    _action(
      action.name,
      action.points,
      action.content,
      condition: action.at("condition", default: ""),
    )
  }
}

#let reactions(reaction_group) = {
  for reaction in reaction_group.activities {
    _reaction(
      reaction.name,
      reaction.points,
      reaction.content,
      condition: reaction.at("condition", default: ""),
    )
  }
}

#let style(doc) = [

  #set text(
    font: "Noto Sans",
    size: 10pt,
    lang: "de",
    region: "DE",
  )

  #let heading_font = "Noto Sans"

  #show figure.caption: set text(style: "italic")
  #show figure.caption: set text(size: 8pt)

  #show figure.where(kind: "Beispiel"): it => {
    set figure.caption(position: top)
    set align(left)
    it
  }

  #show figure.where(kind: "Abbildung"): it => {
    set figure.caption(position: bottom)
    set align(center)
    it
  }

  #set par(
    justify: true,
    linebreaks: "optimized",
  )

  #set heading(numbering: "1.1")

  #show heading.where(level: 1): it => {
    set text(
      font: main_font,
      size: 22pt,
    )
    pagebreak(weak: true)
    place(
      top,
      float: true,
      scope: "parent",
      clearance: 0.7em,
    )[
      #upper(it.body)
      #v(5pt, weak: true)
      #line(
        length: 100%,
        stroke: (
          paint: gradient.linear(color.primary, white),
          thickness: 3pt,
          cap: "round",
        ),
      )
    ]
  }

  #show heading.where(level: 2): it => {
    set text(
      font: heading_font,
      size: 12pt,
      weight: "bold",
    )
    block([
      #smallcaps(it.body)
      #v(5pt, weak: true)
      #line(
        length: 100%,
        stroke: (
          paint: gradient.linear(color.primary, white),
          thickness: 1pt,
          cap: "round",
        ),
      )
    ])
  }

  #show heading.where(level: 3): it => {
    set text(
      font: heading_font,
      size: 10pt,
      weight: "bold",
    )
    block(smallcaps(it.body))
  }

  #show heading.where(level: 4): it => {
    set text(
      font: heading_font,
      size: 10pt,
      weight: "bold",
    )
    block(emph(smallcaps(it.body)))
  }

  #show outline.entry.where(level: 1): it => {
    set block(above: 2em, below: 1.5em, sticky: true)
    set text(weight: "bold")
    upper(it)
  }

  #show outline.entry.where(level: 2): it => {
    smallcaps(it)
  }

  #doc
]

#let footer = context {
  // Get current page number.
  let i = counter(page).at(here()).first()

  // Align right for even pages and left for odd.
  let is-odd = calc.odd(i)
  let aln = if is-odd {
    right
  } else {
    left
  }

  // Are we on a page that starts a chapter?
  let target = heading.where(level: 1)

  // Find the chapter of the section we are currently in.
  let before = query(target.before(here()))
  if before.len() > 0 {
    let current = before.last()
    let gap = 1.75em
    let chapter = upper(text(size: 0.68em, current.body))
    if current.numbering != none {
      if is-odd {
        align(aln)[#chapter #h(gap) #i]
      } else {
        align(aln)[#i #h(gap) #chapter]
      }
    }
  }
}
