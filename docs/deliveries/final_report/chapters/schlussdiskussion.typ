// ─────────────────────────────────────────────────────────────
//  Kapitel: Schlussdiskussion
//  Wird in «doc.typ» per #include eingebunden.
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

Die Aufgabenstellung verlangt, die Auswirkungen von Materialwahl, Energieverbrauch, Herstellung, Reparierbarkeit und Lebensdauer zu beurteilen @aufgabe. Die folgenden Abschnitte stützen sich auf die Gewichtsabschätzung (@tab-gewicht) und die Energiebilanz (@kap-berechnungen).

#thema[Material und Herstellung]
// Text und Quellen aus «Material_und_Herstellung.docx» (Jan, 10.12.2026), Wortlaut übernommen.
Laut Gewichtsabschätzung (@tab-gewicht) entfallen rund 600 g auf die gedruckte Struktur (Kopf 100 g, Torso 300 g, vier Beine zu je 50 g). Das entspricht etwa einem Viertel der Gesamtmasse von 2.4 kg. Den grössten Einzelanteil hat der Akku mit 630 g; Elektronik, Servos und Getriebemotoren werden zugekauft. Die Gelenkachsen der Beine bestehen aus Aluminiumstab. Aluminium ist in der Primärproduktion energieintensiv, lässt sich aber ohne Qualitätsverlust rezyklieren, wobei das Rezyklieren bis zu 95 % weniger Energie benötigt als die Primärproduktion @iai-aluminium-recycling.

Für die Struktur kommen die Kunststoffe aus @tab-materialvarianten in Frage. In der technischen Bewertung schneidet ABS am besten ab, die Gewichtsabschätzung rechnet mit PLA. Hinsichtlich Nachhaltigkeit unterscheiden sich die Werkstoffe vor allem in Herkunft, Emissionen beim Druck und Entsorgung. PLA wird aus nachwachsenden Rohstoffen hergestellt, baut sich jedoch nur unter kontrollierten Bedingungen in industriellen Kompostieranlagen bei über 58 °C ab; im Boden, in Gewässern und im Heimkompost zerfällt es überwiegend zu Mikroplastik @deurquijo-materials. ABS und PETG basieren auf Erdöl. Beim Druck setzt ABS deutlich mehr ultrafeine Partikel frei als PLA und emittiert zusätzlich Styrol @azimi-emissions @byrley-emissions, was bei einem Druck in Innenräumen gegen ABS spricht. PETG ist chemisch mit PET verwandt, ist aber mit dem PET-Recyclingstrom nicht verträglich @napcor-acronyms. Keiner der drei Kunststoffe ist damit in der Entsorgung eindeutig überlegen. Den grössten Einfluss auf die Umweltwirkung hat daher die verbrauchte Materialmenge.

Hier bietet der 3D-Druck gegenüber spanender Fertigung den Vorteil, dass nur das Material verbraucht wird, das im Bauteil enthalten ist. Die Teile werden nur so stabil wie nötig ausgelegt und mit geringem Füllgrad gedruckt. Dies senkt Materialverbrauch und Druckzeit und entlastet gleichzeitig die Antriebe (Risiko R24). Nicht in der Gewichtsabschätzung enthalten sind Fehldrucke, Stützmaterial und Probedrucke. In einem Entwicklungsprojekt mit mehreren Iterationen kann dieser Anteil die Masse der fertigen Struktur übersteigen. Kritische Geometrien werden deshalb zuerst als kleine Teilstücke geprüft, wie beim Beinprüfstand (@kap-test-beinpruefstand), anstatt ganze Baugruppen neu zu drucken. Zusätzlich begrenzt Anforderung 5.04 die Maschinenlaufzeit am 3D-Drucker auf 25 h, was ebenfalls ein materialsparendes Design erfordert.

Gedruckte Teile werden nicht verklebt, sondern über Gewindeeinsätze verschraubt. Dadurch lassen sich beschädigte Teile einzeln ersetzen, und Kunststoff und Metall können am Ende der Nutzung sortenrein getrennt werden.

#thema[Energieverbrauch]
Ein Lauf dauert laut Aufgabenstellung etwa 4 Minuten. Selbst bei 100 W Dauerleistung braucht er 6.7 Wh, also rund 13 % der Akkuenergie von 51.2 Wh (@kap-ber-laufzeit). Im normalen Betrieb liegt der Akkustrom unter 10 A (@kap-ber-strombilanz). Für die Nutzung ist der Energieverbrauch damit gering. Ins Gewicht fallen eher die Entwicklung und die Tests, bei denen Laptop und Simulator über Stunden laufen. Da Erkennung und Ablaufsteuerung lokal auf dem Raspberry Pi laufen, entsteht kein Energiebedarf für Rechenzentren.

