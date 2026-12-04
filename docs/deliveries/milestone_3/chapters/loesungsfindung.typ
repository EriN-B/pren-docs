// ─────────────────────────────────────────────────────────────
//  Kapitel: Lösungsfindung und Bewertung
//  Wird in «doc.typ» per #include eingebunden.
//  (Input 10: ca. 7 Seiten, 15 %)
//  Übernommen aus Meilenstein 2:
//    «loesungsprinzipien.typ» (Vorgehen, morphologischer Kasten)
//    «loesungsvarianten.typ» (Übersicht und Varianten 1–3; die gemeinsame Basis steht
//      im Lösungskonzept, @kap-loesungskonzept)
//    «loesungskombination.typ» (paarweiser Vergleich, Nutzwertanalyse, Ergebnis)
//  Überschriften um eine Ebene verschoben, Querverweise angepasst.
// ─────────────────────────────────────────────────────────────

// ── Hilfsfunktionen ──────────────────────────────────────────

// Unnummerierte Zwischenüberschrift innerhalb eines Unterkapitels (nicht im Inhaltsverzeichnis).
#let thema(titel) = {
  show heading: it => block(above: 1.3em, below: 0.6em, sticky: true, {
    set text(size: 10pt, weight: "semibold", fill: rgb("#1f2937"))
    box(width: 3pt, height: 0.85em, baseline: 0.1em, fill: rgb("#1f2937").lighten(30%))
    h(0.5em)
    it.body
  })
  heading(level: 5, numbering: none, outlined: false, bookmarked: false, titel)
}

// Vorteile / Risiken als Box mit zwei farbigen Spalten
#let farbe-vorteil = rgb("#15803d")
#let farbe-risiko = rgb("#b45309")
#let vor-risiko(vorteile, risiken) = {
  let spalte(titel, symbol, farbe, punkte) = {
    block(below: 0.5em, text(size: 8.5pt, weight: "bold", fill: farbe, tracking: 0.04em, upper(titel)))
    if punkte.len() == 0 {
      text(size: 9pt, fill: luma(130), style: "italic")[keine erfasst]
    } else {
      set text(size: 9pt)
      set par(justify: false, leading: 0.55em)
      list(
        marker: text(fill: farbe, weight: "bold", symbol),
        spacing: 0.55em, indent: 0pt, body-indent: 0.5em,
        ..punkte,
      )
    }
  }
  block(
    breakable: false, width: 100%, above: 0.9em, below: 1.3em,
    inset: (x: 10pt, y: 9pt), radius: 3pt,
    fill: luma(248), stroke: 0.5pt + luma(220),
    grid(
      columns: (1fr, 1fr), column-gutter: 14pt,
      grid.vline(x: 1, stroke: 0.5pt + luma(215), position: start),
      spalte("Vorteile", "+", farbe-vorteil, vorteile),
      pad(left: 4pt, spalte("Risiken", "–", farbe-risiko, risiken)),
    ),
  )
}

// Variantenfarben wie in morphologischer_kasten.typ
#let farbe-schnell = rgb("#D64545")
#let farbe-stabil = rgb("#E8971C")
#let farbe-spass = rgb("#2B3A55")

#let chip(farbe, n) = box(baseline: 20%, circle(radius: 5pt, fill: farbe, inset: 0pt,
  align(center + horizon, text(size: 6.5pt, fill: white, weight: "bold", str(n)))))

