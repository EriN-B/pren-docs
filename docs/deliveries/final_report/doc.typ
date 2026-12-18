#import "../../library/template.typ": pren-report

#show: pren-report.with(
  title: "Schlussbericht",
)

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