#thema[Reparierbarkeit und Lebensdauer]
Der Roboter ist aus Standardkomponenten aufgebaut (Raspberry Pi, Pico, Servos, Getriebemotoren, Pi Camera Module 3, USB-Mikrofon und USB-Lautsprecher), die einzeln ersetzt werden können. Gedruckte Teile sollen über Gewindeeinsätze verschraubt werden, damit sie sich ohne Zerstörung lösen lassen. Der LiFePO4-Akku wurde unter anderem wegen seiner Sicherheit gewählt (@kap-nutzwertanalyse). Das Material aus PREN1 wird in PREN2 weiterverwendet, und die Rechner und Antriebe können nach dem Projekt in anderen Projekten wiederverwendet werden.

#thema[Verbesserungspotenzial]
Das grösste Potenzial liegt beim Gewicht: Eine leichtere Struktur senkt den Materialverbrauch, entlastet die Beinservos, die nahe an ihrem Haltemoment arbeiten (@kap-test-beinpruefstand), und verringert den Energiebedarf. Zudem können Komponenten aus dem Lagermaterial der HSLU statt Neukauf eingesetzt werden.

== Kosten und Funktionserfüllung <kap-kosten>

// Quelle Kosten: «Planung/PREN-Budget.xlsx» (Teams-Ordner, Stand 10.12.2026), Werte 1:1 übernommen.
// Text aus «Budget.docx» (Jan, 10.12.2026); Stand der gekauften Komponenten gemäss Excel nachgeführt.
// TODO: Verarbeitete 3D-Druck-Menge ausweisen (Anforderung 5.03) und HSLU-Lagermaterial (50 %) kennzeichnen.

#thema[Kosten]
Gemäss Aufgabenstellung steht dem Projekt ein Gesamtbudget von CHF 500.– zur Verfügung. Davon dürfen in PREN1 höchstens CHF 200.– eingesetzt werden. Gesponserte Komponenten sind zu einem marktüblichen Preis einzurechnen, Lagermaterial der Hochschule zu 50 % des Preises @aufgabe. Die Kosten werden in einer gemeinsamen Budgettabelle erfasst (Auszug in @tab-kosten). Jede Komponente ist darin einem Funktionsbereich und einer Projektphase zugeordnet und als geplant oder gekauft gekennzeichnet.

#[
  #show figure: set block(breakable: true)
  #figure(
    {
      set text(size: 9pt)
      set par(justify: false)
      set table.cell(breakable: false)
      table(
        columns: (1fr, auto, auto, auto),
        align: (x, _) => if x == 0 { left + top } else { right + top },
        // Gekaufte Komponenten (Zeilen 2–7) leicht schattiert
        fill: (_, y) => if y >= 2 and y <= 7 { rgb("#e6f2e8") },
        table.header([Position], [Menge], [CHF], [Status]),
        table.cell(colspan: 4, fill: luma(235))[*PREN1*],
        [Raspberry Pi 4 (4 GB)], [1], [25.00], [gekauft],
        [Raspberry Pi Pico 2], [1], [8.90], [gekauft],
        [DC-Getriebemotor mit Encoder], [2], [31.80], [gekauft],
        [Servomotor Bein], [2], [19.00], [gekauft],
        [Mikrofon], [1], [10.00], [gekauft],
        [Filament, Kabel, Kleinmaterial], [1], [20.00], [gekauft],
        [Servomotoren Schwanz, Kopf], [2], [20.00], [geplant],
        [H-Brücke], [1], [10.00], [geplant],
        [Näherungssensor], [1], [3.00], [geplant],
        [*Summe PREN1*], [], [*147.70*], [*davon 114.70 gekauft*],
        table.cell(colspan: 4, fill: luma(235))[*PREN2*],
        [Akku], [1], [59.90], [geplant],
        [Filament, Kabel, Kleinmaterial], [1], [50.00], [geplant],
        [DC-DC-Wandler 12 V auf 7 V], [2], [30.00], [geplant],
        [Servomotor Bein], [3], [28.50], [geplant],
        [LED-Matrix], [2], [22.44], [geplant],
        [RGB-Kamera], [1], [20.78], [geplant],
        [Räder und Lenkrolle], [1], [20.00], [geplant],
        [Stromsensormodul], [1], [15.00], [geplant],
        [Lautsprecher und Verstärker], [1], [13.00], [geplant],
        [Gewindeeinsätze M3], [1], [10.00], [geplant],
        [PCB], [1], [10.00], [geplant],
        [Not-Aus-Schalter], [1], [7.50], [geplant],
        [Servomotor Schwanz], [1], [5.60], [geplant],
        [DC-DC-Wandler klein], [1], [4.00], [geplant],
        [Hauptschalter], [1], [3.80], [geplant],
        [*Summe PREN2*], [], [*300.52*], [*geplant*],
        [*Summe gesamt*], [], [*448.22*], [*von 500.–*],
      )
    },
    caption: [Kosten PREN1 und Ausblick Gesamtkosten (Stand 10.12.2026, grün: gekauft)],
  ) <tab-kosten>
]