// Legende der Variantenfarben in den Kasten-Grafiken
#let varianten-legende = {
  set text(size: 8.5pt)
  align(center, grid(
    columns: 4, column-gutter: 1.6em, align: horizon,
    [#chip(farbe-schnell, 1) #h(0.2em) Schnell],
    [#chip(farbe-stabil, 2) #h(0.2em) Stabiles System],
    [#chip(farbe-spass, 3) #h(0.2em) Spass],
    text(fill: luma(120))[grau = nicht gewählt],
  ))
}

// Steckbrief am Anfang jeder Variante: Leitidee + Kernmerkmale
#let steckbrief(farbe, n, leitidee, merkmale) = block(
  width: 100%, inset: (x: 10pt, y: 8pt), radius: 3pt, breakable: false,
  fill: farbe.lighten(90%), stroke: (left: 3pt + farbe),
  above: 0.6em, below: 1.2em,
)[
  #chip(farbe, n) #h(0.3em) #emph(leitidee)
  #v(0.2em)
  #set text(size: 9pt)
  #grid(columns: (auto, 1fr), column-gutter: 10pt, row-gutter: 4pt,
    ..merkmale.map(((k, v)) => ([*#k*], v)).flatten())
]

// Ebene 4 nicht nummeriert und nicht im Inhaltsverzeichnis
#show heading.where(level: 4): set heading(numbering: none, outlined: false)

// ─────────────────────────────────────────────────────────────

= Lösungsfindung und Bewertung <kap-loesungsfindung>

== Vorgehen <kap-vorgehen>

Die Lösungsfindung orientiert sich am systematischen Vorgehen nach Pahl/Beitz @pahl-beitz: Ausgehend von der Funktionszerlegung (@kap-funktionen) wurden für jede Teilfunktion Lösungsprinzipien recherchiert und bewertet (@kap-technologierecherche). Die Lösungsprinzipien werden im morphologischen Kasten gegenübergestellt (@kap-morph-kasten). Durch Kombination je einer Ausprägung pro Parameter entstehen drei Lösungsvarianten (@kap-loesungsvarianten), die mit einem paarweisen Vergleich und einer Nutzwertanalyse bewertet werden (@kap-bewertung).

// TODO: Prüfen, ob die Parameter des Kastens 1:1 der Funktionszerlegung entsprechen
//       (12 Funktionsbereiche; Kasten: 17 Parameter in 5 Bereichen). Abweichungen begründen.

== Morphologischer Kasten <kap-morph-kasten>

Der morphologische Kasten umfasst 17 Parameter in den fünf Bereichen Mechanik, Elektronik, Wahrnehmung, Reaktion und Simulation (@fig-morph-kasten). Für jeden Parameter sind die Ausprägungen aus der Technologierecherche aufgeführt. Die farbigen Markierungen zeigen, welche Ausprägung in welcher Lösungsvariante gewählt wurde.

// Eigene Seite mit schmalen Rändern, damit der Kasten möglichst gross dargestellt wird
#[
  #set page(margin: (x: 1.5cm, top: 2.6cm, bottom: 2.2cm))
  #pagebreak(weak: true)
  #figure(
    {
      image("../assets/morphologischer-kasten.png", width: 100%)
      v(0.4em)
      varianten-legende
    },
    caption: [Morphologischer Kasten mit den drei Lösungsvarianten],
  ) <fig-morph-kasten>
]

== Lösungsvarianten <kap-loesungsvarianten>

Aus dem morphologischen Kasten (@fig-morph-kasten) wurden drei Lösungsvarianten mit unterschiedlicher Zielsetzung kombiniert: «Schnell» (leicht und einfach), «Stabiles System» (robust und sicher) und «Spass» (ausdrucksstark). Viele Parameter sind in allen drei Varianten gleich gewählt, weil sich in der Evaluation eine Ausprägung klar durchgesetzt hat.

Die Lösungsprinzipien, die alle Varianten teilen (gemeinsame Basis), sind im Lösungskonzept beschrieben (@kap-loesungskonzept), da sie unverändert in das gewählte Konzept übernommen werden. Die Abschnitte @kap-variante-schnell bis @kap-variante-spass beschreiben je Variante nur die Unterschiede in Mechanik, Elektronik, Reaktion und Simulation. @tab-varianten-uebersicht fasst diese Unterschiede zusammen.

=== Übersicht <kap-varianten-uebersicht>

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, 1fr, 1fr, 1fr),
      align: left + horizon,
      table.header(
        [Parameter],
        [#chip(farbe-schnell, 1) Schnell],
        [#chip(farbe-stabil, 2) Stabiles System],
        [#chip(farbe-spass, 3) Spass],
      ),
      table.cell(colspan: 4, fill: luma(235))[*Mechanik*],
      [Beindesign], [Knickbeine (@fig-skizze-schnell)], [Teleskopbeine (@fig-skizze-stabil)], [Knickbeine (@fig-skizze-spass)],
      [Antrieb Beine], [DC-Motor mit Endlagenschaltern], [Linearaktuator], [Servomotor],
      [Antrieb Räder], [DC-Motor ohne Encoder], [DC-Motor mit Encoder], [DC-Motor mit Encoder],
      table.cell(colspan: 4, fill: luma(235))[*Elektronik*],
      [Akku], [LiPo], [LiPo oder LiFePO4 + USV-HAT], [LiFePO4],
      [Akkuüberwachung], [Spannungsmessung (ADC)], [–], [Strommessung (z. B. INA228)],
      table.cell(colspan: 4, fill: luma(235))[*Reaktion*],
      [Ausgabeelemente], [Lautsprecher], [Lautsprecher], [Lautsprecher, LED-Augen],
      [Bewegung], [keine], [Schwanz], [Schwanz, neigbarer Kopf],
      table.cell(colspan: 4, fill: luma(235))[*Simulation*],
      [Visualisierung], [im Simulator], [im Simulator], [im Simulator + Rerun],
    )
  },
  caption: [Unterschiede der drei Lösungsvarianten],
) <tab-varianten-uebersicht>

@tab-varianten-uebersicht zeigt, dass sich die drei Varianten auf acht Parameter konzentrieren — insbesondere auf Beinmechanik, Antrieb, Energieversorgung und emotionale Rückmeldung —, während die übrige Systemarchitektur identisch bleibt (@fig-morph-kasten). Dadurch lassen sich die Varianten in der Nutzwertanalyse (@kap-bewertung) gezielt anhand ihrer echten Differenzierungsmerkmale vergleichen.
// TODO: Akkuüberwachung «Stabiles System» im Word nicht beschrieben – ergänzen oder Zeile anpassen.

=== Variante 1 «Schnell» <kap-variante-schnell>

#steckbrief(farbe-schnell, 1, [Leicht und einfach: möglichst wenig Gewicht und Komponenten, damit der Roboter schnell am Ziel ist.], (
  ([Mechanik], [Knickbeine, DC-Motoren ohne Encoder, Endlagenschalter]),
  ([Elektronik], [LiPo-Akku, Spannungsüberwachung per ADC]),
  ([Reaktion], [nur Lautsprecher, keine Bewegungen]),
))

