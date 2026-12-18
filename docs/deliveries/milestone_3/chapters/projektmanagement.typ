// ─────────────────────────────────────────────────────────────
//  Kapitel: Projektmanagement
//  Wird in «doc.typ» per #include eingebunden.
//  (Input 10: ca. 8 Seiten, 5 %)
// ─────────────────────────────────────────────────────────────

// ── Hilfsfunktionen ──────────────────────────────────────────

// Grenzen der Risikoklassen (R = W × A, max. 16) gemäss ALARP-Matrix im Excel:
// grün 1–4, gelb 6–9, rot 12–16
#let grenze-hoch = 12
#let grenze-mittel = 6

// Risikozahl R = W × A als farbiges Badge, none = nicht bewertet
#let risikozahl(w, a) = {
  if w == none or a == none { return text(fill: luma(150))[–] }
  let r = w * a
  let c = if r >= grenze-hoch { rgb("#b91c1c") } else if r >= grenze-mittel { rgb("#b45309") } else { rgb("#15803d") }
  box(
    fill: c.lighten(88%),
    stroke: 0.5pt + c.lighten(60%),
    inset: (x: 5pt, y: 3pt),
    radius: 3pt,
    text(fill: c, weight: "bold", size: 8.5pt, str(r)),
  )
}

// Kompakte Massnahmenliste
#let punkte(items) = {
  if items.len() == 0 { return text(fill: luma(150))[–] }
  grid(
    columns: (0.8em, 1fr),
    row-gutter: 0.45em,
    ..items.map(i => (text(weight: "bold", "-"), i)).flatten()
  )
}