Die Summe aller geplanten Komponenten beträgt CHF 448.22. Damit verbleibt eine Reserve von CHF 51.78 (10.4 % des Budgets). Auf PREN1 entfallen CHF 147.70, wovon CHF 114.70 bereits ausgegeben wurden, nämlich für zwei Fahrmotoren, zwei Beinservos, einen Raspberry Pi 4, einen Raspberry Pi Pico 2, das Mikrofon sowie Filament und Kleinmaterial. Die grössten Positionen in PREN2 sind der Akku mit CHF 59.90 sowie Filament und Kleinmaterial mit CHF 50.–. Die Preise der noch nicht gekauften Komponenten wurden bei Händlern und Herstellern recherchiert und auf Plausibilität geprüft. Beim Kauf werden sie durch die effektiven Preise ersetzt.

#thema[Funktionserfüllung]
// Stand 11.12.2026. Abmessungen aus dem CAD-Export «Roboterhund-BG-01.stl» (04.12.2026) gemessen.
// TODO: Mit den Verantwortlichen der Fachbereiche bestätigen.
@tab-funktionserfuellung zeigt, wie weit das Konzept die Anforderungen aus @tab-anforderungen erfüllt. «Nachgewiesen» bedeutet, dass ein Test oder der Simulator die Funktion belegt, «teilweise», dass ein Teil davon belegt ist. «Im Konzept» ist eine Anforderung, wenn die Lösung festgelegt, aber noch nicht geprüft ist.

#[
  #show figure: set block(breakable: true)
  #figure(
    {
      set text(size: 8.5pt)
      set par(justify: false, leading: 0.5em)
      set table.cell(breakable: false)
      table(
        columns: (auto, 1fr, auto, 2.5fr),
        align: left + top,
        table.header([Anf.], [Thema], [Status], [Begründung]),
        [1.01], [Abmessungen], [im Konzept], [CAD-Modell rund 42 × 17 × 36 cm (L × B × H), Grenze 50 × 20 × 50 cm],
        [1.02], [Gewicht], [im Konzept], [Abgeschätzt rund 2.4 kg, Grenze 7 kg (@tab-gewicht)],
        [1.03, 1.06], [Autonom, netzunabhängig], [im Konzept], [Lokale Verarbeitung auf dem Raspberry Pi, LiFePO4-Akku],
        [1.04, 1.12], [Fortbewegung, Geschwindigkeit], [teilweise], [Drehzahlregelung der Radmotoren getestet (@kap-test-dc-motor). Theoretisch rund 1 m/s (@kap-ber-geschwindigkeit), Messung unter Last offen.],
        [1.05], [Design], [im Konzept], [Hundeähnlicher Aufbau mit Knickbeinen, Kopf und Schwanz],
        [1.07], [Not-Stopp], [im Konzept], [Not-Aus-Schalter vorgesehen (@kap-energieversorgung)],
        [1.08, 2.02], [Knochen finden], [nachgewiesen], [Im Simulator-Prüfstand und auf realen Bildern (@kap-test-knochenerkennung)],
        [1.09], [Sitz, Platz], [teilweise], [Ein Bein im Prüfstand getestet (@kap-test-beinpruefstand), ganzer Roboter offen],
        [1.10, 1.13], [Reaktion, akustisches Signal], [im Konzept], [Lautsprecher, LED-Matrix und Schwanz vorgesehen],
        [1.11, 2.05, 2.09], [Kunststück], [offen], [Noch nicht festgelegt],
        [2.01], [Start der Suche], [teilweise], [Sprachbefehl «Such» im Simulator nachgewiesen (@kap-test-simulator), Taster vorgesehen],
        [2.03], [Bereitstellung max. 1 min], [offen], [Startzeit noch nicht gemessen],
        [2.04], [Suchvorgang max. 2 min], [teilweise], [Fahrzeit rund 20 s (@kap-ber-geschwindigkeit), vollständiger Lauf im Simulator (@kap-test-simulator). Berühren des Knochens und Anprall bei der Rückkehr sind ungelöst (@kap-offene-punkte).],
        [2.06], [Gesten], [teilweise], [Im Simulator über die Webcam erkannt (@kap-test-simulator), Test auf dem Raspberry Pi offen],
        [2.07], [Sprache], [teilweise], [Modelle getestet (@kap-test-spracherkennung). «Hier» funktioniert noch nicht (@tab-known-issues), Test auf dem Raspberry Pi offen.],
        [2.08, 2.10, 2.12], [Interaktionsbereich, Temperatur, Licht], [offen], [Am aufgebauten Roboter in PREN2 zu prüfen],
        [3.01], [Budget], [im Konzept], [PREN1 und Gesamtkosten gemäss Budget unter der Grenze (@tab-kosten)],
        [4.01–4.04], [Datenschutz, KI], [im Konzept], [Konzept beschrieben (@kap-datenschutz)],
        [5.03–5.06], [Druckmenge, Maschinen- und Werkstattzeit], [offen], [Noch nicht ausgewiesen],
        [6.01, 6.02, 6.04], [Simulator], [nachgewiesen], [Lauffähig mit der unveränderten Robotersoftware (@kap-test-simulator), Einschränkungen in @tab-known-issues],
        [6.03], [Log-Wiedergabe], [offen], [Für PREN2 vorgesehen],
      )
    },
    caption: [Erfüllung der Anforderungen (Stand 11.12.2026)],
  ) <tab-funktionserfuellung>
]