Bei dieser Variante lag der Fokus bewusst auf der Geschwindigkeit. Die übrigen Teilbereiche, etwa die Rückmeldung der Antriebe für die Navigation oder die Reaktionen, wurden dafür vernachlässigt.

Die Anordnung der Komponenten ist in @fig-skizze-schnell dargestellt.

#figure(
  image("../assets/skizze-variante-schnell.jpg", width: 100%),
  caption: [Prinzipskizze Variante 1 «Schnell»],
) <fig-skizze-schnell>

==== Mechanik <kap-schnell-mechanik>

#thema[Design]
Die Beingeometrie entspricht Design C (Knickbeine, siehe @fig-skizze-schnell). Um Gewicht zu sparen, wird der Rumpf möglichst leicht und kompakt gebaut. So braucht es weniger starke Motoren für den Mechanismus am Bein. Mit diesem Mechanismus können die verschiedenen Positionen schnell verstellt werden.

#thema[Antrieb]
Für die Antriebe sind bei dieser Variante einfache DC-Motoren ohne Encoder vorgesehen, die sowohl die Beine als auch die Räder antreiben. Damit der Roboter erkennt, wann die Beine komplett ein- oder ausgefahren sind, werden zusätzlich Endlagenschalter verbaut. Diese Lösung ist etwas günstiger als die anderen Varianten. Sie hat aber den Nachteil, dass die Beine nicht exakt angesteuert werden können, was mögliche Kunststücke einschränkt, und dass die gefahrene Distanz nur abgeschätzt werden kann, was die Navigation erschwert.
#vor-risiko(
  ([Geringes Gewicht und tiefe Kosten durch einfache DC-Motoren], [Schnelles Verstellen der Beinpositionen]),
  ([Keine exakte Winkelsteuerung der Beine (schränkt Kunststücke ein)], [Fehlende Rad-Encoder erschweren die Odometrie und Rückkehr ins Startfeld]),
)
// Geklärt (Team, 04.12.2026): Bei «Schnell» lag der Fokus auf der Geschwindigkeit, die Odometrie ohne Encoder
// wurde bewusst nicht weiter ausgearbeitet (siehe Einleitung der Variante).

==== Elektronik <kap-schnell-elektronik>

#thema[Energie]
Für die Energieversorgung kommt ein LiPo-Akku zum Einsatz, welcher die Steuerung sowie die Peripherie mit Strom versorgt. Die Versorgung soll dabei in Peripherie und Steuerung getrennt werden, damit bei Betätigung des Hauptschalters nur die Versorgung zur Peripherie getrennt wird und Störungen durch Aktoren die Versorgung der Steuerung nicht beeinflussen. Verschiedene Spannungspegel für Motoren, Sensoren oder Steuerung werden mit DC/DC-Konvertern realisiert.

Die Spannungsüberwachung mittels ADC am Mikrocontroller erkennt den Akkuzustand sowie den Zustand des Hauptschalters und kann dies dem Raspberry Pi signalisieren. Einzelne Zellen mit einer Nennspannung von 3.7 V können in Serie geschaltet werden, um eine höhere Spannung für das Ansteuern von Motoren zu erreichen.
#vor-risiko(
  ([Hohe Energiedichte führt zu geringem Gewicht], [Flexible Formgebung (Pouch-Zellen)]),
  ([Spannung bricht bei Stromspitzen ein], [Brandgefahr von LiPo-Akkus], [Trennung der Spannungsversorgung von Steuerung und Peripherie (Störungen)]),
)

==== Reaktion <kap-schnell-reaktion>

#thema[Ausgabeelemente]
Ein Lautsprecher dient als einziges Ausgabeelement für Emotionen des Roboterhundes. Mit einem geeigneten Verstärker und einem kleinen Lautsprecher können vom Raspberry Pi aus direkt Audiosignale ausgegeben werden.
#vor-risiko(
  ([Einfache Implementierung], [Quittierung ist schnell erkennbar]),
  ([Steuerung des Audiosignals abhängig vom Raspberry Pi],),
)

#thema[Verhalten und Bewegung]
Um den Roboter möglichst schnell an sein Ziel zu bringen, ist jedes zusätzliche Gewicht hinderlich, weshalb bei dieser Variante gänzlich auf Bewegungen als Reaktion verzichtet wird.
#vor-risiko(
  ([Kein Implementierungsaufwand], [Gewichtseinsparung]),
  ([Keine Kopfbewegung, Kamerabereich zu klein],),
)