// Risikotabelle
// Zeile: (nr, funktion, name, text, verhindern: (..), begrenzen: (..), w, a)
//   w: Eintrittswahrscheinlichkeit 0–4, a: Schadensausmass 1–4 (weglassen = nicht bewertet)
#let risiko-tabelle(caption, ..zeilen) = figure(
  kind: table,
  caption: caption,
  {
    set text(size: 8pt)
    set par(justify: false, leading: 0.5em)
    set table.cell(breakable: false)
    table(
      columns: (0.9cm, 2.4cm, 1.3fr, 1fr, 1fr, auto, auto, auto),
      align: (x, _) => if x >= 5 { center + horizon } else { left + top },
      table.header([Nr.], [Funktion], [Risiko], [Massnahmen Verhindern], [Massnahmen Schadens-?begrenzung], [W], [A], [R]),
      ..zeilen.pos().map(z => {
        let w = z.at("w", default: none)
        let a = z.at("a", default: none)
        (
          [#z.nr],
          z.funktion,
          [*#z.name* #if z.at("text", default: none) != none { linebreak(); z.text }],
          punkte(z.at("verhindern", default: ())),
          punkte(z.at("begrenzen", default: ())),
          if w == none [–] else [#w],
          if a == none [–] else [#a],
          risikozahl(w, a),
        )
      }).flatten(),
    )
  },
)

// ─────────────────────────────────────────────────────────────

= Projektmanagement <kap-projektmanagement>

== Projektziele <kap-projektziele>

// Neu geschrieben (Claude, 04.12.2026) auf Basis der Aufgabenstellung, der Anforderungsliste und der Planung.
// TODO: Projektziele im Team bestätigen (insbesondere die Teamziele zu Budget und Terminen).

Ziel von PREN ist ein autonomer, hundeähnlicher Roboter, der Sprach- und Gestenbefehle erkennt, einen Knochen im Suchfeld selbstständig findet und ins Startfeld zurückkehrt @aufgabe. In PREN1 entwickelt das Team dafür das Lösungskonzept; in PREN2 wird auf dieser Grundlage ein Funktionsmuster gebaut und im Wettbewerb geprüft @aufgabe. Daraus leiten sich die Projektziele für PREN1 ab:

- *Produktziel:* Ein freigegebenes Gesamtkonzept, mit dem sich die Anforderungen aus @kap-anforderungen in PREN2 umsetzen lassen, insbesondere die Suche des Knochens innerhalb von 2 min (Anforderung 2.04) und die Befehle «Sitz», «Platz», «Auf», «Hier», «Brav» und «Such».
- *Verifikation:* Die kritischen Funktionen sind mit Teilfunktionsmustern, Messungen oder Berechnungen nachgewiesen (@kap-testnachweis).
- *Simulator:* Eine lauffähige erste Version des Simulators visualisiert die Befehlserkennung und die Objektsuche und erlaubt Tests ohne Hardware (@kap-simulator).
- *Rahmenbedingungen:* Das Budget von CHF 200.– in PREN1 und CHF 500.– gesamt wird eingehalten (Anforderung 3.01, @kap-kosten), und alle Meilensteine werden fristgerecht abgegeben (@tab-meilensteine).

== Projektorganisation und Rollen <kap-organisation>

// Übernommen aus Meilenstein 1, Kapitel «Gruppenorganisation».

Das Team 03 besteht aus sechs Mitgliedern aus den Studiengängen Maschinenbau, Elektrotechnik und Informatik. @tab-gruppenorganisation zeigt, welche Verantwortung und welche Tätigkeiten die einzelnen Mitglieder im Projekt übernehmen sowie ihren beruflichen Hintergrund.

#figure(
  {
    set par(justify: false)
    table(
      columns: (auto, 1fr, auto, auto, auto),
      align: left + top,
      table.header([Name], [Verantwortung], [Tätigkeiten], [Beruf], [Studiengang]),
      [Lee Kürsener], [–], [Mechanik], [Polymechaniker], [Maschinenbau],
      [Jan Grisiger], [Finanzen], [Mechanik], [Schreiner], [Maschinenbau],
      [Cédric Gerber], [Applikation, Simulation], [Software], [Mediamatiker], [Informatik],
      [Erin Bachmann], [Dokumentation, Abgaben], [Software], [Informatiker], [Informatik],
      [Eric Frick], [Projektleitung], [Elektronik], [Automatiker], [Elektrotechnik],
      [Samuel Felder], [–], [Elektronik], [Elektroinstallateur], [Elektrotechnik],
    )
  },
  caption: [Projektorganisation und Rollen],
) <tab-gruppenorganisation>

// TODO: Prüfen, ob sich Rollen seit Meilenstein 1 geändert haben (z. B. Verantwortung Simulator, Testnachweis).

== Umfang <kap-umfang>

// Neu geschrieben (Claude, 04.12.2026) auf Basis der Aufgabenstellung und der Sprintplanung.

Der Umfang von PREN1 umfasst die Konzeptphase bis zum Schlussbericht am 08.01.2027. Dazu gehören die Anforderungsanalyse, die Technologierecherche, die Lösungsfindung, das Lösungskonzept, der Simulator und die Teilfunktionsmuster für die kritischen Funktionen. Nicht zum Umfang von PREN1 gehören der Bau des Gesamtfunktionsmusters und der Wettbewerb; beides folgt in PREN2 @aufgabe. Material, das in PREN1 für Teilfunktionsmuster beschafft wird, soll in PREN2 weiterverwendet werden. @tab-resultate zeigt die Resultate von PREN1 und ihren Stand zur Abgabe von Meilenstein 3.

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (1.2fr, 1fr, auto),
      align: left + top,
      table.header([Resultat], [Stand Meilenstein 3], [Verweis]),
      [Anforderungsliste], [nachgeführt], [@kap-anforderungen],
      [Funktionszerlegung und Technologierecherche], [abgeschlossen (MS1)], [@kap-funktionszerlegung],
      [Morphologischer Kasten, Lösungsvarianten, Nutzwertanalyse], [abgeschlossen (MS2)], [@kap-loesungsfindung],
      [Lösungskonzept (Mechanik, Elektronik, Software)], [zur Freigabe], [@kap-loesungskonzept],
      [Simulator, erste Version], [lauffähig], [@kap-simulator],
      [Teilfunktionsmuster: Beinprüfstand, Motorenansteuerung], [aufgebaut und gemessen], [@kap-test-beinpruefstand, @kap-test-motoren],
      [Tests Objekt-, Knochen- und Spracherkennung, Rechenauslastung], [durchgeführt], [@kap-testnachweis],
      [Risikoanalyse], [nachgeführt], [@kap-risiken],
      [Schlussbericht], [Abgabe 08.01.2027], [–],
    )
  },
  caption: [Resultate von PREN1],
) <tab-resultate>

== Roadmap und Releaseplan <kap-roadmap>

// Neu geschrieben (Claude, 04.12.2026). Quellen: «Projektplan_v1.xlsx» (Phasen), «Sprintplanung_v1.xlsx»
// (Sprints), Aufgabenstellung (Meilensteine). Gantt-Plan aus MS1 nicht übernommen (Excel ist die Quelle).
// TODO: Termine PREN2 (Releases, Wettbewerb) ergänzen, sobald die Aufgabenstellung PREN2 vorliegt.

