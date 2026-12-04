// ─────────────────────────────────────────────────────────────
//  Entwurf Schlussdiskussion (Kapitel 10 aus Meilenstein 3)
//
//  Für die Abgabe MS3 herausgenommen (Erin, 04.12.2026): Das Kapitel wird separat
//  überarbeitet und kommt danach in den Schlussbericht. Bewusst NICHT unter
//  docs/deliveries/, damit Build-Skript und Releases es nicht als Abgabe behandeln.
//
//  Kompilieren (aus dem Repo-Root):
//    typst compile --root docs --font-path docs/library/fonts --ignore-system-fonts \
//      docs/entwuerfe/schlussdiskussion/doc.typ /tmp/schlussdiskussion.pdf
//
//  Verweise auf Kapitel, Tabellen und Abbildungen des MS3-Berichts (@kap-…, @tab-…)
//  bleiben im Kapiteltext unverändert, damit es im Schlussbericht wieder direkt
//  eingebunden werden kann. Hier werden sie als «MS3, Abschnitt …» ausgegeben
//  (Nummern aus «ms3-verweise.json», erzeugt aus dem MS3-Bericht vom 04.12.2026).
// ─────────────────────────────────────────────────────────────
#import "../../library/template.typ": pren-report

#show: pren-report.with(
  title: "Schlussdiskussion (Entwurf)",
  subtitle: "Separat zu überarbeitendes Kapitel aus dem Konzeptbericht Meilenstein 3",
  module: "PREN1 – Produktentwicklung HS26",
  team: "Team 03",
  members: ("Frick Eric Alexander", "Gerber Cédric", "Felder Samuel Sven", "Grisiger Jan Luca", "Kürsener Lee", "Bachmann Erin"),
  coach: "Markus Thalmann",
  milestone: "Entwurf für den Schlussbericht",
  date: datetime(year: 2026, month: 12, day: 4),
  logo: image("../../library/assets/hslu-logo.png"),
  team-logo: image("../../library/assets/pren-logo-horizontal.svg"),
  team-symbol: image("../../library/assets/pren-logo-symbol.svg"),
)

#let ms3 = json("ms3-verweise.json")
#show ref: it => {
  if it.element != none { it } else {
    let key = str(it.target)
    if key in ms3 { text(fill: rgb("#475569"))[MS3, #ms3.at(key)] } else { it }
  }
}

#include "schlussdiskussion.typ"

#bibliography("../../library/quellen.bib", title: "Quellenverzeichnis", style: "ieee")