==== Simulation <kap-schnell-simulation>

Simulator und Ablauflogik entsprechen der gemeinsamen Basis (@kap-basis-simulation). Auf Rerun wird verzichtet; die Visualisierung erfolgt nur im Simulator.


#pagebreak()
=== Variante 2 «Stabiles System» <kap-variante-stabil>

#steckbrief(farbe-stabil, 2, [Robust und sicher: bewährte Fertigkomponenten und eine abgesicherte Energieversorgung.], (
  ([Mechanik], [Teleskopbeine mit Linearaktuatoren, DC-Motoren mit Encoder]),
  ([Elektronik], [LiPo- oder LiFePO4-Akku, USV-HAT für den Raspberry Pi]),
  ([Reaktion], [Lautsprecher, wedelnder Schwanz]),
))

Die Anordnung der Komponenten ist in @fig-skizze-stabil dargestellt.

#figure(
  image("../assets/skizze-variante-stabil.jpg", width: 100%),
  caption: [Prinzipskizze Variante 2 «Stabiles System»],
) <fig-skizze-stabil>

==== Mechanik <kap-stabil-mechanik>

#thema[Design]
Die Beine sind als gerade Teleskopbeine ausgeführt (Skizze A, siehe @fig-skizze-stabil). Jedes Bein besteht aus einem Führungsrohr am Rumpf und einem darin gleitenden Innenteil, an dessen Ende das Rad sitzt. Ein Linearantrieb im Bein fährt das Innenteil ein und aus und verändert so die Beinlänge. Werden nur die Hinterbeine eingefahren, senkt sich das Heck und der Hund sitzt («Sitz»); werden alle Beine eingefahren, liegt er («Platz»). Da sich das Rad senkrecht unter der Hüfte bewegt, bleibt die Standfläche in jeder Stellung gleich und der Roboter steht stabil.

#thema[Antrieb]
Für den Antrieb der Räder ist ein DC-Motor mit Encoder vorgesehen. Der Encoder meldet zurück, wie weit sich die Räder gedreht haben, und erleichtert damit die Navigation. Da die Beine linear bewegt werden, kommen Linearaktuatoren zum Einsatz. Die Umwandlung der Drehbewegung in eine Translation findet bereits im Aktuator statt und muss daher nicht mit einem selbst konstruierten Mechanismus gelöst werden. Der Mechanismus im Aktuator ist zudem deutlich kompakter als eine selbst entwickelte Alternative, da das Team in der Fertigung und der Materialwahl eingeschränkt ist.
#vor-risiko(
  ([Konstante Standfläche und hohe Standsicherheit in allen Positionen], [Fertige Linearaktuatoren sparen eigene Kinematik-Entwicklung], [Rad-Encoder ermöglichen zuverlässige Odometrie]),
  ([Linearaktuatoren sind vergleichsweise schwer, langsam und teuer], [Geringere Bewegungsfreiheit für ausdrucksstarke Kunststücke]),
)

==== Elektronik <kap-stabil-elektronik>

#thema[Energie]
Für die Energieversorgung wird bei dieser Variante eine Kombination aus LiPo- oder LiFePO4-Akku mit einem USV-HAT für den Raspberry Pi verwendet. Dies garantiert eine vom Hauptakku unabhängige Versorgung des Raspberry Pi. Der zusätzliche Akku des USV-HATs puffert eine unterbrochene Versorgung des Raspberry Pi, bis er sauber heruntergefahren wurde.
#vor-risiko(
  ([Fix fertig erhältlich, kein Produktionsaufwand],),
  ([Hoher Preis],),
)

==== Reaktion <kap-stabil-reaktion>

// Teamentscheid 29.10.2026: Lautsprecher ist in allen Varianten Pflicht. Loesungsvarianten.docx
// sieht hier weiterhin einen Piezo-Buzzer am Mikrocontroller vor – Word nachführen.
#thema[Ausgabeelemente]
Um eine möglichst fehlerfreie emotionale Reaktion zu zeigen, wird bei dieser Variante auf aufwändige Ausgabeelemente verzichtet. Ein Lautsprecher mit geeignetem Verstärker, welcher vom Raspberry Pi angesteuert wird, erfüllt das akustische Feedback, wenn die Suchfunktion beendet wurde.
#vor-risiko(
  ([Wenige Komponenten, welche angesteuert werden müssen], [Quittierung ist schnell erkennbar]),
  ([Steuerung des Audiosignals abhängig vom Raspberry Pi],),
)

#thema[Verhalten und Bewegung]
Als einziges emotionales Feedback dient ein wedelnder Schwanz, welcher von einem Servomotor hin und her bewegt wird.
#vor-risiko(
  ([Nur ein Servomotor, einfache Mechanik],),
  ([Wenig emotionales Feedback], [Keine Kopfbewegung, Kamerabereich zu klein]),
)

==== Simulation <kap-stabil-simulation>