Das Projekt ist in vier Phasen gegliedert, die jeweils mit einem Meilenstein abschliessen (@tab-meilensteine). Innerhalb der Phasen wird in Sprints von zwei bis drei Wochen gearbeitet. Jeder Sprint hat ein Sprintziel und endet mit einem Zwischenstand, der in der wöchentlichen Teamsitzung besprochen wird. Der detaillierte Zeitplan mit allen Aufgaben pro Semesterwoche ist im Projektplan im Team-SharePoint abgelegt, die Sprints im Sprintplan (@kap-projektsupport).

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, 1fr, auto, auto),
      align: left + top,
      table.header([Phase], [Inhalt], [Sprints], [Meilenstein]),
      [1 Projektplanung und Recherche], [Organisation, Anforderungsliste, Funktionszerlegung, Technologierecherche], [1–2], [MS1, 02.10.2026],
      [2 Evaluation und Lösungsfindung], [Evaluation der Lösungsansätze, morphologischer Kasten, Nutzwertanalyse, Risikoanalyse], [3–4], [MS2, 30.10.2026],
      [3 Konzeptionierung], [Komponentenauswahl, Teilfunktionsmuster, Energieversorgung, Softwarekonzept, Simulator], [5–6], [MS3, 04.12.2026],
      [4 Schlussphase PREN1], [Offene Punkte aus MS3, Schlussbericht], [–], [Schlussbericht, 08.01.2027],
    )
  },
  caption: [Roadmap PREN1],
) <tab-roadmap>

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, auto, 1fr),
      align: left + top,
      table.header([Meilenstein], [Datum], [Inhalt]),
      [Meilenstein 1], [02.10.2026], [Projektplanung: Risiken, Modell der Aufgabenstellung, Anforderungsliste, Technologierecherche],
      [Meilenstein 2], [30.10.2026], [Evaluation und Lösungsfindung: Anforderungsliste, Lösungsvarianten, Nutzwertanalyse, Risikoanalyse],
      [Meilenstein 3], [04.12.2026], [Freigabe Gesamtkonzept: Simulator, Dokumentation zu 80 %],
      [Schlussbericht], [08.01.2027], [Dokumentation PREN1 (Teil der Modulendprüfung)],
    )
  },
  caption: [Meilensteine PREN1],
) <tab-meilensteine>

*Releaseplan:* Jede Abgabe ist ein Release. Die Berichte werden im Repository «pren-docs» erstellt und pro Abgabe versioniert veröffentlicht (z. B. Meilenstein 1 als v1.0.0, Korrekturen als Patch-Versionen). Die Software im Repository «pren-software» wird pro Meilenstein mit dem abgegebenen Stand festgehalten (@kap-anhang-simulator).

== Iterationen <kap-iterationen>

// Neu geschrieben (Claude, 04.12.2026). Quelle: «Sprintplanung_v1.xlsx» (Stand 04.12.2026),
// Sprintziele und Bemerkungen aus dem Excel, Protokolle SW2–SW4, «Traktanden Meetings.docx».
// TODO: Ist-Zeiten Sprint 6 nachtragen (im Excel erst 4 von 12 Aufgaben erfasst).
// TODO: Findings aus Review und Retrospektive pro Sprint vom Team ergänzen (in den Unterlagen nicht festgehalten).

