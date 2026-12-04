// ─────────────────────────────────────────────────────────────
//  Kapitel: Schlussdiskussion
//  Separater Entwurf (aus MS3 herausgenommen am 04.12.2026), eingebunden in «doc.typ» dieses Ordners.
//  Für den Schlussbericht wieder in die Abgabe verschieben und per #include einbinden.
//  (Input 10: 4.1–4.4)
// ─────────────────────────────────────────────────────────────

// ── Hilfsfunktionen (Kopie aus loesungsfindung.typ) ─────────

#let thema(titel) = {
  show heading: it => block(above: 1.3em, below: 0.6em, sticky: true, {
    set text(size: 10pt, weight: "semibold", fill: rgb("#1f2937"))
    box(width: 3pt, height: 0.85em, baseline: 0.1em, fill: rgb("#1f2937").lighten(30%))
    h(0.5em)
    it.body
  })
  heading(level: 5, numbering: none, outlined: false, bookmarked: false, titel)
}

= Schlussdiskussion <kap-schlussdiskussion>

== Reflexion zur Nachhaltigkeit <kap-nachhaltigkeit>

// Gerüst neu (Claude, 04.12.2026) mit den Zahlen, die im Bericht und im Teams-Ordner vorliegen
// (Gewichtsabschätzung, Akku, Strombilanz). Gemäss Aufgabenstellung 3.4 sind Zahlen gefordert.
// TODO: Gedruckte Masse und Druckzeit aus Slicer/CAD (Mechanik) eintragen (auch Anforderung 5.03/5.04).
// TODO: Graue Energie von Filament, Akku und Elektronik mit Quelle (Input 6 «Nachhaltigkeit») abschätzen.
// TODO: Lebensdauer des Akkus (Zyklen laut Datenblatt) mit Quelle ergänzen.

Die Aufgabenstellung verlangt, die Auswirkungen von Materialwahl, Energieverbrauch, Herstellung, Reparierbarkeit und Lebensdauer zu beurteilen @aufgabe. Die folgenden Abschnitte stützen sich auf die Gewichtsabschätzung (@tab-gewicht-anhang) und die Energiebilanz (@kap-berechnungen).

#thema[Material und Herstellung]
Laut Gewichtsabschätzung (@tab-gewicht-anhang) entfallen rund 600 g auf gedruckte Struktur (Kopf 100 g, Torso 300 g, vier Beine je 50 g), also etwa ein Viertel der Gesamtmasse von rund 2.2 kg. Den grössten Einzelanteil haben die beiden Fahrmotoren (720 g, noch mit den Schneckengetriebemotoren gerechnet) und der Akku (400 g). Die Struktur wird im 3D-Druck hergestellt, sodass nur das benötigte Material verbraucht wird und Teile einzeln nachgedruckt werden können. Fehldrucke und Stützmaterial sind dabei nicht eingerechnet.

#thema[Energieverbrauch]
Ein Lauf dauert laut Aufgabenstellung etwa 4 Minuten. Selbst bei 100 W Dauerleistung braucht er 6.7 Wh, also rund 13 % der Akkuenergie von 51.2 Wh (@kap-ber-laufzeit). Im normalen Betrieb liegt der Akkustrom unter 10 A (@kap-ber-strombilanz). Für die Nutzung ist der Energieverbrauch damit gering. Ins Gewicht fallen eher die Entwicklung und die Tests, bei denen Laptop und Simulator über Stunden laufen. Da Erkennung und Ablaufsteuerung lokal auf dem Raspberry Pi laufen, entsteht kein Energiebedarf für Rechenzentren.

#thema[Reparierbarkeit und Lebensdauer]
Der Roboter ist aus Standardkomponenten aufgebaut (Raspberry Pi, Pico, Servos, Getriebemotoren, Kameramodul, USB-Mikrofon und -Lautsprecher), die einzeln ersetzt werden können. Gedruckte Teile sollen über Gewindeeinsätze verschraubt werden, damit sie sich ohne Zerstörung lösen lassen. Der LiFePO4-Akku wurde unter anderem wegen seiner Sicherheit gewählt (@kap-nutzwertanalyse). Das Material aus PREN1 wird in PREN2 weiterverwendet, und die Rechner und Antriebe können nach dem Projekt in anderen Projekten wiederverwendet werden.