Simulator und Ablauflogik entsprechen der gemeinsamen Basis (@kap-basis-simulation). Auf Rerun wird verzichtet; die Visualisierung erfolgt nur im Simulator.


#pagebreak()
=== Variante 3 «Spass» <kap-variante-spass>

#steckbrief(farbe-spass, 3, [Ausdrucksstark: präzise Beinbewegungen und viele Reaktionen, damit der Roboter möglichst lebendig wirkt.], (
  ([Mechanik], [Knickbeine mit Servomotoren, DC-Motoren mit Encoder]),
  ([Elektronik], [LiFePO4-Akku, Strommessung (z. B. INA228)]),
  ([Reaktion], [Lautsprecher, LED-Augen, wedelnder Schwanz, neigbarer Kopf]),
))

Die Anordnung der Komponenten ist in @fig-skizze-spass dargestellt.

#figure(
  image("../assets/skizze-variante-spass.jpg", width: 100%),
  caption: [Prinzipskizze Variante 3 «Spass»],
) <fig-skizze-spass>

==== Mechanik <kap-spass-mechanik>

#thema[Design]
Die Beingeometrie entspricht Design C (Knickbeine, siehe @fig-skizze-spass). Um Gewicht zu sparen, wird der Rumpf möglichst leicht und kompakt gebaut. So braucht es weniger starke Motoren für den Mechanismus am Bein. Mit diesem Mechanismus können die verschiedenen Positionen schnell verstellt werden.

#thema[Antrieb]
Die Räder werden wie bei Variante 2 mit DC-Motoren mit Encoder angetrieben. Bei den Beinen werden jedoch Servomotoren eingesetzt. Der Vorteil gegenüber den DC-Motoren aus Variante 1 besteht darin, dass der Winkel der Beine genau angesteuert werden kann. Das ermöglicht flüssigere Bewegungen und dadurch mehr Möglichkeiten bei der Wahl des Kunststücks.
#vor-risiko(
  ([Exakte Winkelsteuerung der Beine über Servos für flüssige Bewegungen und Kunststücke], [Rad-Encoder ermöglichen präzise Odometrie], [Leichter, kompakter Aufbau]),
  ([Hohe Drehmomentanforderung an die Beinservos beim Aufstehen (@kap-test-beinpruefstand)], [Eigenkonstruktion der Viergelenk-Kinematik erfordert sorgfältige Fertigung und Prüfung]),
)

==== Elektronik <kap-spass-elektronik>

#thema[Energie]
Für die Energieversorgung kommt ein LiFePO4-Akku zum Einsatz, welcher die Steuerung sowie die Peripherie mit Strom versorgt. Die Versorgung soll dabei in Peripherie und Steuerung getrennt werden, damit bei Betätigung des Hauptschalters nur die Versorgung zur Peripherie getrennt wird und Störungen durch Aktoren die Versorgung der Steuerung nicht beeinflussen. Verschiedene Spannungspegel für Motoren, Sensoren oder Steuerung werden mit DC/DC-Konvertern realisiert.

Die Überwachung des Ladezustands erfolgt über ein Strommessmodul (z. B. INA228), welches über einen Shuntwiderstand den Ausgangsstrom des Akkus misst und aus den Messwerten die Ladung des Akkus berechnet. Über eine I²C-Schnittstelle werden diese Messdaten digital an den Pico oder direkt an den Raspberry Pi übermittelt. Einzelne Zellen mit einer Nennspannung von 3.2 V können in Serie geschaltet werden, um eine höhere Spannung für das Ansteuern von Motoren zu erreichen.
#vor-risiko(
  ([Spannung bricht unter Last kaum zusammen], [Integriertes Batteriemanagementsystem (BMS) schützt vor Kurzschluss, Überspannung und Unterspannung]),
  ([Hohes Gewicht (viele Aktoren erfordern grössere Kapazität)], [Präzise Messung des Stromes erforderlich], [Teuer], [Trennung der Spannungsversorgung von Steuerung und Peripherie (Störungen)]),
)

==== Reaktion <kap-spass-reaktion>

#thema[Ausgabeelemente]
Eine Kombination aus LED-Matrix und einem Lautsprecher soll die Emotion des Roboterhundes bestmöglich wiedergeben. Dabei werden LED-Matrizen als Augen des Hundes verwendet, welche einzeln adressierbar über den Mikrocontroller gesteuert werden können. Mit einem geeigneten Verstärker und einem kleinen Lautsprecher können vom Raspberry Pi aus direkt Audiosignale ausgegeben werden.
#vor-risiko(
  ([Emotionen werden gut dargestellt],),
  ([LEDs haben unter Umständen einen hohen Strombedarf ohne Helligkeitsbegrenzung], [LED-Helligkeit stört die Kamera], [Viele Aktoren, begrenzte Mikrocontroller-Pins]),
)