Seit Meilenstein 1 wird jede Aufgabe mit einer geschätzten Soll-Zeit und der effektiv aufgewendeten Ist-Zeit erfasst. @tab-sprints fasst die Sprints zusammen. Die Abweichung ist negativ, wenn weniger Zeit aufgewendet wurde als geplant.

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, auto, 1fr, auto, auto, auto, auto),
      align: (x, _) => if x >= 3 { center + horizon } else { left + horizon },
      table.header([Sprint], [Zeitraum], [Inhalt], [Aufgaben], [Soll (h)], [Ist (h)], [Abw. (h)]),
      [1], [18.09.–01.10.2026], [Projektplanung], [4 / 4], [3], [3], [0],
      [2], [25.09.–02.10.2026], [Technologierecherche, Abgabe MS1], [12 / 12], [24], [14.5], [−9.5],
      [3], [02.10.–23.10.2026], [Evaluation der Lösungsansätze], [11 / 11], [22], [13.5], [−8.5],
      [4], [16.10.–30.10.2026], [Auswahl Lösungsvarianten, Abgabe MS2], [4 / 4], [9], [8], [−1],
      [5], [02.11.–13.11.2026], [Komponentenauswahl, Tests, erste Bestellung], [13 / 13], [29], [26], [−3],
      table.cell(colspan: 3)[*Total Sprints 1–5*], [*44 / 44*], [*87*], [*65*], [*−22*],
      [6], [16.11.–04.12.2026], [Hardware- und Softwaretests, Simulation, Abgabe MS3], [4 / 12], [41], [10.5#super[a]], [–],
    )
  },
  caption: [Soll-Ist-Vergleich der Sprints (#super[a] nur abgeschlossene Aufgaben, Stand 04.12.2026)],
) <tab-sprints>

=== Sprints 1 und 2: Projektplanung und Technologierecherche

*Ziel:* Projekt planen (Arbeitsbereiche, Modell der Aufgabenstellung, Anforderungsliste, Funktionszerlegung) und Technologien zu allen Teilfunktionen recherchieren. *Zielerreichung:* Alle 16 Aufgaben erledigt, Meilenstein 1 fristgerecht abgegeben. *Controlling:* In Sprint 2 lag der Aufwand 9.5 h (40 %) unter der Schätzung. Jedes Recherchethema war pauschal mit 2 h geplant; mehrere Themen (Steuerung, Simulator, Kommunikation, Material) waren nach 0.5 h erledigt. *Review:* Die Rückmeldung zu Meilenstein 1 wurde in der Sitzung vom 09.10.2026 besprochen (@tab-rueckmeldungen). Daraus folgte unter anderem der Soll-Ist-Vergleich in diesem Kapitel.

=== Sprints 3 und 4: Evaluation und Auswahl der Lösungsvarianten

*Ziel:* Lösungsansätze je Funktion evaluieren, Lösungsvarianten auswählen und bewerten, Gesamtlösungskonzept festlegen. *Zielerreichung:* Alle 15 Aufgaben erledigt, Meilenstein 2 fristgerecht abgegeben. *Controlling:* Sprint 3 lag 8.5 h (39 %) unter der Schätzung, Sprint 4 nur noch 1 h (11 %). Der morphologische Kasten war bereits vorher in der Gruppe besprochen worden. Die Risikoanalyse wird seither laufend ergänzt.

=== Sprint 5: Komponentenauswahl, Tests, erste Bestellung

*Ziel:* Finales Design des Prototyps anhand des Lösungskonzepts evaluieren, Komponenten auswählen und priorisierte Komponenten bestellen. *Zielerreichung:* Alle 13 Aufgaben erledigt (Beinprüfstand, Servo- und Motorauswahl, Energiekonzept, Systemdiagramm, Simulator-Setup, Softwarekonzept, Komponentenliste). *Controlling:* Mit −3 h (10 %) war die Schätzung deutlich genauer als in den ersten Sprints. Mehraufwand entstand beim Test des Ultraschallsensors (+1 h, Probleme mit der Entwicklungsumgebung) und bei der Logik des Roboters (+1 h). Bei der Auswahl des Antriebs musste nur die H-Brücke neu gesucht werden (−2 h).

=== Sprint 6: Hardware- und Softwaretests, Simulation

*Ziel:* Dokumentation vervollständigen, Ansteuerung der Hardware testen und Software im Simulator testen. *Zielerreichung (Stand Abgabe):* Beinprüfstand, Ansteuerung der Radmotoren, Strommessung sowie Dimensionierung von Akku und Energieversorgung sind abgeschlossen. Das UART-Protokoll, das Schema und PCB des 7.2-V-Wandlers, das finale Design sowie die Softwaretests im Simulator sind in Arbeit. *Controlling:* Für Sprint 6 sind 41 h geplant, deutlich mehr als in den bisherigen Sprints. Die abgeschlossenen Aufgaben liegen leicht über der Schätzung (z. B. Akkudimensionierung 4 h statt 3 h).

=== Folgerungen für die Planung

Über die Sprints 1–5 lag der Aufwand insgesamt 22 h (25 %) unter der Schätzung. Die grossen Abweichungen stammen aus den Recherchesprints mit pauschalen Schätzungen. Seit Sprint 5 werden die Aufgaben einzeln geschätzt, und die Abweichung liegt bei rund 10 %. Für PREN2 sollen Aufgaben weiterhin einzeln geschätzt und Bau- und Testaufgaben grosszügiger geplant werden, da dort Lieferzeiten und Fehlersuche schwer vorhersehbar sind.

== Risikomanagement <kap-risiken>

// ┌ Risikotabelle aus «Risikoanalyse.xlsx» (OneDrive Abgaben/Schlussdokumentation, Blatt «Analyse»).
// │ Darstellung und Hilfsfunktionen aus MS2 «risikoanalyse.typ». Texte aus dem Excel übernommen,
// │ nur Rechtschreibung und Grammatik korrigiert. Neu gegenüber MS2: R22–R24.
// │ «Massnahmen» → Verhindern, «Schadensbegrenzung» → Begrenzen. Spalte «Funktion» ist im
// └ Excel nicht erfasst (aus MS2 übernommen bzw. für R22–R24 aus dem Inhalt abgeleitet).
// Risiko-Updates neu geschrieben (Claude, 04.12.2026) durch Vergleich der Risikotabellen MS1, MS2, MS3 (pren-docs).
// TODO: Bewertungen nach den Tests von Sprint 6 im Team neu beurteilen (z. B. R13/R23 nach Beinprüfstand,
//       R17/R18 nach Nachtraining, R19 nach Messung mit dem nachtrainierten Modell).

Die Risikoanalyse wurde in jeder Iteration nachgeführt:

- *Meilenstein 1:* sechs Risiken, bewertet auf einer Skala von 1 bis 3.
- *Meilenstein 2:* 21 Risiken. Die Skala wurde gemäss Rückmeldung zu MS1 auf 1 bis 4 erweitert, und die Massnahmen wurden nach Verhinderung und Schadensbegrenzung getrennt. Die Kamerakosten (R02) und die Audioortung (R06) wurden durch Entscheide ausgeschlossen (W = 0). Das Gewicht (R03) stieg auf die höchste Risikozahl 16.
- *Meilenstein 3:* drei neue Risiken aus dem Beinprüfstand und der Energieversorgung: Spannungsversorgung der Servos (R22), zu hohes Drehmoment im Beinmechanismus (R23, R = 16) und zu hohes Gewicht für die Antriebe (R24, R = 12). Die Bewertungen der übrigen Risiken sind gegenüber MS2 unverändert.

Die Massnahmen der Risikoanalyse sind in zwei Gruppen unterteilt: Massnahmen zum *Verhindern* senken die Eintrittswahrscheinlichkeit, Massnahmen zur *Schadensbegrenzung* verringern die Auswirkung, falls das Risiko trotzdem eintritt. Eintrittswahrscheinlichkeit (W) und Schadensausmass (A) werden auf einer Skala von 1 bis 4 bewertet (@tab-risiko-skala). Das Produkt ergibt die Risikozahl R = W × A (maximal 16). Die Einteilung in die Klassen gering, mittel und hoch folgt dem ALARP-Prinzip. Risiken, deren Eintritt durch einen Entscheid ausgeschlossen wurde, sind mit W = 0 erfasst.

// TODO: Bedeutung der Stufen 1–4 im Team definieren (im Excel nicht beschrieben) und Tabelle prüfen.
#figure(
  {
    set par(justify: false)
    set text(size: 9pt)
    table(
      columns: (auto, 1fr, 1fr),
      align: left + top,
      table.header([Wert], [Eintrittswahrscheinlichkeit (W)], [Schadensausmass (A)]),
      [1], [sehr gering], [gering – kaum Einfluss auf Termine, Kosten oder Funktion],
      [2], [gering – Eintritt möglich], [mittel – Mehraufwand, Ziele bleiben erreichbar],
      [3], [mittel – Eintritt wahrscheinlich], [hoch – Anforderung oder Meilenstein gefährdet],
      [4], [hoch – Eintritt sehr wahrscheinlich], [sehr hoch – Funktion im Wettbewerb nicht erfüllbar],
    )
  },
  caption: [Bewertungsskala der Risikoanalyse],
) <tab-risiko-skala>

