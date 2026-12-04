#let context-font = ("Helvetica Neue", "Hiragino Sans", "Noto Sans CJK JP")
#let ink = rgb("#172c40")
#let blue = rgb("#325978")
#let quiet = rgb("#50606b")
#let rule = rgb("#c7d4da")
#let tint = rgb("#eff3f5")
#let small(body) = text(font: context-font, size: 9pt, fill: quiet, body)
#let runhead(body) = block(above: 10pt, below: 3pt, sticky: true)[#text(font: context-font, size: 12pt, weight: "bold", fill: blue, body)]

#let pair(left-path, right-path) = grid(columns: (1fr, 1fr), gutter: 3.5mm,
  image(left-path, width: 100%, alt: "Direct coding-agent report"),
  image(right-path, width: 100%, alt: "Report generated from the Nullius evidence ledger"),
)

#let publication(lang, body) = [
#set text(font: if lang == "ja" { ("Libertinus Serif", "Hiragino Mincho ProN", "Noto Serif CJK JP") } else { "Libertinus Serif" }, lang: lang, fill: ink, size: if lang == "ja" { 11.8pt } else { 11pt })
#set par(justify: true, leading: if lang == "ja" { .84em } else { .62em }, spacing: .77em)
#set page(paper: "a4", margin: (left: 24mm, right: 24mm, top: 24mm, bottom: 23mm),
  header: context { if counter(page).get().first() > 1 {
    small[Nullius #h(1fr)  #if lang == "ja" [研究の記録と検証] else [Evidence-gated research]]
  } },
  footer: context {
    line(length: 100%, stroke: .55pt + rule)
    v(3pt)
    small[Mikoto Perut · Studio Uchu #h(1fr) #counter(page).display("1")]
  })
#set heading(numbering: "1.1")
#show heading.where(level: 1): set text(size: 20pt, fill: ink, weight: "bold")
#show heading.where(level: 1): set text(hyphenate: false)
#show heading.where(level: 2): set text(font: if lang == "en" { "Helvetica Neue" } else { context-font }, size: 13pt, fill: blue)
#show link: set text(fill: blue)
#show ref: set text(fill: blue)
#show figure.caption: set text(font: if lang == "en" { "Helvetica Neue" } else { context-font }, size: 9.1pt, fill: quiet)
#show figure.caption: set par(justify: false, leading: 0.45em)
#set figure(gap: 5pt)
#set table(align: left, stroke: (x: none, y: .45pt + rule), fill: (_, y) => if y == 0 { tint }, inset: (x: 4.5pt, y: if lang == "ja" { 5.3pt } else { 3.8pt }))
#show table: set text(font: if lang == "en" { "Helvetica Neue" } else { context-font }, size: if lang == "ja" { 10.3pt } else { 9.4pt })
#show table: set par(justify: false, leading: .38em)
#show raw: set text(size: .88em)
#set footnote(numbering: "1")
#body
]