#thema[Verhalten und Bewegung]
Für weiteres emotionales Feedback sorgen ein wedelnder Schwanz, welcher von einem Servomotor hin und her bewegt wird, sowie ein neigbarer Kopf. Der neigbare Kopf stellt zudem sicher, dass das Kamerabild über den Neigungswinkel verändert werden kann.
#vor-risiko(
  ([Kameraausrichtung lässt sich steuern], [Emotionen werden gut dargestellt]),
  ([Viele Aktoren, begrenzte Mikrocontroller-Pins], [Stabilität des Kopfs muss für die Kamera gewährleistet sein]),
)

==== Simulation und Visualisierung <kap-spass-simulation>

Zusätzlich zur gemeinsamen Basis (@kap-basis-simulation) sieht die Variante «Spass» Rerun für die nachträgliche Visualisierung und Wiedergabe von Läufen vor. Rerun kann das Kamerabild mit den erkannten Bounding Boxes und Hand-Landmarks, die erkannten Sprachbefehle, die Zustände, die Position und die Fahrbefehle auf einer gemeinsamen Zeitachse aufzeichnen, sodass ein Lauf im Nachhinein Schritt für Schritt analysiert werden kann. Da Simulator und Roboter dieselben Daten aufzeichnen, lassen sich auch Läufe des echten Roboters im selben Viewer anschauen (Aufzeichnung auf dem Raspberry Pi, Auswertung auf dem Laptop). Im Rahmen von Meilenstein 3 erfolgt die Live-Visualisierung direkt im Simulator (@kap-simulator); die Aufzeichnung und Wiedergabe mit Rerun wird erst in PREN2 umgesetzt.
#vor-risiko(
  ([Läufe von Roboter und Simulator inkl. Kamerabild abspielbar und analysierbar (Anforderung 6.03)],),
  ([Aufzeichnung (insbesondere des Kamerabilds) belastet den Raspberry Pi 4 zusätzlich], [Zusätzliche Abhängigkeit und Einarbeitung in Rerun], [Rerun dient nur zur Anzeige, Bedienelemente müssen im eigenen Simulator umgesetzt werden], [Aufzeichnungen enthalten Bild und Ton von Personen (Datenschutz)]),
)

#pagebreak()
// ── Bewertung (aus «loesungskombination.typ») ────────────────
// Werte 1:1 aus Paarweiser-Vergleich-Nutzwertanalyse_alle_Unterkategorien.xlsx – bei Änderungen dort hier nachführen.

== Bewertung und Auswahl der Lösungskombination <kap-bewertung>

Zur Auswahl der optimalen Lösungskombination wurde eine Nutzwertanalyse durchgeführt. Als Kriterien dienen die 13 Parameter des morphologischen Kastens, von der Fortbewegung bis zum Simulator. Da sie unterschiedlich viel zum Erfolg beitragen, wurden sie zuerst mit einem paarweisen Vergleich gewichtet (@kap-paarweiser-vergleich) und danach pro Variante bewertet (@kap-nutzwertanalyse).

// TODO: Kasten hat 17 Parameter (mit Unterparametern, z. B. Antrieb Räder/Beine, Objekterkennung
//       Hardware/Software), die Nutzwertanalyse 13 Kriterien. Zuordnung kurz erklären; «Objekterkennung»
//       heisst in der NWA «Visuelle Erfassung», Gestenerkennung fehlt als eigenes Kriterium.

=== Paarweiser Vergleich <kap-paarweiser-vergleich>

Im paarweisen Vergleich wurde jedes Kriterium mit jedem anderen verglichen (2 = wichtiger, 1 = gleich wichtig, 0 = weniger wichtig). Massgebend war die Frage, welches der beiden Kriterien stärker zum Erfolg im Wettbewerb beiträgt. Die Zeilensumme ergibt die Gewichtung (@tab-paarweiser-vergleich).