#thema[Verbesserungspotenzial]
Das grösste Potenzial liegt beim Gewicht: Eine leichtere Struktur senkt den Materialverbrauch, entlastet die Beinservos, die nahe an ihrem Haltemoment arbeiten (@kap-test-beinpruefstand), und verringert den Energiebedarf. Zudem können Komponenten aus dem Lagermaterial der HSLU statt Neukauf eingesetzt werden.

== Kosten und Funktionserfüllung <kap-kosten>

// Neu (Claude, 04.12.2026). Quelle: «Planung/PREN-Budget.xlsx» (Teams-Ordner, Stand 04.12.2026).
// TODO: Budget mit der Komponentenliste abgleichen (Budget nennt gekaufte «Räder und Lenkrolle» CHF 20.–,
//       gewählt sind gedruckte Räder; «RGB-Kamera» CHF 20.78 vs. bestellte Camera Module 3 (CHF 28.–); Lautsprecher, Wandler).
// TODO: Verarbeitete 3D-Druck-Menge ausweisen (Anforderung 5.03) und HSLU-Lagermaterial (50 %) kennzeichnen.

#thema[Kosten]
Für das ganze Projekt stehen CHF 500.– zur Verfügung, davon dürfen in PREN1 höchstens CHF 200.– ausgegeben werden (Anforderung 3.01). Lagermaterial der HSLU zählt zu 50 % des Preises @aufgabe. @tab-kosten zeigt den Stand des Budgets.

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (1fr, auto, auto, auto),
      align: (x, _) => if x == 0 { left + top } else { right + top },
      table.header([Position], [Menge], [CHF], [Status]),
      table.cell(colspan: 4, fill: luma(235))[*PREN1*],
      [Raspberry Pi 4 (4 GB)], [1], [25.00], [gekauft],
      [Raspberry Pi Pico 2], [1], [8.90], [gekauft],
      [DC-Getriebemotor mit Encoder], [2], [31.80], [gekauft],
      [Servomotor Bein], [2], [19.00], [gekauft],
      [Mikrofon], [1], [10.00], [geplant],
      [Servomotoren Schwanz, Kopf], [2], [20.00], [geplant],
      [H-Brücke], [1], [10.00], [geplant],
      [Näherungssensor], [1], [3.00], [geplant],
      [Filament, Kabel, Kleinmaterial], [1], [20.00], [geplant],
      [*Summe PREN1*], [], [*147.70*], [*davon 84.70 gekauft*],
      table.cell(colspan: 4, fill: luma(235))[*PREN2 (geplant)*],
      [Akku, Räder, 3 Servos, Kamera, Lautsprecher, LED-Matrizen, Schalter, Not-Aus, Wandler, Material], [], [300.52], [geplant],
      [*Summe gesamt*], [], [*448.22*], [*von 500.–*],
    )
  },
  caption: [Kosten PREN1 und Ausblick Gesamtkosten (Stand 04.12.2026)],
) <tab-kosten>

Mit CHF 147.70 bleiben in PREN1 CHF 52.30 Reserve. Die geplanten Gesamtkosten von CHF 448.22 liegen CHF 51.78 unter dem Gesamtbudget. Die Reserve ist knapp, da die Budgetüberschreitung in der Risikoanalyse hoch bewertet ist (R20, R = 12) und einzelne Positionen wie der 7.2-V-Wandler noch geschätzt sind.

#thema[Funktionserfüllung]
// TODO: Mit den Verantwortlichen der Fachbereiche bestätigen.
@tab-funktionserfuellung zeigt, wie weit das Konzept die Anforderungen aus @tab-anforderungen erfüllt.

