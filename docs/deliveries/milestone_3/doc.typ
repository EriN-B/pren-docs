#import "../../library/template.typ": pren-report

#show: pren-report.with(
  title: "Konzeptbericht Meilenstein 3",
  module: "PREN1 – Produktentwicklung HS26",
  team: "Team 03",
  members: ("Frick Eric Alexander", "Gerber Cédric", "Felder Samuel Sven", "Grisiger Jan Luca", "Kürsener Lee", "Bachmann Erin"),
  coach: "Markus Thalmann",
  milestone: "Meilenstein 3",
  date: datetime(year: 2026, month: 12, day: 4),
  logo: image("../../library/assets/hslu-logo.png"),
  team-logo: image("../../library/assets/pren-logo-horizontal.svg"),
  team-symbol: image("../../library/assets/pren-logo-symbol.svg"),
  cover-image: image("assets/titelbild-cad-hell.png"),
)

// Meilenstein 3 gemäss Aufgabenstellung (Abschnitt 4.3):
// «Freigabe des Gesamtkonzepts inkl. Simulator, Dokumentation 80 % fertiggestellt»
// Aufbau gemäss Input 10 «Aufbau PREN1-Bericht» (Struktur des Schlussberichts)

#include "chapters/zusammenfassung.typ"

#include "chapters/einleitung.typ"

#include "chapters/projektmanagement.typ"

#include "chapters/anforderungen.typ"

#include "chapters/funktionszerlegung.typ"

#include "chapters/loesungsfindung.typ"

#include "chapters/loesungskonzept.typ"

#include "chapters/testnachweis.typ"

#include "chapters/datenschutz.typ"

#include "chapters/schlussdiskussion.typ"

#bibliography("../../library/quellen.bib", title: "Quellenverzeichnis", style: "ieee")

#include "chapters/ki-verzeichnis.typ"

#include "chapters/anhang.typ"