#[
  #figure(
    {
      set text(size: 7.5pt)
      set par(justify: false)
      table(
        columns: (auto, 3.4cm) + (1fr,) * 13 + (auto, auto),
        inset: (x: 2.5pt, y: 4pt),
        align: (x, _) => if x == 1 { left + horizon } else { center + horizon },
        table.header([], [Kriterium], [Fb], [De], [An], [En], [Re], [St], [Ko], [Na], [VE], [AE], [Sp], [RE], [Si], [Σ], [%]),
      [Fb], [Fortbewegung], table.cell(fill: luma(235))[], [2], [1], [0], [1], [1], [0], [1], [1], [1], [1], [2], [1], [12], [7.7],
      [De], [Design], [0], table.cell(fill: luma(235))[], [0], [0], [0], [0], [0], [0], [0], [0], [0], [1], [0], [1], [0.6],
      [An], [Antriebskonzepte], [1], [2], table.cell(fill: luma(235))[], [0], [1], [1], [1], [1], [2], [1], [1], [2], [1], [14], [9.0],
      [En], [Energie], [2], [2], [2], table.cell(fill: luma(235))[], [2], [2], [2], [2], [2], [2], [2], [2], [2], [24], [15.4],
      [Re], [Rechenplattform], [1], [2], [1], [0], table.cell(fill: luma(235))[], [1], [1], [2], [1], [1], [1], [2], [2], [15], [9.6],
      [St], [Steuerung], [1], [2], [1], [0], [1], table.cell(fill: luma(235))[], [1], [1], [1], [1], [1], [2], [1], [13], [8.3],
      [Ko], [Schnittstelle / Kommunikation], [2], [2], [1], [0], [1], [1], table.cell(fill: luma(235))[], [2], [2], [2], [2], [2], [2], [19], [12.2],
      [Na], [Navigation], [1], [2], [1], [0], [0], [1], [0], table.cell(fill: luma(235))[], [1], [1], [1], [2], [2], [12], [7.7],
      [VE], [Visuelle Erfassung], [1], [2], [0], [0], [1], [1], [0], [1], table.cell(fill: luma(235))[], [1], [1], [2], [1], [11], [7.1],
      [AE], [Audioerfassung], [1], [2], [1], [0], [1], [1], [0], [1], [1], table.cell(fill: luma(235))[], [1], [2], [1], [12], [7.7],
      [Sp], [Spracherkennung], [1], [2], [1], [0], [1], [1], [0], [1], [1], [1], table.cell(fill: luma(235))[], [2], [1], [12], [7.7],
      [RE], [Reaktion / Emotion], [0], [1], [0], [0], [0], [0], [0], [0], [0], [0], [0], table.cell(fill: luma(235))[], [1], [2], [1.3],
      [Si], [Simulator], [1], [2], [1], [0], [0], [1], [0], [0], [1], [1], [1], [1], table.cell(fill: luma(235))[], [9], [5.8],
        table.cell(colspan: 15, align: right)[*Total*], [*156*], [*100.0*],
      )
    },
    caption: [Paarweiser Vergleich der Kriterien (Zeile im Vergleich zu Spalte)],
  ) <tab-paarweiser-vergleich>
]

Am höchsten gewichtet ist die Energie (15.4 %), da ohne netzunabhängige Versorgung keine Funktion läuft. Es folgt die Schnittstelle / Kommunikation (12.2 %), welche die Wahrnehmung mit der Ansteuerung der Aktoren verbindet. Rechenplattform, Antriebskonzepte und Steuerung liegen mit 8.3 bis 9.6 % im Mittelfeld. Die Kriterien für das Erkennen von Befehlen und das Finden des Knochens (Navigation, visuelle Erfassung, Audioerfassung, Spracherkennung) sowie die Fortbewegung folgen mit je 7.1 bis 7.7 %. Sie bringen direkt Punkte, setzen aber Energie und Kommunikation voraus. Der Simulator (5.8 %) wird im Wettbewerb nicht bewertet. Reaktion / Emotion (1.3 %) und Design (0.6 %) sind am tiefsten gewichtet, da eine einfache Quittierung genügt und das Design nur ein Wunsch ist.

// TODO: Gewichtung Reaktion/Emotion (1.3 %) kritisch prüfen: Quittierung der Befehle ist gefordert
//       (Aufgabenstellung Kap. 2), die Endposition muss akustisch unterstützt werden (Aufgabenstellung 3.5)
//       und das Kunststück bringt bis 20 Punkte (Publikumsvoting).

#pagebreak()
=== Nutzwertanalyse <kap-nutzwertanalyse>

Die Varianten wurden pro Kriterium von 0 (nicht erfüllt) bis 10 (vollständig erfüllt) bewertet. Ausgangspunkt war die Technologierecherche (@kap-technologierecherche). Die Bewertungen wurden aber nicht direkt aus der Recherche übernommen, sondern auf Grundlage weiterer Recherchen und der Evaluation der Lösungsansätze (Sprint 3, @kap-iterationen) neu vergeben. Bewertet wurde, wie gut die gewählten Technologien das Ziel der jeweiligen Variante erreichen. Jedes Teammitglied bewertete selbständig; danach wurde der Durchschnitt bestimmt und gerundet übernommen. Der Nutzwert ergibt sich aus der Summe der mit der Gewichtung multiplizierten Bewertungen (@tab-nutzwertanalyse).