#figure(
  {
    set text(size: 8.5pt)
    set par(justify: false, leading: 0.5em)
    table(
      columns: (auto, 1fr, 1.4fr),
      align: left + top,
      table.header([Anf.], [Thema], [Stand]),
      [1.01, 1.02], [Abmessungen, Gewicht], [Gewicht abgeschätzt rund 2.2 kg (< 7 kg, @tab-gewicht-anhang). Abmessungen im CAD noch nicht bestätigt.],
      [1.03, 1.06], [Autonom, netzunabhängig], [Erfüllt im Konzept: lokale Verarbeitung, LiFePO4-Akku],
      [1.04, 1.12], [Fortbewegung, Geschwindigkeit], [Theoretisch rund 1 m/s (@kap-ber-geschwindigkeit), Messung unter Last offen],
      [1.07], [Not-Stopp], [Im Konzept vorgesehen (Not-Aus, Load-Switch)],
      [1.08, 2.02], [Knochen finden], [Nachgewiesen im Simulator-Prüfstand und auf realen Bildern (@kap-test-knochenerkennung). Berühren des Knochens offen.],
      [1.09], [Sitz, Platz], [Beinantrieb im Prüfstand nachgewiesen (@kap-test-beinpruefstand)],
      [1.10, 1.13], [Reaktion, akustisches Signal], [Lautsprecher, LED-Matrix, Schwanz im Konzept],
      [1.11, 2.09], [Kunststück], [Noch nicht festgelegt],
      [2.04], [Suchvorgang max. 2 min], [Fahrzeit rund 20 s (@kap-ber-geschwindigkeit), vollständiger Lauf im Simulator (@kap-test-simulator)],
      [2.06, 2.07], [Gesten, Sprache], [Modelle getestet (@kap-test-spracherkennung), Test live auf dem Raspberry Pi offen],
      [3.01], [Budget], [Eingehalten (@tab-kosten)],
      [4.01–4.04], [Datenschutz, KI], [Konzept beschrieben (@kap-datenschutz)],
      [5.03, 5.04], [3D-Druck], [Menge und Druckzeit noch nicht ausgewiesen],
      [6.01, 6.02, 6.04], [Simulator], [Erfüllt (@kap-simulator)],
      [6.03], [Log-Wiedergabe], [Für PREN2 vorgesehen],
    )
  },
  caption: [Erfüllung der Anforderungen (Stand Meilenstein 3)],
) <tab-funktionserfuellung>

== Offene Punkte und Risiken für PREN2 <kap-offene-punkte>

// Neu (Claude, 04.12.2026) aus wiki/tasks.md, Risikoanalyse und den Abschnitten zu Simulator und Tests.

#thema[Offene Punkte]
- *Knochen berühren:* Der Ultraschallsensor sieht den Knochen nicht, und mit gesenkten Vorderbeinen bleibt die Schnauze 226 mm über dem Boden (@kap-simulator-nutzen). Wie der Roboter den Knochen berührt, ist noch zu lösen.
- *Tests auf dem Raspberry Pi:* Gesten- und Spracherkennung live über Kamera und Mikrofon sowie Inferenzzeit und CPU-Auslastung des nachtrainierten Modells (@kap-test-knochenerkennung).
- *UART-Protokoll:* Format (JSON oder binär), Not-Aus in der Telemetrie und Befehle für die Haltungen festlegen (@kap-schnittstellen).
- *Elektronik:* 7.2-V-Wandler als eigenes PCB fertigstellen (für 12 A; Entscheid ein oder zwei PCBs). Entscheide zu Hauptschalter (ADC oder GPIO) und Akkuüberwachung (INA228 oder Spannungsmessung); die Hardware ist jeweils für beide Varianten ausgelegt (@kap-energieversorgung).
- *Mechanik:* Finales Rad konstruieren, Gewichtsabschätzung mit den gewählten Radmotoren nachführen, Haftung der gedruckten Räder prüfen.
- *Kunststück:* Kunststück festlegen und umsetzen (Anforderung 2.09).
- *Software:* Störfälle ausserhalb des Normalablaufs behandeln (z. B. dauerhafter Verlust des Knochens) und Aufzeichnung und Wiedergabe von Läufen umsetzen (Anforderung 6.03).

#thema[Bekannte Probleme im Simulator]
// Known Issues aus den Simulator-Durchläufen (Erin, 04.12.2026), siehe wiki/tasks.md Abschnitt J.
Die Durchläufe im Simulator haben drei bekannte Probleme gezeigt, die in PREN2 zu beheben sind (@tab-known-issues). Der Befehl «Hier» ist dabei eine bewusste Priorisierung: Der Fokus von Meilenstein 3 lag auf «Such».