Das Konzept deckt alle Kernfunktionen ab, und die Knochenerkennung sowie der Simulator sind nachgewiesen. Die grössten Lücken sind das Berühren des Knochens, das Kunststück und die Prüfung der Funktionen am aufgebauten Roboter. Sie sind in @kap-offene-punkte als Aufgaben für PREN2 aufgeführt.

== Offene Punkte und Risiken für PREN2 <kap-offene-punkte>

// Neu (Claude, 04.12.2026) aus wiki/tasks.md, Risikoanalyse und den Abschnitten zu Simulator und Tests.

#thema[Offene Punkte]
- *Knochen berühren:* Der Ultraschallsensor sieht den Knochen nicht, und mit gesenkten Vorderbeinen bleibt die Schnauze 226 mm über dem Boden (@kap-simulator-nutzen). Wie der Roboter den Knochen berührt, ist noch zu lösen.
- *Tests auf dem Raspberry Pi:* Gesten- und Spracherkennung live über Kamera und Mikrofon sowie Inferenzzeit und CPU-Auslastung des nachtrainierten Modells (@kap-test-knochenerkennung).
- *UART-Protokoll:* Das binäre Protokoll ist mit der Elektronik vereinbart (@kap-schnittstellen). dog-core und der Pico-Emulator sprechen noch JSON und müssen umgestellt werden.
- *Elektronik:* 7.2-V-Wandler als eigenes PCB fertigstellen, Entscheide zu Hauptschalter und Akkuüberwachung (@kap-energieversorgung).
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
        [2], [Morphologischer Kasten], [Design-Skizzen sind die einzigen Bilder], [Kontext-, Ablauf- und Softwarearchitekturdiagramm ergänzt (@fig-kontextdiagramm, @fig-ablaufdiagramm, @fig-softwarearchitektur); Rendering des Gesamtmodells _offen_],
        [2], [Lösungsvarianten], [Varianten mit Einleitung und Verweis auf den morphologischen Kasten beginnen], [_offen_],
        [2], [Lösungsvarianten], [Variante «Schnell»: Ohne Encoder reicht die IMU für die Navigation nicht], [Als Risiko in der Variante festgehalten (@kap-variante-schnell)],
        [2], [Bewertung], [Kürzel im paarweisen Vergleich fett setzen], [_offen_],
      )
    },
    caption: [Umsetzung der Rückmeldungen zu den Meilensteinen 1 und 2],
  ) <tab-rueckmeldungen>
]