#align(center)[
  #set text(size: 8.5pt)
  #grid(
    columns: 4,
    column-gutter: 1.4em,
    align: horizon,
    [#risikozahl(3, 4) #h(0.2em) 12–16: hoch],
    [#risikozahl(2, 3) #h(0.2em) 6–9: mittel],
    [#risikozahl(1, 2) #h(0.2em) 1–4: gering],
    [#risikozahl(none, none) #h(0.2em) nicht bewertet],
  )
]

Die erfassten Risiken sind in @tab-risikoanalyse aufgeführt. Seit Meilenstein 2 sind die Risiken zur Spannungsversorgung der Servos (R22), zum Drehmoment des Beinmechanismus (R23) und zum Gewicht gegenüber den Antrieben (R24) dazugekommen. R23 und R24 wurden mit dem Beinprüfstand untersucht (@kap-test-beinpruefstand).

// Querformat, Risikotabelle darf über mehrere Seiten umbrechen
#[
#set page(flipped: true)
#show figure.where(kind: table): set block(breakable: true)

#risiko-tabelle(
  [Risikoanalyse (Stand Meilenstein 3)],
  (
    nr: [R01], funktion: [Rechenplattform],
    name: [Raspberry-Pi 4 hat zu wenig Rechenleistung],
    text: [Der Raspberry Pi 4 hat zu wenig Leistung für die Software.],
    verhindern: ([Möglichst viel der Software bereits in PREN1 entwickeln, damit Tests auf dem Raspberry Pi gemacht werden können.],),
    begrenzen: (),
    w: 2, a: 3,
  ),
  (
    nr: [R02], funktion: [Objekterkennung],
    name: [Kamera ist zu teuer],
    text: [Die für die visuelle Erkennung benötigte Kamera erweist sich als zu teuer.],
    verhindern: ([Bereits nach möglichen Kameramodulen suchen und Tests durchführen.],),
    begrenzen: (),
    w: 0, a: 3,
  ),
  (
    nr: [R03], funktion: [Material und Design],
    name: [Gewicht überschritten],
    text: [Weil zu viele Motoren benötigt werden, wird das vorgegebene Maximalgewicht überschritten.],
    verhindern: ([Design nach Gewicht optimieren.],),
    begrenzen: ([Unwichtige Komponenten entfernen (z. B. Schwanz).],),
    w: 4, a: 4,
  ),
  (
    nr: [R04], funktion: [Audio-Erfassung],
    name: [Qualität des Mikrofons zu schlecht],
    text: [Die Audioqualität des Mikrofons erweist sich als zu schlecht, um die Sprachbefehle zuverlässig erkennen zu können. Noch unklar ist, wie laut es bei der Vorführung wird.],
    verhindern: ([Test der Spracherkennung in einer lärmigen Umgebung, zuerst mit dem Laptop-Mikrofon und später mit dem richtigen Mikrofon.], [Anderes Mikrofon organisieren.]),
    begrenzen: ([Die Zuschauer um Ruhe bitten und es nochmals versuchen.],),
    w: 2, a: 4,
  ),
  (
    nr: [R05], funktion: [Material und Design],
    name: [Gewinde bei 3D-gedruckten Teilen (Kunststoff)],
    text: [Gewinde im Kunststoff reissen aus oder passen nicht.],
    verhindern: ([Tests mit Gewinden im Kunststoff durchführen oder alternative Montagemethoden verwenden.],),
    begrenzen: ([Sekundenkleber und Klebeband.],),
    w: 2, a: 4,
  ),
  (
    nr: [R06], funktion: [Audio-Erfassung],
    name: [Audioortung],
    text: [Es ist nicht klar, ob sich der Roboter beim Befehl «Hier» zu der Person drehen muss, von der der Befehl kam. In diesem Fall müsste man die Person evtl. über ein Mikrofon-Array orten können.],
    verhindern: ([Abklären, ob die Person, die den Befehl gibt, direkt vor dem Roboter steht oder nicht. Falls nein, muss eine Lösung entwickelt werden.],),
    begrenzen: (),
    w: 0, a: 4,
  ),
  (
    nr: [R07], funktion: [Material und Design],
    name: [Ein Bauteil bricht],
    text: [Bei Tests oder an der Aufführung kommt es zu einem Versagen eines Bauteils.],
    verhindern: ([Hoch belastete Bauteile zweimal drucken bzw. herstellen.],),
    begrenzen: ([Sekundenkleber und Klebeband.],),
    w: 2, a: 4,
  ),
  (
    nr: [R08], funktion: [Objekterkennung],
    name: [Kamerabereich zu klein],
    text: [Der sichtbare Bereich der Kamera reicht nicht aus, um den Knochen in der Nähe noch zu erkennen.],
    verhindern: ([Kamerabereich testen, Antriebsmöglichkeiten für Kameraschwenk ausarbeiten. Eventuell eine separate Erkennung für die Nähe (Distanzsensoren Laser/Ultraschall).],),
    begrenzen: ([Im Navigationsalgorithmus stetig Position des Objekts schätzen und beim Verschwinden auf diesen Daten weiterarbeiten (Object-Permanence).],),
    w: 1, a: 4,
  ),
  (
    nr: [R09], funktion: [Energie-?versorgung],
    name: [Akkulaufzeit reicht nicht],
    text: [Die Akkulaufzeit reicht nicht für den ganzen Wettbewerb.],
    verhindern: ([Ausführliche Berechnungen.],),
    begrenzen: ([Akku überdimensionieren.],),
    w: 2, a: 4,
  ),
  (
    nr: [R10], funktion: [Projekt],
    name: [Person fällt aus],
    text: [Ein Teammitglied fällt aus und kann nicht mehr am Projekt weiterarbeiten.],
    verhindern: (),
    begrenzen: ([Aufgaben des ausfallenden Teammitglieds auf andere aufteilen.],),
    w: 1, a: 3,
  ),
  (
    nr: [R11], funktion: [Fortbewegung],
    name: [Boden zu glatt],
    text: [Der Boden ist zu glatt, die Räder drehen durch oder rutschen. Dadurch stimmen die Strecken in Programm und Realität nicht mehr überein.],
    verhindern: ([Vorgängig den Austragungsort definieren lassen und Tests durchführen. Kontaktflächen aus Materialien mit möglichst hohem Reibungskoeffizient zum Boden herstellen.],),
    begrenzen: ([Zusatzgewicht als «DownForce».],),
    w: 2, a: 4,
  ),
  (
    nr: [R12], funktion: [Kommunikations-?schnittstellen],
    name: [Störungen durch Abstrahlungen (Noise)],
    text: [Durch unvorteilhaftes Design können Befehle oder Informationen von Sensoren verfälscht werden.],
    verhindern: ([Kritische Schnittstellen / Sensorleitungen schirmen oder räumlich von Leistungselektronik trennen.],),
    begrenzen: ([In der Software anhand vergangener Werte abschätzen, ob Sensordaten realistisch sind, und gegebenenfalls mit einem Schätzwert rechnen oder auf das nächste Datenpaket warten.],),
    w: 2, a: 3,
  ),
  (
    nr: [R13], funktion: [Fortbewegung],
    name: [Nicht genug Drehmoment bzw. Kraft],
    text: [Durch falsches Auslegen der Motoren oder anderer Antriebe kann es sein, dass die Kraft bzw. das Drehmoment für die Aufgabe nicht ausreicht.],
    verhindern: ([Auftretende Kräfte und Drehmomente im Voraus berechnen und einen grosszügigen Sicherheitsfaktor einrechnen.],),
    begrenzen: ([Gewicht einsparen.],),
    w: 2, a: 4,
  ),
  (
    nr: [R14], funktion: [Material und Design],
    name: [Gesamtlösung überschreitet Masse],
    text: [Gewicht oder Abmessungen werden überschritten. Dies führt zu Punktabzügen.],
    verhindern: ([Masse bei der Entwicklung immer beachten. Innerhalb gegebener Limiten planen. Teilsysteme wenn möglich wägen und Gesamtgewicht abschätzen.],),
    begrenzen: ([Schwanz abschneiden.],),
    w: 1, a: 2,
  ),
  (
    nr: [R15], funktion: [Objekterkennung],
    name: [Kamera unzureichend],
    text: [Die Auflösung der Kamera ist unzureichend, um die nötige Präzision zu erreichen.],
    verhindern: ([Bessere Kamera kaufen, im Simulator ausführlich testen.],),
    begrenzen: ([Teurere Kamera kaufen.],),
    w: 2, a: 4,
  ),
  (
    nr: [R16], funktion: [Kommunikations-?schnittstellen],
    name: [Kommunikation Embedded PC & MCU],
    text: [Die Schnittstelle funktioniert nicht oder verursacht Fehler.],
    verhindern: ([ACK und NACK implementieren, Verbindung testen.],),
    begrenzen: (),
    w: 1, a: 3,
  ),
  (
    nr: [R17], funktion: [Objekterkennung],
    name: [False Positives Objekt- und Audioerkennung],
    text: [Der Roboter erkennt fälschlicherweise einen Knochen, eine Geste oder einen Sprachbefehl. Dadurch kann eine unbeabsichtigte Aktion ausgelöst werden.],
    verhindern: ([Erkennungen über mehrere Kamerabilder bestätigen und Sprachbefehle müssen akustisch alleinstehen.],),
    begrenzen: (),
    w: 2, a: 3,
  ),
  (
    nr: [R18], funktion: [Objekterkennung],
    name: [False Negatives Objekt- und Audioerkennung],
    text: [Ein vorhandener Knochen, eine Geste oder ein Sprachbefehl wird nicht erkannt. Dadurch führt der Roboter die gewünschte Aktion nicht aus.],
    verhindern: ([Konfidenzgrenzwerte optimieren und die Bildgrösse bei der Verarbeitung gross halten.],),
    begrenzen: ([Warten auf nächsten Befehl/Wiederholung.],),
    w: 3, a: 2,
  ),
  (
    nr: [R19], funktion: [Rechenplattform],
    name: [CPU-Überlastung],
    text: [Die gleichzeitige Ausführung von Objekt-, Gesten- und Spracherkennung überlastet den Prozessor. Dadurch entstehen Verzögerungen oder Funktionsausfälle.],
    verhindern: ([Raspberry Pi 5 einsetzen, Prozesse priorisieren und Parallelbetrieb testen.],),
    begrenzen: ([Bildauflösung oder Bildverarbeitungsfrequenz reduzieren und weniger wichtige Prozesse pausieren.],),
    w: 3, a: 4,
  ),
  (
    nr: [R20], funktion: [Projekt],
    name: [Budgetüberschreitung],
    text: [Wenn in allen Teilbereichen auf hochwertige Komponenten gesetzt wird, summieren sich die Kosten. Das Budget wird gesprengt.],
    verhindern: ([Grobe Budgetplanung vor Nutzwertanalyse.],),
    begrenzen: ([Vor Bestellen auf billigere Komponenten umrüsten.],),
    w: 4, a: 3,
  ),
  (
    nr: [R21], funktion: [Navigation],
    name: [Navigationsprobleme],
    text: [Roboter kommt aus dem Spielfeld hinaus während der Suche/Rückkehr.],
    verhindern: ([Viele Tests im Simulator und wenn möglich auch real.],),
    begrenzen: ([Bei geringer Überschreitung den Punkteabzug hinnehmen.],),
    w: 1, a: 2,
  ),
  (
    nr: [R22], funktion: [Energie-?versorgung],
    name: [Spannungsversorgung Servomotoren],
    text: [Der selbst entwickelte Buck-Converter funktioniert nicht.],
    verhindern: ([PCB früh entwerfen, bestellen und testen. Von Fachkräften beurteilen lassen.],),
    begrenzen: ([Fertiges Modul kaufen.],),
    w: 1, a: 3,
  ),
  (
    nr: [R23], funktion: [Fortbewegung],
    name: [Beinmechanismus braucht zu viel Drehmoment],
    text: [Das Hubbein (Ascento-Prinzip) braucht beim Aufstehen viel Moment am Servo: bis 3.2 Nm bei einer Auslegungslast von 30.9 N pro Bein, der Servo 946R hält nur 1.52 Nm (7.2 V). Am Prüfstand hob der Servo nur den Schienenwiderstand von 9.8–13.7 N, kein Zusatzgewicht (@kap-test-beinpruefstand).],
    verhindern: ([Moment mit NX-Bewegungssimulation rechnen und am Prüfstand messen. Beine verkleinern (70 % = 30 % weniger Moment), Gewicht reduzieren, Untersetzung 1:2 oder Feder als Unterstützung prüfen.],),
    begrenzen: ([Stärkeren Servo einsetzen oder Untersetzung bzw. Feder nachrüsten. Beine nur teilweise einfahren.],),
    w: 4, a: 4,
  ),
  (
    nr: [R24], funktion: [Material und Design],
    name: [Roboter wird zu schwer für die Antriebe],
    text: [Mit Akku, sechs Servos, zwei Fahrmotoren, Elektronik und Druckteilen wird der Roboter schwerer als geplant. Die Beinservos können ihn dann nicht mehr anheben und die Fahrmotoren nicht mehr zuverlässig antreiben.],
    verhindern: ([Gewicht frühzeitig abschätzen (Abschätzung Gewicht: ca. 1.5 kg) und die Antriebe mit Sicherheit 2 auf 3 kg auslegen (7.4 N pro Bein). Gewicht im Design laufend nachführen, Druckteile mit wenig Füllung drucken.],),
    begrenzen: ([Gewicht reduzieren (Füllgrad, unwichtige Teile wie Schwanz weglassen), stärkere Motoren oder Untersetzung einsetzen.],),
    w: 3, a: 4,
  ),
) <tab-risikoanalyse>
]