#figure(
  {
    set text(size: 9pt)
    set par(justify: false, leading: 0.55em)
    set table.cell(breakable: false)
    table(
      columns: (1fr, 1fr, 1.3fr),
      align: left + top,
      table.header([Problem], [Auswirkung], [Plan für PREN2]),
      [*Fundgeste:* Die Geste nach dem Fund des Knochens («Suchen gefunden») ist im Simulator noch falsch.], [Der Fund wird nicht wie vorgesehen angezeigt.], [Geste umsetzen: mit dem Schwanz wedeln, abhocken, wieder aufstehen und danach ins Startfeld zurückkehren.],
      [*Rückkehr:* Beim Zurückgehen prallt der Roboter auf den Knochen, weil er sich nicht zuerst vom Knochen entfernt, z. B. durch Rückwärtsfahren.], [Der Roboter stösst den Knochen an.], [Vor der Rückkehr zuerst rückwärts fahren. Wie sich das Rückwärtsfahren mit den Rädern verhält, wurde noch nie getestet; dafür braucht es in PREN2 gründliche Tests.],
      [*«Hier»:* Der Befehl funktioniert im aktuellen Stand noch nicht.], [«Hier» kann im Simulator noch nicht vorgeführt werden.], [Der Fokus lag bewusst auf «Such». Der Rahmen für «Hier» ist durch das gemeinsame Modell mit den Klassen «Person» und «Schuh» (@kap-basis-erkennung) und die Tests im Simulator gegeben.],
    )
  },
  caption: [Bekannte Probleme im Simulator (Stand Meilenstein 3)],
) <tab-known-issues>

#thema[Risiken]
Die höchsten Risiken für PREN2 sind das Gewicht (R03, R = 16) und das Drehmoment im Beinmechanismus (R23, R = 16), gefolgt von zu hohem Gewicht für die Antriebe (R24), der CPU-Auslastung (R19) und dem Budget (R20) mit je R = 12 (@tab-risikoanalyse). Der Beinprüfstand hat gezeigt, dass die Servos nahe am Haltemoment arbeiten. Gewicht und Beinantrieb hängen deshalb eng zusammen und sollten in PREN2 zuerst am aufgebauten Roboter geprüft werden. Als Massnahmen stehen kürzere Beine, eine Untersetzung oder eine Feder bereit (@kap-test-bein-fazit).

== Reflexion zur Arbeitsweise und Zusammenarbeit <kap-reflexion>

// TODO: Reflexion Arbeitsweise und Zusammenarbeit (Lessons Learned, Review/Retro).

=== Umgang mit Rückmeldungen <kap-rueckmeldungen>

// Tabelle übernommen aus MS2 (git show 60bafe8^:docs/deliveries/milestone_2/chapters/einleitung.typ),
// Quellen: Bewertet_TEAM3-Konzeptbericht-Meilenstein-1-v1.0.0.pdf, Protokoll_SW4.docx.
// Verweise auf die Kapitel dieses Berichts angepasst; Rückmeldungen zu MS2 aus der Notiz vom 13.11.2026 ergänzt.
// Spalte «Umsetzung» nachgeführt (Claude, 04.12.2026); MS2-Zeilen ergänzt aus «Abgaben/Meilenstein 2/Rückmeldung.pdf» (tasks.md, Abschnitt K).

Die Rückmeldungen der Betreuung zu Meilenstein 1 wurden im Team besprochen (Sitzung vom 09.10.2026), die Rückmeldungen zu Meilenstein 2 in der Besprechung vom 13.11.2026 und anhand der Notizen im korrigierten Bericht. @tab-rueckmeldungen zeigt, wie sie umgesetzt wurden.

// Feedback MS3 (Seite 91, Zeilen übereinander): Tabelle über Seiten umbrechbar gemacht.
#[
  #show figure: set block(breakable: true)