#figure(
  {
    set text(size: 8.5pt)
    set par(justify: false)
    table(
      columns: (1fr, auto, auto, auto, auto, auto, auto, auto),
      align: (x, _) => if x == 0 { left + horizon } else { center + horizon },
      table.header([Kriterium], [Gew. %], [Schnell], [Nutzen], [Stabil], [Nutzen], [Spass], [Nutzen]),
      [Fortbewegung], [7.7], [8], [0.62], [8], [0.62], [8], [0.62],
      [Design], [0.6], [8], [0.05], [8], [0.05], [8], [0.05],
      [Antriebskonzepte], [9.0], [5], [0.45], [8], [0.72], [8], [0.72],
      [Energie], [15.4], [8], [1.23], [8], [1.23], [9], [1.38],
      [Rechenplattform], [9.6], [5], [0.48], [5], [0.48], [5], [0.48],
      [Steuerung], [8.3], [9], [0.75], [9], [0.75], [9], [0.75],
      [Schnittstelle / Kommunikation], [12.2], [9], [1.10], [9], [1.10], [9], [1.10],
      [Navigation], [7.7], [9], [0.69], [9], [0.69], [9], [0.69],
      [Visuelle Erfassung], [7.1], [8], [0.56], [8], [0.56], [8], [0.56],
      [Audioerfassung], [7.7], [8], [0.62], [8], [0.62], [8], [0.62],
      [Spracherkennung], [7.7], [7], [0.54], [7], [0.54], [7], [0.54],
      [Reaktion / Emotion], [1.3], [4], [0.05], [3], [0.04], [10], [0.13],
      [Simulator], [5.8], [9], [0.52], [9], [0.52], [10], [0.58],
      [*Nutzwert (max. 10)*], [*100.0*], [], [*7.65*], [], [*7.91*], [], [*8.21*],
    )
  },
  caption: [Nutzwertanalyse der Lösungsvarianten],
) <tab-nutzwertanalyse>

Bei den meisten Kriterien wählen alle Varianten dieselbe Ausprägung und werden gleich bewertet. Unterschiede entstehen vor allem bei drei Kriterien: Beim Antrieb erhält «Schnell» nur eine 5, da die DC-Motoren ohne Encoder keine Rückmeldung liefern; «Stabiles System» und «Spass» erhalten eine 8. Bei der Energie überzeugt der LiFePO4-Akku von «Spass» durch Sicherheit und stabile Spannung (9), während LiPo («Schnell») und Akku mit USV («Stabiles System») je eine 8 erhalten. Bei Reaktion / Emotion erreicht «Spass» eine 10, weil LED-Matrix, Lautsprecher und Bewegung eine deutliche Quittierung ermöglichen. Beim Simulator erhielt «Spass» in der Bewertung einen Punkt mehr (10 statt 9), da zusätzlich die Lauf-Wiedergabe mit Rerun vorgesehen ist (Umsetzung auf PREN2 verschoben).

// TODO: Bewertung Reaktion/Emotion neu prüfen: «Stabiles System» (3) wurde mit Piezo-Buzzer bewertet,
//       seit dem Teamentscheid vom 29.10.2026 haben alle Varianten einen Lautsprecher;
//       Abweichung Reaktion/Emotion Schnell 4 vs. Stabil 3 begründen.
// TODO: Kriterien Kosten/Budget und Gewicht fehlen in der NWA, obwohl Risiken R03 (Gewicht, R = 16) und
//       R20 (Budget, R = 12) hoch bewertet sind. Ergänzen oder im Text begründen.

#pagebreak()
=== Ergebnis und gewählte Lösungskombination <kap-ergebnis>

Der Nutzwert beträgt bei maximal 10 Punkten 7.65 für «Schnell», 7.91 für «Stabiles System» und 8.21 für «Spass». Die Variante «Spass» liegt damit vorne, die Abstände sind jedoch gering.

Das Team verfolgt die Variante «Spass» (@kap-variante-spass) weiter. Sie bildet zusammen mit der gemeinsamen Basis die Grundlage für das Lösungskonzept (@kap-loesungskonzept).

// Begründung neu (Claude, 04.12.2026) aus @tab-nutzwertanalyse abgeleitet.

#thema[Begründung des Entscheids]
Die Abstände der Nutzwerte sind mit 0.30 Punkten zwischen «Spass» und «Stabiles System» bzw. 0.56 Punkten zu «Schnell» klein. Der Entscheid hängt trotzdem nicht von der Gewichtung ab: «Spass» ist in keinem Kriterium schlechter bewertet als eine der beiden anderen Varianten und in mehreren Kriterien besser. Gegenüber «Stabiles System» kommt der Vorsprung aus der Energie (+0.15, LiFePO4-Akku), der Reaktion/Emotion (+0.09) und dem Simulator (+0.06). Gegenüber «Schnell» kommt zusätzlich der Antrieb mit Encoder hinzu (+0.27). Jede andere Gewichtung der Kriterien würde «Spass» deshalb ebenfalls vorne oder gleichauf sehen.

Die Unterschiede liegen allerdings in Kriterien, die nur wenig zum Gesamterfolg beitragen. Bei den hoch gewichteten Kriterien wie Rechenplattform, Steuerung oder Kommunikation wählen alle Varianten dieselbe Lösung. Der Entscheid für «Spass» ist damit vor allem ein Entscheid für die Ausprägungen, in denen sich die Varianten unterscheiden: Knickbeine mit Servos, LiFePO4-Akku, ausgeprägtere Reaktionen und ein Simulator mit Visualisierung. Die Risiken dieser Wahl, insbesondere Drehmoment und Gewicht der Beine (R23, R24), wurden im Beinprüfstand untersucht (@kap-test-beinpruefstand).
//       (Sensitivität), Kosten und Gewicht berücksichtigen, Bezug zu Risiken R03 und R20.