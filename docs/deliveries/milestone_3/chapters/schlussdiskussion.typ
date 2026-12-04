// ─────────────────────────────────────────────────────────────
//  Kapitel: Schlussdiskussion
//  Wird in «doc.typ» per #include eingebunden.
//  (Input 10: 4.1–4.4)
// ─────────────────────────────────────────────────────────────

= Schlussdiskussion <kap-schlussdiskussion>

== Reflexion zur Nachhaltigkeit <kap-nachhaltigkeit>

// TODO

== Kosten und Funktionserfüllung <kap-kosten>

// TODO

== Offene Punkte und Risiken für PREN2 <kap-offene-punkte>

// TODO

== Reflexion zur Arbeitsweise und Zusammenarbeit <kap-reflexion>

// TODO: Reflexion Arbeitsweise und Zusammenarbeit (Lessons Learned, Review/Retro).

=== Umgang mit Rückmeldungen <kap-rueckmeldungen>

// Tabelle übernommen aus MS2 (git show 60bafe8^:docs/deliveries/milestone_2/chapters/einleitung.typ),
// Quellen: Bewertet_TEAM3-Konzeptbericht-Meilenstein-1-v1.0.0.pdf, Protokoll_SW4.docx.
// Verweise auf die Kapitel dieses Berichts angepasst; Rückmeldungen zu MS2 aus der Notiz vom 13.11.2026 ergänzt.
// TODO: Spalte «Umsetzung» vor der Abgabe nachführen (offene Punkte).

Die Rückmeldungen der Betreuung zu Meilenstein 1 wurden im Team besprochen (Sitzung vom 09.10.2026), die Rückmeldungen zu Meilenstein 2 in der Besprechung vom 13.11.2026. @tab-rueckmeldungen zeigt, wie sie umgesetzt wurden.

#figure(
  {
    set text(size: 9pt)
    set par(justify: false, leading: 0.55em)
    table(
      columns: (auto, auto, 1fr, 1fr),
      align: left + top,
      table.header([MS], [Kapitel], [Rückmeldung], [Umsetzung]),
      [1], [Projektplanung], [Keine Planung, nur Ist-Zustand; Soll-Ist-Vergleich fehlt], [Sprintplanung mit Soll- und Ist-Stunden pro Aufgabe eingeführt (@kap-iterationen)],
      [1], [Anforderungsliste], [Gesten- und Sprachbefehle doppelt erfasst (1.09/1.10 und Wettbewerb)], [Doppelte Anforderungen entfernt, Zeitvorgaben aufgeteilt, Geschwindigkeit als Mindestanforderung (@kap-anforderungen)],
      [1], [Funktionszerlegung], [Genügend detailliert?], [_offen_],
      [1], [Technologierecherche], [Nicht bewertete Varianten: bis wann?], [Designvarianten in der Nutzwertanalyse bewertet (@tab-nutzwertanalyse)],
      [1], [Technologierecherche], [Üblich ist die Bewertung der Informationsquelle, nicht der Eignung], [Bewertungsgrundlage erklärt: bewertet wird das Lösungsprinzip, nicht die Quelle (@kap-technologierecherche)],
      [1], [Rechenplattform], [Raspberry Pi 4 war vor einigen Jahren ein Top-Gerät], [Leistungstests auf dem Raspberry Pi 4 durchgeführt; Raspberry Pi 4 für das Konzept bestätigt, Raspberry Pi 5 als Rückfalloption im Risikomanagement (@kap-test-cpu)],
      [1], [Navigation], [SLAM und V-SLAM getrennt betrachten], [SLAM und V-SLAM im Navigationskonzept getrennt betrachtet und begründet (@kap-basis-navigation)],
      [1], [Risikoanalyse], [Massnahmen nach Verhinderung und Schadensbegrenzung trennen; Skala sehr grob], [Massnahmen aufgeteilt, Skala auf 1–4 erweitert (@kap-risiken)],
      [2], [Lösungsvarianten], [Übersichtstabelle (Kap. 4.1): Aussage/Schlussfolgerung und Links zu Skizzen ergänzen], [Skizzen direkt verlinkt und Schlussfolgerung unter @tab-varianten-uebersicht ergänzt],
      [2], [Lösungsvarianten], [Fehlende Vorteile/Risiken in einzelnen Unterkapiteln (Mechanik)], [Vorteile und Risiken in allen Mechanik-Unterkapiteln ergänzt (@kap-loesungsvarianten)],
      [2], [Navigation], [IMU eher als Backup beschreiben; Verweise und Begründung bei SLAM/V-SLAM], [Rad-Odometrie primär, IMU als Backup; SLAM/V-SLAM mit Quellen und CPU-Bezug belegt (@kap-basis-navigation)],
      [2], [Gesamter Bericht], [Fachbegriffe (YOLO, NCNN etc.) erklären und belegen; Kapitel besser verlinken], [Glossar und Abkürzungsverzeichnis ergänzt (@kap-anhang-glossar), Querverweise ausgebaut],
    )
  },
  caption: [Umsetzung der Rückmeldungen zu den Meilensteinen 1 und 2],
) <tab-rueckmeldungen>