#figure(
  {
    set text(size: 9pt)
    set par(justify: false, leading: 0.55em)
    set table.cell(breakable: false)
    table(
      columns: (auto, auto, 1fr, 1fr),
      align: left + top,
      table.header([MS], [Kapitel], [Rückmeldung], [Umsetzung]),
      [1], [Projektplanung], [Keine Planung, nur Ist-Zustand; Soll-Ist-Vergleich fehlt], [Sprintplanung mit Soll- und Ist-Stunden pro Aufgabe eingeführt (@kap-iterationen)],
      [1], [Anforderungsliste], [Gesten- und Sprachbefehle doppelt erfasst (1.09/1.10 und Wettbewerb)], [Doppelte Anforderungen entfernt, Zeitvorgaben aufgeteilt, Geschwindigkeit als Mindestanforderung (@kap-anforderungen)],
      [1], [Funktionszerlegung], [Genügend detailliert?], [Teilfunktionen je Funktionsbereich mit Bezug zu den Anforderungen ergänzt (@tab-teilfunktionen)],
      [1], [Technologierecherche], [Nicht bewertete Varianten: bis wann?], [Designvarianten in der Nutzwertanalyse bewertet (@tab-nutzwertanalyse)],
      [1], [Technologierecherche], [Üblich ist die Bewertung der Informationsquelle, nicht der Eignung], [Bewertungsgrundlage erklärt: bewertet wird das Lösungsprinzip, nicht die Quelle (@kap-technologierecherche)],
      [1], [Rechenplattform], [Raspberry Pi 4 war vor einigen Jahren ein Top-Gerät], [Leistungstests auf dem Raspberry Pi 4 durchgeführt; Raspberry Pi 4 für das Konzept bestätigt, Raspberry Pi 5 als Rückfalloption im Risikomanagement (@kap-test-cpu)],
      [1], [Navigation], [SLAM und V-SLAM getrennt betrachten], [SLAM und V-SLAM im Navigationskonzept getrennt betrachtet und begründet (@kap-basis-navigation)],
      [1], [Risikoanalyse], [Massnahmen nach Verhinderung und Schadensbegrenzung trennen; Skala sehr grob], [Massnahmen aufgeteilt, Skala auf 1–4 erweitert (@kap-risiken)],
      [2], [Lösungsvarianten], [Übersichtstabelle (Kap. 4.1): Aussage/Schlussfolgerung und Links zu Skizzen ergänzen], [Skizzen direkt verlinkt und Schlussfolgerung unter @tab-varianten-uebersicht ergänzt],
      [2], [Lösungsvarianten], [Fehlende Vorteile/Risiken in einzelnen Unterkapiteln (Mechanik)], [Vorteile und Risiken in allen Mechanik-Unterkapiteln ergänzt (@kap-loesungsvarianten)],
      [2], [Navigation], [IMU eher als Backup beschreiben; Verweise und Begründung bei SLAM/V-SLAM], [Rad-Odometrie primär, IMU als Backup; SLAM/V-SLAM mit Quellen und CPU-Bezug belegt (@kap-basis-navigation)],
      [2], [Gesamter Bericht], [Fachbegriffe (YOLO, NCNN etc.) erklären und belegen; Kapitel besser verlinken], [Glossar und Abkürzungsverzeichnis ergänzt (@kap-anhang-glossar), Quellen für YOLO, NCNN, MediaPipe und Vosk ergänzt, Querverweise ausgebaut],
      [2], [Morphologischer Kasten], [Design-Skizzen sind die einzigen Bilder], [Kontext-, Ablauf- und Softwarearchitekturdiagramm ergänzt (@fig-kontextdiagramm, @fig-ablaufdiagramm, @fig-softwarearchitektur); Rendering des Gesamtmodells als Titelbild (MS3)],
      [2], [Lösungsvarianten], [Varianten mit Einleitung und Verweis auf den morphologischen Kasten beginnen], [_offen_],
      [2], [Lösungsvarianten], [Variante «Schnell»: Ohne Encoder reicht die IMU für die Navigation nicht], [Als Risiko in der Variante festgehalten (@kap-variante-schnell)],
      [2], [Bewertung], [Kürzel im paarweisen Vergleich fett setzen], [_offen_],
    )
  },
  caption: [Umsetzung der Rückmeldungen zu den Meilensteinen 1 und 2],
) <tab-rueckmeldungen>
]
