// ─────────────────────────────────────────────────────────────
//  Einheitlicher Diagramm-Stil für alle PREN-Berichte
//
//  Ziel: Alle Diagramme, Schemas und Graphen im Bericht sehen gleich aus
//  (gleiche Schrift, Farben, Linienstärken, Pfeile, Beschriftungen).
//  Neue Diagramme möglichst direkt in Typst mit diesen Hilfsfunktionen zeichnen.
//  Diagramme aus externen Tools (draw.io, NX, Excel …) an diese Werte anpassen:
//    Schrift     Inter (Beschriftung 8 pt, Blöcke 8.5–9 pt)
//    Linien      0.8 pt, Farbe dunkelgrau (#374151), Pfeilspitze gefüllt
//    Farben      siehe «stil» unten (Rechner / Sensor / Aktor / Extern)
//    Hintergrund weiss, keine Verläufe, keine Schatten
//
//  Einbinden aus einem Kapitel:
//    #import "../../../library/diagramme.typ": *
// ─────────────────────────────────────────────────────────────

#let stil = (
  akzent: rgb("#1f2937"), // = Akzentfarbe der Vorlage
  linie: rgb("#374151"),
  label: rgb("#4b5563"),
  // Blocktypen: (Füllung, Rand, Schrift)
  rechner: (fill: rgb("#1f2937"), stroke: rgb("#1f2937"), text: white),
  sensor: (fill: rgb("#e8f0fb"), stroke: rgb("#2563eb"), text: rgb("#1e3a8a")),
  aktor: (fill: rgb("#fdf1e3"), stroke: rgb("#b45309"), text: rgb("#78350f")),
  extern: (fill: luma(245), stroke: luma(150), text: luma(60)),
  // Datenreihen in Graphen (Reihenfolge einhalten)
  reihen: (rgb("#2563eb"), rgb("#b45309"), rgb("#15803d"), rgb("#7c3aed")),
)

// Ein Block an absoluter Position (Masse in cm, Ursprung oben links der Zeichenfläche)
#let block-at(x, y, b, h, art: "sensor", titel, untertitel: none, gestrichelt: false) = {
  let a = stil.at(art)
  place(dx: x * 1cm, dy: y * 1cm, box(
    width: b * 1cm, height: h * 1cm, radius: 3pt, inset: 4pt,
    fill: a.fill,
    stroke: (paint: a.stroke, thickness: 0.8pt, dash: if gestrichelt { "dashed" } else { none }),
    align(center + horizon, {
      set par(justify: false, leading: 0.45em)
      text(size: 8.5pt, weight: "semibold", fill: a.text, titel)
      if untertitel != none {
        linebreak()
        text(size: 7pt, fill: a.text, untertitel)
      }
    }),
  ))
}

// Pfeilspitze an (x, y) in cm, Richtung "r" | "l" | "o" | "u"
#let spitze(x, y, richtung) = {
  let s = 0.18
  let w = 0.07
  let pts = if richtung == "r" { ((x, y), (x - s, y - w), (x - s, y + w)) }
    else if richtung == "l" { ((x, y), (x + s, y - w), (x + s, y + w)) }
    else if richtung == "u" { ((x, y), (x - w, y - s), (x + w, y - s)) }
    else { ((x, y), (x - w, y + s), (x + w, y + s)) }
  place(polygon(fill: stil.linie, ..pts.map(p => (p.at(0) * 1cm, p.at(1) * 1cm))))
}

// Waagrechte Verbindung von x1 nach x2 auf Höhe y, Beschriftung über der Linie
#let pfeil-h(x1, x2, y, label: none, beide: false) = {
  place(line(start: (x1 * 1cm, y * 1cm), end: (x2 * 1cm, y * 1cm), stroke: 0.8pt + stil.linie))
  spitze(x2, y, if x2 > x1 { "r" } else { "l" })
  if beide { spitze(x1, y, if x2 > x1 { "l" } else { "r" }) }
  if label != none {
    let xm = calc.min(x1, x2)
    place(dx: xm * 1cm, dy: (y - 0.42) * 1cm, box(width: calc.abs(x2 - x1) * 1cm,
      align(center, text(size: 7.5pt, fill: stil.label, label))))
  }
}

// Senkrechte Verbindung von y1 nach y2 bei x, Beschriftung rechts neben der Linie
#let pfeil-v(x, y1, y2, label: none, beide: false) = {
  place(line(start: (x * 1cm, y1 * 1cm), end: (x * 1cm, y2 * 1cm), stroke: 0.8pt + stil.linie))
  spitze(x, y2, if y2 > y1 { "u" } else { "o" })
  if beide { spitze(x, y1, if y2 > y1 { "o" } else { "u" }) }
  if label != none {
    place(dx: (x + 0.12) * 1cm, dy: ((y1 + y2) / 2 - 0.18) * 1cm, text(size: 7.5pt, fill: stil.label, label))
  }
}

// Legende für Blocktypen, z. B. #legende(("rechner", "Rechner"), ("sensor", "Sensor / Eingang"))
#let legende(..eintraege) = {
  set text(size: 7.5pt, fill: stil.label)
  grid(
    columns: eintraege.pos().len() * 2, column-gutter: (4pt, 12pt) * eintraege.pos().len(), align: horizon,
    ..eintraege.pos().map(((art, name)) => {
      let a = stil.at(art)
      (box(width: 10pt, height: 7pt, radius: 1.5pt, fill: a.fill, stroke: 0.8pt + a.stroke), name)
    }).flatten()
  )
}