== Projektsupport <kap-projektsupport>

// Neu geschrieben (Claude, 04.12.2026) auf Basis des Teams-Ordners und der Repositories.
// TODO: Team entscheiden, ob und wie der Einsatz von KI-Werkzeugen (z. B. für Code und Dokumentation) hier offengelegt wird.

@tab-projektsupport zeigt die Werkzeuge, mit denen das Team arbeitet.

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, 1fr),
      align: left + top,
      table.header([Werkzeug], [Verwendung]),
      [Microsoft Teams, SharePoint/OneDrive], [Kommunikation, gemeinsame Ablage aller Unterlagen (Recherchen, Konzepte, Datenblätter, Protokolle, Abgaben)],
      [Excel], [Projektplan, Sprintplanung mit Soll-Ist, Budget, Komponentenwahl, Gewichtsabschätzung, Risikoanalyse],
      [GitHub «pren-docs»], [Berichte in Typst. Pro Pull Request wird automatisch ein Entwurf als PDF erstellt, pro Abgabe ein versioniertes Release. Eine wöchentliche Prüfung meldet nicht mehr erreichbare Quellen.],
      [GitHub «pren-software»], [Software des Roboters (dog-core) und Simulator, mit automatischen Tests und Dokumentation (MkDocs), Entscheide als Architecture Decision Records],
      [Siemens NX], [CAD-Modelle und Bewegungssimulation des Beins (@kap-test-bein-erwartung)],
      [KiCad], [Schema und PCB des 7.2-V-Wandlers],
      [Visual Studio Code (VS Code)], [Entwicklungsumgebung zum Erstellen und Debuggen des Mikrocontroller-Codes (Raspberry Pi Pico 2)],
      [Pico SDK (C)], [Firmware und Testprogramme für den Raspberry Pi Pico 2],
      [draw.io], [Blockschaltbilder und Pinbelegung],
    )
  },
  caption: [Werkzeuge und Projektsupport],
) <tab-projektsupport>
