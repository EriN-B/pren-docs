#import "../../library/template.typ": pren-report

#show: pren-report.with(
  title: "Schlussbericht",
)

#include "chapters/zusammenfassung.typ"

#include "chapters/einleitung.typ"

#bibliography("../../library/quellen.bib", title: "Quellenverzeichnis", style: "ieee")
