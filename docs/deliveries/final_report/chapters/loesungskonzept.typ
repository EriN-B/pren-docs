// ─────────────────────────────────────────────────────────────
//  Kapitel: Lösungskonzept (Gesamtfunktionsmuster)
//  Wird in «doc.typ» per #include eingebunden.
//  (Input 10: ca. 20 Seiten, 30 %)
// ─────────────────────────────────────────────────────────────

// ── Hilfsfunktionen ──────────────────────────────────────────

// Einheitlicher Diagramm-Stil (Farben, Pfeile, Blöcke)
#import "../../../library/diagramme.typ": *

// Unnummerierte Zwischenüberschrift innerhalb eines Unterkapitels (aus MS2 «loesungsvarianten.typ»)
#let thema(titel) = {
  show heading: it => block(above: 1.3em, below: 0.6em, sticky: true, {
    set text(size: 10pt, weight: "semibold", fill: rgb("#1f2937"))
    box(width: 3pt, height: 0.85em, baseline: 0.1em, fill: rgb("#1f2937").lighten(30%))
    h(0.5em)
    it.body
  })
  heading(level: 4, numbering: none, outlined: false, bookmarked: false, titel)
}

// Vorteile / Risiken als Box mit zwei farbigen Spalten (aus MS2 «loesungsvarianten.typ»)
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

// ─────────────────────────────────────────────────────────────
//  Texte mit Label «kap-basis-…» übernommen aus MS2 «loesungsvarianten.typ»,
//  Abschnitt «Gemeinsame Basis» (gilt für alle Varianten, also auch für «Spass»).
//  Auf die Abschnitte dieses Kapitels verteilt, sonst nur Querverweise ergänzt.
// ─────────────────────────────────────────────────────────────

// ─────────────────────────────────────────────────────────────
//  Grafik-TODOs: Alle Abbildungen sollen am Ende im einheitlichen Stil aus
//  «library/diagramme.typ» erscheinen. Markierung im Code: «TODO(grafik-stil)».
//  Übersicht: wiki/tasks.md, Abschnitt «I. Einheitlicher Grafikstil».
// ─────────────────────────────────────────────────────────────

= Lösungskonzept <kap-loesungskonzept>

== Übersicht <kap-konzept-uebersicht>

// Neu geschrieben (Claude, 04.12.2026). Kontextdiagramm nativ im einheitlichen Stil.
// TODO: Übersichtszeichnung bzw. Rendering aus dem CAD-Gesamtmodell («Roboterhund-BG-01.prt») mit den
//       wichtigsten Abmessungen (L × B × H im Startzustand, Bodenfreiheit, Radstand) durch die Mechanik.

Der Roboterhund ist ein autonomes System, das ohne Netzwerkverbindung mit seiner Umgebung interagiert (Anforderung 1.03). @fig-kontextdiagramm zeigt die Systemgrenze: Die Bedienperson gibt im Interaktionsbereich Sprach- und Gestenbefehle, auf die der Roboter mit Ton, LED-Matrix und Körperhaltung reagiert. Team oder Jury starten die Suche über den Taster und können den Roboter über den Not-Aus anhalten. Im Suchfeld erfasst die Kamera den Knochen, und der Roboter fährt auf Rädern über den Boden zum Knochen und zurück ins Startfeld. Der Simulator ersetzt während der Entwicklung den Pico mit Sensoren und Aktoren und ist am Wettbewerb nicht beteiligt (@kap-simulator).

#figure(
  include "../assets/kontextdiagramm.typ",
  caption: [Kontextdiagramm des Roboterhunds],
) <fig-kontextdiagramm>

Die folgenden Abschnitte beschreiben das Konzept nach Fachbereichen: Mechanik (@kap-mechanik), Elektronik und Energieversorgung (@kap-elektronik), Software (@kap-software), Abläufe (@kap-ablaeufe), Schnittstellen (@kap-schnittstellen) und Berechnungen (@kap-berechnungen). Die verwendeten Komponenten sind in @tab-komponenten zusammengefasst.

== Mechanik <kap-mechanik>

=== Fortbewegung <kap-basis-fortbewegung>

Der Roboterhund bewegt sich auf vier Beinen fort, an deren Enden je ein Rad sitzt. Die vorderen Räder sind angetrieben was die Fortbewegung ermöglicht, während die Beine für die Höhenverstellung und die Körperhaltungen «Sitz», «Platz» und «Auf» genutzt werden. Gelenkt wird über unterschiedliche Raddrehzahlen der linken und rechten Seite (Differenzialantrieb). Dadurch kann sich der Roboter auch an Ort drehen, beispielsweise beim Befehl «Such» in Richtung Suchbereich.

Gegenüber Laufbeinen ist die Fortbewegung auf Rädern deutlich schneller, energieeffizienter und einfacher zu regeln, da kein Gleichgewicht beim Gehen gehalten werden muss. Durch die Beine bleibt das Erscheinungsbild eines Hundes trotzdem erhalten.

// Entwurf (Claude, 04.12.2026) aus «Komponentenwahl_provisorisch.xlsx» (Stand 29.11.2026), CAD-Ordner,
// Versuchsbericht Beinprüfstand und Entscheid Räder (Erin, 04.12.2026).
// TODO: Durch die Mechanik (Lee, Jan) prüfen und ergänzen: Masse, Material (Budget nennt ABS), Radbreite,
//       Befestigung der Radmotoren, finales Rad (im CAD noch Platzhalter).

#thema[Aufbau]
Der Aufbau folgt der Variante «Spass» (@kap-variante-spass). Der Rumpf besteht aus einem 3D-gedruckten Grundkörper mit Deckel und trägt Akku, Raspberry Pi 4, Pico 2, Wandler und die Servos der Beine. An den vier Ecken sitzen Beinhalter, an denen je ein Knickbein befestigt ist. Der Kopf ist über ein Kopfgelenk mit dem Rumpf verbunden und trägt Kamera, Mikrofon und die beiden LED-Matrizen. Der Ultraschallsensor sitzt in der Brust.

#thema[Beine]
Jedes Bein ist ein Viergelenk (@fig-bein-kinematik): Ein Servo Digital Servo 946R MG dreht über einen Antriebshebel den Oberschenkel, eine Schwinge führt den Unterschenkel, und am Fuss sitzt das Rad. Zwischen der eingefahrenen Stellung und dem Stand hebt das Bein den Rumpf um ca. 65 mm. Damit nimmt der Roboter die Haltungen «Sitz» (Hinterbeine eingefahren), «Platz» (alle Beine eingefahren) und «Auf» ein. Der Beinprüfstand hat gezeigt, dass ein Bein die Auslegungslast mit Reserve hebt, der Servo dabei aber nahe an seinem Haltemoment arbeitet (@kap-test-beinpruefstand).

#thema[Räder und Antrieb]
Vorne sitzen zwei angetriebene Räder mit 80 mm Durchmesser, hinten zwei Omni-Räder mit ebenfalls 80 mm Durchmesser. Alle Räder werden selbst gedruckt. Die Vorderräder werden je von einem Getriebemotor DCGM-3865 mit Hall-Encoder angetrieben (@tab-radmotor). Die Omni-Räder rollen quer zur Fahrtrichtung frei ab, sodass die Hinterachse beim Drehen nicht schleift. Bei der Leerlaufdrehzahl von 240 min#super[−1] ergibt sich mit 80 mm Durchmesser eine theoretische Geschwindigkeit von rund 1 m/s, unter Last entsprechend weniger (Anforderung 1.12: mindestens 0.5 m/s, @kap-ber-geschwindigkeit).

#thema[Kopf und Schwanz]
Ein weiterer Servo 946R MG neigt den Kopf, damit der Knochen bei der Annäherung im Bild bleibt (@kap-basis-erkennung). Das neigen des Kopfes kann auch als Reaktion verwendet werden. Ein Mikroservo SG90 bewegt den Schwanz als Teil der Reaktion auf Befehle.

#vor-risiko(
  ([Fahren auf Rädern ist schneller und einfacher zu regeln als Laufen], [Haltungen «Sitz», «Platz» und «Auf» mit einem Servo pro Bein], [Omni-Räder hinten ermöglichen Drehen an Ort ohne Lenkung]),
  ([Beinservos arbeiten nahe am Haltemoment (Risiko R23, @kap-test-beinpruefstand)], [Gewicht über der Abschätzung belastet Beine und Antrieb (Risiko R24)], [Gedruckte Räder: Haftung auf glattem Boden (Risiko R11)]),
)

== Elektronik und Energieversorgung <kap-elektronik>

=== Steuerungsarchitektur <kap-basis-steuerung>

Für die Steuerung kommt eine kombinierte Architektur aus Raspberry Pi 4 und Mikrocontroller (Raspberry Pi Pico 2) zum Einsatz. Der Raspberry Pi übernimmt die Objekt-, Gesten- und Spracherkennung sowie die Ausgabe von akustischen Signalen, während der Mikrocontroller für die hardwarenahe Steuerung zuständig ist, also für die Motorimpulse, die Aktoren für Reaktionen und die Überwachung von Tastern und Hauptschalter.

Diese Trennung gewährleistet, dass zeitkritische Abläufe unabhängig vom Betriebssystem des Raspberry Pi ausgeführt werden können. Die Kommunikation zwischen beiden Komponenten erfolgt über eine serielle Schnittstelle und ist mit UART einfach, robust und zuverlässig umsetzbar (@kap-schnittstellen).
#vor-risiko(
  ([Trennung von zeitkritischen und zeitunkritischen Prozessen],),
  ([Kommunikation mittels UART funktioniert nicht ordnungsgemäss], [Rechenleistung des Raspberry Pi 4 ist zu schwach (@kap-test-cpu)]),
)

=== Sensorik <kap-basis-sensorik>

#thema[Visuelle Erfassung]
Für die visuelle Erkennung von Objekten und Gesten wird das Raspberry Pi Camera Module 3 (12 MP, Autofokus @rpi-cam3-product) eingesetzt, welches am Kopf des Hundes montiert und direkt über ein CSI-Flachbandkabel mit dem Raspberry Pi 4 verbunden wird. Zusätzlich sorgt ein Ultraschallsensor in der Brust des Hundes für die Distanzeinschätzung, wenn sich der Roboter in der Nähe des Knochens befindet. Er ist um 45° nach unten geneigt, damit er den flachen Knochen kurz vor dem Roboter erfasst.
#vor-risiko(
  ([Direkte Anbindung über CSI-Flachbandkabel mit geringer Latenz und tiefer CPU-Belastung], [Hohe Auflösung (12 MP) und Autofokus für die Objekt- und Gestenerkennung]),
  ([Führung des empfindlichen CSI-Flachbandkabels durch den beweglichen Kopf zum Raspberry Pi beachten],),
)

#thema[Audioerfassung]
Für die Audioerfassung wird ein USB-Mikrofon verwendet, welches direkt am Raspberry Pi eingesteckt werden kann. Somit ist die Audioerfassung komplett von der Mikrocontroller-Steuerung entkoppelt, und das digitale Audiosignal kann vom Raspberry Pi verarbeitet werden.
#vor-risiko(
  ([Zeitunkritische Audioerfassung vom Mikrocontroller ausgelagert],),
  ([Qualität des Mikrofons unzureichend, um Sprache zu erkennen],),
)

=== Akustische Ausgabe <kap-basis-ausgabe>

Der Roboter verfügt über einen USB-Lautsprecher (5 V, 2 × 0.5 W) am Raspberry Pi, der Verstärker ist im Lautsprecher integriert (@tab-komponenten). Ein akustisches Signal ist gemäss Aufgabenstellung zwingend: Die sitzende Endposition im Startfeld muss akustisch unterstützt werden @aufgabe. Der Lautsprecher ist deshalb in allen Lösungsvarianten integriert.

=== Pinbelegung und Systemdiagramm <kap-pinbelegung>

// ┌ Text aus «Pinbelegung_Pico_RP.docx» (OneDrive Abgaben/Schlussdokumentation,
// │ Stand 25.11.2026), Einleitung vor Abschnitt 1. Wortlaut übernommen, nur Rechtschreibung
// │ und Grammatik korrigiert. In «Pinbelegung_Pico_RP_V2.docx» fehlt dieser Absatz; er
// │ beschreibt aber das Systemdiagramm und bleibt deshalb hier stehen (Stromsensor gemäss V2
// │ als optional ergänzt). Abschnitte 1–4 von V2 stehen im Anhang (@kap-anhang-pinbelegung).
// └

Für eine erste Einschätzung zur Pinbelegung am Raspberry Pi Pico und zur Aufteilung der Aktoren und Sensoren auf den Pico sowie den Pi wurde eine vorläufige Pinbelegung erstellt. Dabei wurde auf den Raspberry Pi nur jene Hardware ausgelagert, die als emotionales Feedback dient oder für die Bild- und Spracherkennung nötig ist.

Somit liest der Pico Messwerte des Stromsensors, des Ultraschallsensors und der IMU, Encoderwerte sowie Taster- und Schalterstellungen ein und steuert die Servomotoren sowie die Antriebsmotoren der Beine. Zusätzlich trennt der Pico beim Betätigen des Hauptschalters oder bei kritischem Akkuzustand die Versorgungsspannung des Raspberry Pi und seine eigene Versorgung mit einem weiteren Ausgangssignal an GP2. Die IMU (als optionales Backup zur Rad-Odometrie, @kap-basis-navigation) ist optional, die Hardware für deren Anschluss wird jedoch auf dem PCB und am MCU bereitgestellt. Für die Akkuüberwachung wird sowohl die Hardware für den INA228-Stromsensor als auch für die Spannungsmessung verbaut; der Entscheid erfolgt in PREN2. Die vollständige Pinbelegung steht im Anhang (@kap-anhang-pinbelegung).

// Grafik: «Systemdiagramm_v3.png» – Beschriftungen 1:1, nur im einheitlichen Stil neu gezeichnet.
// Bildunterschrift neu (im Original keine vorhanden).
#figure(
  include "../assets/systemdiagramm.typ",
  placement: auto,
  caption: [Systemdiagramm],
) <fig-systemdiagramm>

// TODO: Verbindungstext zum Systemdiagramm (@fig-systemdiagramm) durch Verfassende ergänzen.

=== Komponentenliste <kap-komponentenliste>

// Neu (Claude, 04.12.2026) aus «Komponentenwahl_provisorisch.xlsx» (Stand 29.11.2026, markiert als
// bestellt/erhalten/ausgewählt) und den Entscheiden im Bericht (Kamera OV4689, Raspberry Pi 4).
// TODO: Komponentenwahl im Teams-Ordner nachführen: dort ist noch die Pi Camera Module 3 als bestellt markiert,
//       und das Akku-Feld nennt «6Ah», der Link einen 4-Ah-Akku. Motortreiber: Komponentenwahl L298N,
//       Testbericht DRI0002 – klären.

@tab-komponenten fasst die gewählten Komponenten zusammen. Die Kosten sind in @kap-kosten aufgeführt.

#[
  #show figure: set block(breakable: true)
  #figure(
    {
      set text(size: 8.5pt)
      set par(justify: false, leading: 0.5em)
      set table.cell(breakable: false)
      table(
        columns: (auto, 1fr, 1.2fr, auto, auto),
        align: (x, _) => if x == 3 { center + top } else { left + top },
        table.header([Funktion], [Komponente], [Daten], [Anz.], [Stand]),
        [Rechenplattform], [Raspberry Pi 4], [4 GB], [1], [vorhanden],
        [Mikrocontroller], [Raspberry Pi Pico 2], [RP2350], [1], [bestellt],
        [Akku], [LiFePO4-Akku mit BMS], [12.8 V, 4 Ah (@tab-akku)], [1], [ausgewählt],
        [Akkuüberwachung], [INA228 mit Shunt 2 mΩ / Spannungsmessung (ADC)], [I2C / ADC (Hardware für beide, Entscheid PREN2)], [1], [ausgewählt],
        [Wandler 5 V], [Joy-IT SBC-Buck02], [9–35 V auf 5 V], [1], [vorhanden],
        [Wandler 7.2 V], [Eigenes PCB (Buck-Wandler)], [12 V auf 7.2 V, > 12 A (1 oder 2 PCBs, Entscheid PREN2)], [1–2], [ausgewählt],
        [Radantrieb], [DCGM-3865 mit Hall-Encoder], [12 V, 240 min#super[−1], 0.4 Nm], [2], [bestellt],
        [Motortreiber], [Dual-H-Brücke 2 A], [2 A pro Kanal], [1], [bestellt],
        [Räder], [Rad, 3D-gedruckt, angetrieben], [Ø 80 mm], [2], [ausgewählt],
        [Räder], [Omni-Rad, 3D-gedruckt], [Ø 80 mm], [2], [ausgewählt],
        [Beine, Kopf], [Servo Digital Servo 946R MG], [7.2 V, 1.52 Nm], [5], [4 bestellt],
        [Schwanz], [Mikroservo SG90], [5 V, 0.25 Nm], [1], [ausgewählt],
        [Kamera], [Raspberry Pi Camera Module 3], [12 MP, Autofokus, CSI-Flachbandkabel], [1], [bestellt],
        [Mikrofon], [Mini-USB-Mikrofon], [treiberlos], [1], [bestellt],
        [Lautsprecher], [USB-Lautsprecher], [5 V, 2 × 0.5 W], [1], [ausgewählt],
        [Anzeige], [Adafruit Mini 8×8 LED-Matrix mit Backpack], [I2C], [2], [bestellt],
        [Distanz], [Ultraschallsensor RCWL-1601], [2–450 cm], [1], [vorhanden],
        [Navigation (optional)], [IMU MPU-6050], [I2C (Anschluss auf PCB und MCU vorbereitet)], [1], [optional],
        [Bedienung], [Taster, Hauptschalter 12 V/20 A, Not-Aus 1 × NC], [–], [je 1], [ausgewählt],
      )
    },
    caption: [Komponentenliste (Stand 04.12.2026)],
  ) <tab-komponenten>
]

=== Energieversorgung <kap-energieversorgung>

// ┌ Text aus «Energieversorgung_V2.docx» (OneDrive Abgaben/Schlussdokumentation).
// │ Wortlaut übernommen, nur Rechtschreibung und Grammatik korrigiert. Technisch angepasst:
// │   – Kapitelverweise («Kapitel 4», «Kapitel Akku») als Typst-Verweise
// │   – Quellen (APA) im IEEE-Stil der Vorlage (quellen.bib, Abschnitt Energieversorgung)
// │   – Abschnitte 3.2 «Laufzeit» und 8 «Strombilanz» stehen unter @kap-berechnungen
// └ Bild- und Tabellenunterschriften aus dem Original bzw. aus den Zwischentiteln.

Auf Grundlage der ausgewählten Komponenten und der Systemarchitektur wurde ein Blockschaltbild zur Energieversorgung des Roboterhundes erstellt (@fig-energieversorgung). Mit diesem Blockschaltbild konnten überschlagsmässige Leistungs- und Stromberechnungen erstellt werden, um den Akku, die DC-DC-Wandler und den Motortreiber zu dimensionieren. Das Blockschaltbild und die Berechnungen sollen als Grundlage für das Erstellen eines Schemas dienen. Komponentenspezifische Daten stammen aus Datenblättern und Webshop-Angaben oder wurden in eigenen Messungen ermittelt bzw. angenommen und sind als solche gekennzeichnet. Für die Berechnungen wurden alle Komponenten miteinbezogen, die geplant oder optional sind. Über den Einbau der optionalen Komponenten wird in PREN2 definitiv entschieden.

==== Systemübersicht <kap-energie-uebersicht>

Ein LiFePO4-Akku speist über Sicherung und Strommessung (Shunt + INA228) bzw. alternativ Spannungsmessung zwei Zweige:

- *Lastzweig:* Bein- und Kopfservos über einen 7.2-V-Wandler, die H-Brücke der Antriebsräder direkt vom Akku sowie die Logikversorgung der H-Brücke über einen Spannungsteiler.
- *Steuerzweig:* Raspberry Pi, Raspberry Pi Pico, LED-Matrix, Schwanzservo und die angeschlossenen Geräte und Sensoren, versorgt über einen 5-V-Wandler.

Steuerung und Lasten haben getrennte Wandler. Dadurch soll das Störpotenzial der Servos und Motoren nicht direkt auf die Rechnerschiene wirken. Der Pico überwacht den Hauptschalter und liest dessen Zustand über ADC oder GPIO; die Hardware ist für beide Varianten ausgelegt, der Entscheid erfolgt in PREN2. Für die Überwachung der Akkukapazität wird sowohl die Hardware für den INA228-Stromsensor als auch für die direkte Spannungsmessung verbaut; welche Methode eingesetzt wird, wird ebenfalls in PREN2 entschieden (mehr dazu in @kap-energie-eingang). Über den Load-Switch kann der Pico die Versorgung von Pi und Pico geordnet abschalten.

// TODO(grafik-stil): draw.io-Blockschaltbild 1:1 übernommen. Am Ende im einheitlichen Stil
//   (library/diagramme.typ) neu zeichnen; Farben der Spannungsebenen als Legende beibehalten.
#figure(
  image("../assets/blockschaltbild-energieversorgung.png", width: 95%),
  caption: [Blockschaltbild der Energieverteilung],
) <fig-energieversorgung>

==== Spannungsebenen <kap-energie-spannungsebenen>

@tab-spannungsebenen zeigt die Spannungsschienen mit ihrer Erzeugung und ihren Verbrauchern.

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, 1fr, 1fr, 1fr),
      align: left + top,
      table.header([Schiene], [Erzeugung], [Verbraucher], [Bemerkung]),
      [*12.8 V (Akku)*], [LiFePO4 4S, ca. 10 bis 14.6 V je nach Ladezustand], [Eingang aller Wandler; H-Brücke der Antriebsmotoren direkt], [Spannung schwankt, daher softwaremässig Drehzahl der Antriebsmotoren begrenzen],
      [*7.2 V*], [Buck-Wandler 12 V auf 7.2 V, > 12 A (eigenes PCB)], [4 Beinservos; Kopfservo], [Beinservos und Kopfservo sind derselbe Typ],
      [*5 V*], [Buck-Wandler 12 V auf 5 V, 5 A], [Raspberry Pi, Pico, USB-Geräte, Kamera, LED-Matrix, Schwanzservo], [Schwanzservo (Micro-Servo) wird softwaremässig begrenzt],
      [*6 bis 12 V (Logik)*], [Spannungsteiler aus der Akkuspannung], [Logikversorgung (VD) der H-Brücke], [Teiler muss über den ganzen Akkubereich 6 bis 12 V liefern],
      [*3.3 V*], [3V3-Ausgang des Pico], [(INA228), (IMU), Ultraschallsensor, Encoder], [Kleine Ströme, direkt gespeist],
    )
  },
  caption: [Spannungsebenen],
) <tab-spannungsebenen>

==== Akku <kap-energie-akku>

Die Kenndaten des Akkus sind in @tab-akku zusammengefasst.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr),
      table.header([Parameter], [Wert]),
      [*Modell*], [EREMIT 12V 4Ah F2x4 LiFePO4-Akku mit BMS, XT-60-Stecker @eremit-12v-4ah],
      [*Typ*], [LiFePO4, 4S (nominal 12.8 V), mit integriertem BMS und Balancer],
      [*Kapazität*], [4 Ah],
      [*Strom*], [12 A dauernd, 20 A max., 40 A Puls],
      [*Ladestrom*], [max. 4 A (2 A empfohlen)],
      [*Energie*], [4 Ah × 12.8 V = 51.2 Wh],
      [*Spannungsbereich*], [ca. 10 bis 14.6 V (Annahme)],
      [*Schutz*], [Kurzschluss, Überladung, Tiefentladung, Überlast],
      [*Masse*], [ca. 80 × 74 × 38 mm],
    )
  },
  caption: [Kenndaten des Akkus],
) <tab-akku>

Die Laufzeit des Akkus ist unter @kap-ber-laufzeit berechnet. Für die Auslegung folgt aus den Kenndaten:

- Alle Wandler müssen im gesamten Bereich von ca. 10 bis 14.6 V arbeiten.
- Die Spannungskurve von LiFePO4-Akkus ist sehr flach. Der Ladezustand wird deshalb über die Ladungsmessung des INA228 bestimmt. Alternativ wird beim Unterschreiten einer in PREN2 durch Tests ermittelten Akkuspannung die Abschaltsequenz eingeleitet.
- Der Akku liefert 12 A dauernd und 20 A maximal @eremit-12v-4ah. Löst das BMS bei Überstrom aus, fällt alles gleichzeitig aus. Der Gesamtstrom wird daher durch zeitversetztes Anfahren der Servos und Stromgrenzen in der Software unter dem Dauerstrom von 12 A gehalten.

==== Eingangspfad und Überwachung <kap-energie-eingang>

#thema[Sicherung und Schutz am Eingang]
Das BMS schaltet bei Überlast ab und hat einen selbstheilenden Kurzschlussschutz. Daher wird voraussichtlich eine träge Hauptsicherung unterhalb der BMS-Grenze von 20 A eingesetzt (z. B. 15 A), um bei Kurzschluss oder Leitungsfehlern die Versorgung zu unterbrechen. Zusätzlichen Schutz bieten ein Verpolschutz mit Diode oder MOSFET und eine TVS-Diode am Akkueingang gegen Überspannung beim Einstecken und bei Rückspeisung der Motoren.

#thema[Ladezustand Akku]
Wie bereits im Abschnitt Akku (@kap-energie-akku) erwähnt, ist die Spannungskurve von LiFePO4-Akkus sehr flach. Daher wurden zwei Varianten ausgearbeitet, um den Ladezustand zu ermitteln: ein Stromsensor (INA228) sowie eine direkte Spannungsmessung am Akku. Für beide Varianten wird die Hardware verbaut; der definitive Entscheid, welche Methode genutzt wird, erfolgt in PREN2. Da der Stromsensor zusätzliche Hardware auf dem Eingangspfad darstellt, ist er in der grafischen Übersicht aufgeführt.

Bei der Stromsensor-Variante wird direkt hinter der Sicherung ein Shunt mit INA228 eingebaut, der den Gesamtstrom sowie die entnommene Ladung misst. Der INA228 hängt am I²C-Bus des Pico (3.3 V). Er dient der Akkuüberwachung und der Laufzeitprognose, damit bei kritischem Akkuzustand der Raspberry Pi heruntergefahren werden kann.

Der INA228 misst eine Shuntspannung von ±163.84 mV oder ±40.96 mV @ti-ina228. Ein Shunt von 2 mΩ wird eingesetzt: Bei 20 A (Maximalstrom des Akkus) fallen 40 mV ab, bei 40 A (Puls) 80 mV. Der Messbereich von ±163.84 mV wird also nicht überschritten. Die Verlustleistung beträgt bei 12 A ca. 0.3 W und bei 20 A ca. 0.8 W.

Die kostengünstigere Alternative benötigt keinen zusätzlichen Sensor. Über einen Spannungsteiler misst der Pico die Akkuspannung an seinem ADC (GP26/GP27, @kap-anhang-pinbelegung). Beim Unterschreiten einer Schwellspannung leitet der Pico das geordnete Herunterfahren des Raspberry Pi ein. Diese Schwellspannung muss im Betrieb durch Tests ermittelt und in der Software eingestellt werden.

#thema[Hauptschalter]
Der Hauptschalter trennt nur die Peripherie (Servos und Antriebe). Sein Zustand wird vom Pico über einen ADC oder einen Hilfskontakt (GPIO) gelesen. Die Hardware ist für beide Varianten ausgelegt; der Entscheid, welche Variante eingesetzt wird, erfolgt in PREN2. Der Schalter muss die auftretenden Ströme und den Einschaltstrom beim Laden der Wandlerkondensatoren aushalten. Dafür kommt ein Lastschalter infrage, der für 20 A Gleichstrom ausgelegt ist.

#thema[Load-Switch und kontrolliertes Herunterfahren]
Der Load-Switch liegt zwischen Akku und dem 5-V-Wandler von Pi und Pico. Er ist beim Einschalten standardmässig EIN. Die vorgesehene Abschaltsequenz wird folgendermassen implementiert:

+ Der Hauptschalter wird ausgeschaltet. Der Pico erkennt das über den ADC oder GPIO. Servos und Antriebe sind sofort stromlos.
+ Der Pico signalisiert dem Raspberry Pi, dass er herunterfahren soll. Das läuft nicht über das UART-Protokoll (@kap-schnittstellen).
  // TODO: Signalweg festhalten (z. B. GPIO-Leitung vom Pico zum Raspberry Pi).
+ Nach einer festgelegten Wartezeit öffnet der Pico den Load-Switch. Pi und Pico sind damit stromlos.

Dieselbe Sequenz soll bei Akku-Unterspannung ausgelöst werden, bevor das BMS hart abschaltet. Die Wartezeit und die Schwelle werden im Test am fertigen Roboter ermittelt.

==== Servoschiene 7.2 V <kap-energie-servos>

*Beinservos (4×) und Kopfservo (1×):* Alle fünf sind derselbe Typ, «Digital Servo 946R MG» @towerpro-mg946r. Im Betrieb wurden unter Last Einschaltspitzenströme bis ca. 2.5 A gemessen (@kap-test-motoren). Der Blockierstrom wurde etwas höher gemessen. Den Strombedarf zeigt @tab-strom-servos.

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, 1fr, 1fr),
      align: left + top,
      table.header([Verbraucher], [Spitzenstrom], [Quelle]),
      [*4 Beinservos*], [4 × 2.5 A = 10 A (im Betrieb ca. 4 × 2 A)], [Eigene Messung unter Last],
      [*Kopfservo*], [2.5 A (im Betrieb < 2 A)], [Eigene Messung unter Last],
      [*Summe Worst Case*], [ca. 12.5 A, Wandler wird auf > 12 A ausgelegt], [Alle Servos blockiert, unrealistisch],
    )
  },
  caption: [Strombedarf der Servoschiene],
) <tab-strom-servos>

Der 7.2-V-Buck-Wandler muss mindestens 12 A aushalten und wird vorläufig selbst als PCB gefertigt, um Kosten zu sparen und die Dimensionierung zu vereinfachen. Ob das Design als ein einzelnes PCB oder als zwei PCBs ausgeführt wird, wird in PREN2 entschieden. Funktioniert der Eigenbau nicht rechtzeitig, wird ein fertiger Wandler zugekauft.

==== Radantrieb <kap-energie-radantrieb>

#thema[Motoren]
Eingesetzt werden zwei Waveshare-Motoren DCGM-3865-12V-EN-240RPM mit Metallgetriebe und Hall-Encoder @waveshare-dcgm (@tab-radmotor). Die Encoder werden mit 3.3 V direkt vom Pico mit Spannung versorgt.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr),
      table.header([Parameter], [Wert]),
      [*Nennspannung*], [12 V],
      [*Leerlaufstrom*], [max. 0.15 A],
      [*Nennstrom*], [max. 1.0 A (Nennleistung 5.2 W, entspricht ca. 0.43 A)],
      [*Blockierstrom*], [bis 3.5 A (Blockiermoment mind. 8.5 kg·cm)],
    )
  },
  caption: [Kenndaten der Radmotoren],
) <tab-radmotor>

#thema[H-Brücke]
Die H-Brücke steuert beide Motoren. Gemäss dem Datenblatt des Treibers L298 ist sie für Motorspannungen bis 46 V und 2 A pro Kanal ausgelegt @st-l298 (Logikversorgung VD des Moduls 6 bis 12 V). Ausserdem sind Schutzdioden gegen die Rückspannung der Motoren auf dem Modul eingebaut.

Die Motoren ziehen blockiert bis 3.5 A, der Treiber ist für 2 A ausgelegt und hat keine eigene Strombegrenzung. Blockierte Räder werden daher in der Software über den Encoder erkannt: Kein Encoder-Signal trotz PWM führt zur Abschaltung.

Die Logikversorgung der H-Brücke erfolgt direkt über die Akkuspannung, die mittels Spannungsteiler auf eine tiefere Spannung zwischen 6 und 12 V gebracht wird. Der Teiler muss folgende Bedingung erfüllen: Die Spannung VD darf über den ganzen Akkubereich nicht unter 6 V (bei ca. 10 V Akkuspannung) und nicht über 12 V (bei 14.6 V Akkuspannung) liegen. Das Teilerverhältnis muss also bei etwa 0.6 bis 0.8 liegen.

#thema[Begrenzung auf 12 V]
Die H-Brücke hängt direkt am Akku. Bei einer Spannung von dauerhaft über 12 V würden die Antriebsmotoren eine höhere Drehzahl erreichen, mehr Strom ziehen und beschädigt werden. Eine softwareseitige Höchstdrehzahl verhindert eine Beschädigung.

==== Rechnerschiene 5 V und Sensoren 3.3 V <kap-energie-rechner>

Der 5-V-Wandler ist auf 5 A ausgelegt. Der grösste Verbraucher im 5-V-Pfad ist neben dem Raspberry Pi die LED-Matrix (@tab-strom-5v).

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (1fr, auto),
      table.header([Verbraucher], [Strom]),
      [*Raspberry Pi 4*], [bis 3 A],
      [*Lautsprecher*], [ca. 100 mA],
      [*Schwanzservo SG90* @towerpro-sg90], [< 1 A],
      [*Pico*], [klein, nicht gemessen],
      [*LED-Matrix*], [offen, wird gemessen],
      [*Summe Worst Case (ohne Pico und Matrix)*], [< 4 A, Reserve ca. 1 A],
    )
  },
  caption: [Strombedarf der 5-V-Schiene],
) <tab-strom-5v>

Die LED-Matrix wird laut Adafruit-Dokumentation direkt vom Pi gespeist. Ein maximaler Strom ist nicht angegeben. In einer Messung soll der genaue Wert ermittelt werden. Zusätzlich soll die Helligkeit per Software begrenzt werden, was den Strom begrenzen sollte.

Der Pi 4 drosselt sich bei einer Versorgung unter ca. 4.63 V @okdo-pi4. Beim Schwanzservo sorgen die softwaremässige Begrenzung und ein Stützkondensator am Servo dafür, dass Stromspitzen die Rechnerschiene nicht stören. Die Sensoren an 3.3 V haben kleine Ströme und werden direkt vom Pico gespeist.

==== Schutz- und Sicherheitskonzept <kap-energie-schutz>

Die Massnahmen zum Schutz der Energieversorgung sind in @tab-energie-schutz zusammengefasst.

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (1fr, 1fr),
      align: left + top,
      table.header([Massnahme], [Zweck]),
      [*Hauptsicherung (träge) unterhalb der BMS-Grenze von 20 A, ca. 15 A*], [Schutz von Leitungen und BMS],
      [*Verpolschutz und TVS am Akkueingang*], [Überspannung beim Einstecken, Rückspeisung],
      [*Elkos an Servoausgang und H-Brücke*], [Stromspitzen, Rückspeisung],
      [*Software-Stromgrenzen (und INA228)*], [Überstrom, Blockade, Laufzeitprognose],
      [*Hauptschalter, Load-Switch, geordnetes Herunterfahren*], [Dateisystem des Pi schützen, Last sofort trennen],
      [*Herunterfahren bei Akku-Unterspannung*], [Vor BMS-Abschaltung sauber beenden],
      [*Zeitversetztes Anfahren der Servos*], [Spitzenstrom auf der 7.2-V-Schiene senken],
    )
  },
  caption: [Schutz- und Sicherheitskonzept der Energieversorgung],
) <tab-energie-schutz>


== Software <kap-software>

=== Softwarekonzept <kap-softwarekonzept>

// ┌ Text aus «Software.docx» (OneDrive Abgaben/Schlussdokumentation), Abschnitt «Softwarekonzept».
// │ Wortlaut übernommen, nur Rechtschreibung und Grammatik korrigiert. Die Abschnitte
// │ «Sprach- und Gestenerkennung» und «Objekterkennung» des Dokuments stehen unter
// └ @kap-basis-erkennung.

Der Roboterhund soll auf Sprachbefehle und Handzeichen reagieren und einen Knochen im Suchfeld selbstständig finden. Dazu übernimmt der Raspberry Pi 4 die lokale Verarbeitung der Mikrofon- und Kameradaten sowie die Ablaufsteuerung. Die Ansteuerung der Motoren und Aktoren liegt beim Raspberry Pi Pico 2. Die beiden Rechner tauschen ihre Daten über UART aus (@kap-schnittstellen). Der Raspberry Pi übermittelt die Fahr- und Aktorbefehle und empfängt die Odometrie-Daten, mit denen er den zurückgelegten Weg für die Rückfahrt ins Startfeld aufzeichnet.


#thema[Softwaresubsysteme]
// Neu (Claude, 04.12.2026) auf Basis von pren-software (Branch «develop»), README und Architekturkonzept.
@fig-softwarearchitektur zeigt die Softwaresubsysteme. Auf dem Raspberry Pi laufen drei Python-Pakete: `dog-perception` erkennt Objekte (YOLO26n) und Gesten (MediaPipe) im Kamerabild, `dog-recorder` wandelt das Mikrofonsignal mit Vosk in Befehlswörter um, und `dog-core` enthält den Zustandsautomaten, die Suche, die Odometrie, die Ausgabe von Ton und LED-Matrix sowie die UART-Kommunikation zum Pico. Die Firmware des Pico ist in C geschrieben und übernimmt die Drehzahlregelung der Radmotoren, die PWM-Signale der Servos und das Einlesen der Sensoren. Im Simulator ersetzt der Sim-Host den Pico mit allen Sensoren und Aktoren; `dog-core` läuft dort unverändert (@kap-simulator).

#figure(
  include "../assets/softwarearchitektur.typ",
  caption: [Softwaresubsysteme auf Raspberry Pi und Pico],
) <fig-softwarearchitektur>

=== Erkennung von Objekten, Gesten und Sprache <kap-basis-erkennung>

#thema[Objekterkennung]
Für die Erkennung von Knochen, Personen und Schuhen kommt ein nachtrainiertes YOLO26n-Modell @ultralytics-yolo26 zum Einsatz (2.4 Mio. Parameter). Es ersetzt das ursprünglich getestete vortrainierte Modell YOLOE-26n @ultralytics-yoloe, da dieses den Knochen im Simulator und auf realen Spielfeldbildern nicht zuverlässig erkannte (@kap-test-knochenerkennung). Das neue Modell wurde auf 315 realen und 909 gerenderten Simulatorbildern trainiert; es wird im Simulator standardmässig geladen und für den Einsatz auf dem Raspberry Pi im NCNN-Format @tencent-ncnn vorgesehen (ein auf ARM-CPUs optimiertes Inferenz-Framework, siehe @kap-anhang-glossar). Die erkannten Objekte werden durch Bounding Boxes und Konfidenzwerte im Kamerabild lokalisiert.

Auf 76 realen Validierungsbildern erreicht das nachtrainierte Modell für die Klasse «Knochen» eine Precision von 0.983 und einen Recall von 0.986 (@kap-test-knochenerkennung).
#vor-risiko(
  ([Hohe Erkennungsrate für den Knochen im Simulator und auf realen Spielfeldbildern (@kap-test-knochenerkennung)], [Kompaktes Modell (2.4 Mio. Parameter) für lokale Ausführung im NCNN-Format auf dem Raspberry Pi], [Erkennt Knochen, Personen und Schuhe in einem gemeinsamen Modell]),
  ([Zusätzlicher Aufwand für Datenerfassung, Beschriftung und Nachtraining bei veränderten Bedingungen], [Inferenzzeit und CPU-Auslastung des nachtrainierten Modells auf dem Raspberry Pi 4 noch nicht abschliessend gemessen], [Geringere Erkennungsrate für Personen und Schuhe als für den Knochen]),
)

#thema[Gestenerkennung]
// Erster Absatz aus «Software.docx» (ersetzt den MS2-Text), nur Rechtschreibung und Grammatik korrigiert.
Die Gestenerkennung nutzt den MediaPipe Hand Landmarker @mediapipe, um 21 charakteristische Punkte einer Hand im Kamerabild zu bestimmen. Die Software setzt deren Koordinaten zur Position des Handgelenks und zur Grösse der Handfläche ins Verhältnis. Dadurch hat es weniger Einfluss auf die Zuordnung, wo die Hand im Bild erscheint und wie gross sie dort abgebildet ist. Dieser Prozess kann als Normalisierung der Daten gesehen werden. Ein mit eigenen Beispielen trainierter k-Nearest-Neighbors-Klassifikator unterscheidet anhand dieser Merkmale zwischen «Sitz», «Platz», «Auf» und sonstigen Handhaltungen. Gegen kurzzeitige Fehlzuordnungen dient ein Prüffenster von 0.75 Sekunden, in dem mindestens drei weitere Bilder dieselbe Geste bestätigen müssen.

MediaPipe wurde bereits auf einem Laptop getestet und aufgrund des geringen Rechenaufwands und der Qualität gegenüber MobileCLIP2-S2 @mobileclip bevorzugt.
#vor-risiko(
  ([Geringer Rechenaufwand im Vergleich zu MobileCLIP2-S2], [Verwendung derselben RGB-Kamera wie bei der Objekterkennung], [Gesten können durch eigene Logik definiert und angepasst werden]),
  ([Gestenerkennung wurde noch nicht auf dem Raspberry Pi 4 getestet], [Ähnliche Fingerstellungen können zu Fehlinterpretationen führen], [Zusätzlicher Implementierungsaufwand für die Unterscheidung der Gesten]),
)

#thema[Spracherkennung]
// Erster Absatz aus «Software.docx» (ersetzt den MS2-Text mit nur vier Befehlen), nur Rechtschreibung
// und Grammatik korrigiert.
Für die Spracheingabe ist das deutsche Vosk-Modell vosk-model-small-de-0.15 @vosk vorgesehen. Es wandelt das Signal des USB-Mikrofons fortlaufend in Text um, den die Software nach den geforderten Befehlswörtern «Hier», «Brav», «Sitz», «Platz», «Auf» und «Such» durchsucht. Entspricht ein Zwischenergebnis genau einem Befehlswort, kann die Software bereits vor Abschluss der Transkription darauf reagieren. In Tests erkannte Vosk die Befehle bei geringerer CPU-Auslastung als Whisper und Whistle. Das ist für den Raspberry Pi relevant, weil er gleichzeitig Kamerabilder für die Gestenerkennung verarbeitet.

Bei bisherigen Tests auf dem Raspberry Pi 4 konnte Vosk eine Audioaufnahme von 12.14 Sekunden innerhalb von 2.76 Sekunden verarbeiten. Dabei wurde durchschnittlich ungefähr ein CPU-Kern ausgelastet. Im Vergleich zu Whisper und Whistle benötigt Vosk somit deutlich weniger Rechenleistung (@kap-test-spracherkennung).
#vor-risiko(
  ([Geringer Rechenaufwand im Vergleich zu Whisper und Whistle], [Erfolgreiche Erkennung aller bisherigen Testwörter]),
  ([Erkennung über das Mikrofon im Livebetrieb noch nicht getestet], [Gleichzeitige Ausführung mit anderen Modellen könnte die CPU überlasten (@kap-test-cpu)]),
)

#thema[Zusammenspiel von Sprach- und Gestenerkennung]
// Aus «Software.docx», Abschnitt «Sprach- und Gestenerkennung», letzter Absatz.
Während der Roboter auf einen Befehl wartet, laufen beide Erkennungsverfahren parallel. Der Zustandsautomat übernimmt den ersten Befehl, der im aktuellen Zustand zulässig ist (@kap-ablaeufe). Ein gesprochenes «Sitz» löst damit denselben Zustandsübergang aus wie das entsprechende Handzeichen.

#thema[Objekterkennung bei «Such» und «Hier»]
Für «Such» und «Hier» ist das gemeinsame, nachtrainierte YOLO26n-Modell vorgesehen (@kap-test-knochenerkennung). Es erkennt die drei trainierten Zielklassen «Knochen», «Person» und «Schuh» und wird im NCNN-Format auf dem Raspberry Pi ausgeführt. Für jedes erkannte Objekt liefert der Detektor einen Begrenzungsrahmen im Kamerabild und einen Konfidenzwert.

Bei «Such» wählt die Steuerung die Knochenerkennung mit dem höchsten Konfidenzwert. Aus der horizontalen Lage der Bounding Box ergibt sich die Lenkkorrektur, und über eine aktive Kopfneigung (`head_tilt`, −20° bis +45°) bleibt der Knochen bei der Annäherung vertikal im Blickfeld. Wird der Rahmen breiter, reduziert die Steuerung die Fahrgeschwindigkeit; die unmittelbare Nähe wird über die vertikale Bildlage sowie einen Neigungswinkel ab 32° erkannt. Kurze Aussetzer der Erkennung (bis 6 Bilder) werden überbrückt; geht der Knochen länger verloren, startet eine aktive Wiederaufnahme (kurzes Zurücksetzen, Schwenks in Richtung der letzten bekannten Position und langsames Vorwärtsfahren, Timeout 15 s). Für «Hier» ist eine langsame Geradeausfahrt mit gesenktem Kopf vorgesehen. Der Befehl endet, wenn Schuhe ganz nahe detektiert werden oder nach einem festen Timeout.

Die Zustandsübergänge sind im Abschnitt «Abläufe und Zustände» (@kap-ablaeufe) beschrieben. Der Abschnitt «Simulator» (@kap-simulator) erläutert, wie sich die Befehlsannahme und die Knochensuche visualisieren und testen lassen.

=== Navigation <kap-basis-navigation>

Die Navigation des Roboters basiert primär auf einer Positionsschätzung durch Rad-Odometrie. Der Mikrocontroller erfasst dazu die Hall-Encoder der beiden Antriebsmotoren (zurückgelegte Strecken links und rechts) und übermittelt die Odometriedaten an den Raspberry Pi. Für den kleinen Such- und Aufenthaltsbereich der Aufgabenstellung genügt dieses Verfahren, um den zurückgelegten Weg aufzuzeichnen und nach dem Knochenfund ins Startfeld zurückzukehren. Die IMU (Beschleunigung und Drehrate) ist optional; die Hardware für ihren Anschluss auf dem PCB und am MCU wird jedoch bereitgestellt. Sollte Radschlupf die reine Rad-Odometrie zu stark verfälschen, kann sie in PREN2 als Backup zur Plausibilisierung und Stabilisierung der Richtungs- und Positionsschätzung eingesetzt werden.

Als Alternativen mit höherer Präzision wurden SLAM @slam-durrant-whyte und visuelles SLAM (V-SLAM) @vslam-taketomi getrennt betrachtet. Ein LiDAR-basiertes SLAM erfordert zusätzliche, kostspielige Sensorik und erhöht Gewicht sowie Platzbedarf im Rahmen des Budgets von CHF 500.– zu stark. Ein kamerabasiertes V-SLAM kommt zwar ohne Zusatzhardware aus, erfordert jedoch fortlaufende Merkmalsextraktion und Optimierung auf der CPU, die auf dem Raspberry Pi 4 bereits durch Objekt-, Gesten- und Spracherkennung stark ausgelastet ist (@kap-test-cpu), und reagiert empfindlich auf texturarme Bodenflächen wie das Spielfeld-Linoleum. Beide Verfahren bieten für das kleine, übersichtliche Spielfeld keinen ausreichenden Mehrwert.
#vor-risiko(
  ([Kostengünstig und ohne zwingende Zusatzsensorik umsetzbar], [Geringer Rechenaufwand auf dem Raspberry Pi], [Optionale IMU als Backup bei Radschlupf vorgesehen]),
  ([Drift bei Radschlupf oder unebenem Boden kann die Rückkehrgenauigkeit ins Startfeld beeinträchtigen],),
)

== Abläufe und Zustände <kap-ablaeufe>

// Ablaufdiagramm neu (Claude, 04.12.2026) aus dem Abschnitt «Zustandsbasierter Ablauf» und der Aufgabenstellung.

@fig-ablaufdiagramm zeigt den Ablauf eines Wettbewerbslaufs mit dem Suchauftrag. Die übrigen Befehle werden in den Bereitschaftszuständen angenommen, ausgeführt und quittiert. Die Zustände und Übergänge im Detail beschreibt @kap-zustandsablauf.

#figure(
  include "../assets/ablaufdiagramm.typ",
  caption: [Ablauf eines Wettbewerbslaufs (Suchauftrag)],
) <fig-ablaufdiagramm>

// ┌ Texte aus «Core und StateMachine.docx» (OneDrive Abgaben/Schlussdokumentation).
// │ Wortlaut übernommen, nur Rechtschreibung und Grammatik korrigiert.
// │ Quelle zu Behavior Trees (im Original als Link im Text): @pytrees-intro.
// └ Grafiken 1:1 übernommen, Bildunterschriften neu (im Original keine).

=== Steuerungskonzept <kap-steuerungskonzept>

Für die Verhaltenssteuerung wurde eine Zustandsmaschine gewählt, da sich die Aufgabenstellung offensichtlich in Zustände und festgelegte Übergänge gliedern lässt. Situationen wie das Warten auf Befehle, die Suche und die Rückkehr bestimmen, welche Handlungen möglich sind. Die Zustandsmaschine bildet diese Zusammenhänge ausdrücklich ab und macht die vorgesehenen Abläufe nachvollziehbar.

Als Alternative wurden Behavior Trees betrachtet. Sie unterstützen die hierarchische Zusammensetzung von Verhaltensweisen und deren flexible Priorisierung @pytrees-intro. Für die vorgegebenen Aufgabenfolgen bietet diese Flexibilität keinen entscheidenden Mehrwert. Zudem verfügt das Team bereits über Erfahrung mit Zustandsmaschinen, während Behavior Trees zusätzliche Einarbeitung erfordert hätten. Die Übereinstimmung mit der Aufgabe und das vorhandene Wissen sprechen deshalb für die gewählte Lösung.

=== Zustandsbasierter Ablauf <kap-zustandsablauf>

Die Grundidee besteht darin, Befehle abhängig von der aktuellen Situation des Roboters zu beurteilen. Dazu ist jeweils ein Zustand aktiv, der die zulässigen Reaktionen festlegt. Ein Zustandswechsel wird durch ein Ereignis ausgelöst: entweder durch einen Bedienbefehl (Sprache oder Geste), durch eine Kameraerkennung oder durch den Fortschritt einer laufenden Aufgabe.

Der Suchauftrag verdeutlicht dieses Prinzip. Ein stehender Roboter kann nach dem Befehl «Such» direkt mit der Suche beginnen. Im Sitzen oder Liegen muss er zunächst aufstehen. Anschliessend dreht er sich um, sucht den Knochen und fährt ihn an. Nach der Signalisierung des Fundes kehrt er ins Startfeld zurück und nimmt die vorgesehene Ausrichtung ein.

Ein angenommener Auftrag wird vollständig bearbeitet, bevor weitere Bedienbefehle zur Ausführung angenommen werden. Die Befehlsannahme ist auf die dafür vorgesehenen Bereitschaftszustände beschränkt. Dadurch bleibt die Reihenfolge der Teilaufgaben erhalten.

Umgesetzt ist der Zustandsautomat in `dog-core` mit der Python-Bibliothek `python-statemachine`. Die implementierten Zustände sind `startup`, `standing_idle`, `searching`, `found`, `returning`, `sitz`, `platz`, `perform_auf`, `perform_brav` und `perform_hier` sowie die Aufsteh-Übergangszustände `auf_before_such`, `auf_before_brav` und `auf_before_hier`. Zustandswechsel und Erkennungen werden im Programm-Log protokolliert. Aus dem Code lässt sich zudem die UML-Darstellung der Zustandsmaschine erzeugen (@fig-zustandsdiagramm-uml im Anhang). Der aktuelle Zustand wird im Simulator live angezeigt (@kap-simulator); eine nachträgliche Wiedergabe von Läufen über Rerun (@kap-variante-spass) ist noch nicht umgesetzt und für PREN2 vorgesehen.

Das Zustandsdiagramm (@fig-zustandsdiagramm) zeigt die zulässigen Übergänge im erfolgreichen Normalablauf, dem sogenannten Happy Path. Es dient als gemeinsame Grundlage, um die Vollständigkeit und die fachliche Reihenfolge der Abläufe zu überprüfen.

// TODO(grafik-stil): Zustandsdiagramm 1:1 aus dem Word übernommen (eigener Stil, Schrift Inter).
//   Farben am Ende mit library/diagramme.typ abgleichen.
#figure(
  image("../assets/zustandsdiagramm-uebersicht.png", width: 100%),
  caption: [Zustandsdiagramm der Ablaufsteuerung (Happy Path)],
) <fig-zustandsdiagramm>

#vor-risiko(
  ([Zustände und Übergänge übersichtlich und nachvollziehbar], [UML-Zustandsdiagramm für die Dokumentation aus dem Code generierbar], [Prozessschritte, Befehlserkennung und Suche werden im Simulator visualisiert (Anforderung 6.01)]),
  ([Fehler- und Ausnahmefälle ausserhalb des Happy Path noch nicht vollständig abgebildet (Wiederaufnahme bei Knochenverlust in «searching» ist umgesetzt, übrige Störfälle für PREN2 offen)],),
)

== Schnittstellen <kap-schnittstellen>

// Stand 18.12.2026: binäres UART-Protokoll, mit der Elektronik vereinbart («UART_PROTOCOL.docx»).
// Ersetzt das JSON-Protokoll aus Meilenstein 3. dog-core und der Pico-Emulator sprechen noch JSON (siehe @kap-anhang-simulator).

Die zentrale Kommunikationsschnittstelle zwischen den beiden Rechnern (Raspberry Pi 4 und Raspberry Pi Pico 2) ist die serielle UART-Verbindung (Raspberry Pi UART0 auf GPIO14/15 ↔ Pico UART1 auf GP4/GP5; alternativ über USB möglich). Die vollständige Pinbelegung aller Anschlüsse steht im Anhang (@kap-anhang-pinbelegung).

#thema[UART-Protokoll Raspberry Pi ↔ Pico]
Die Kommunikation läuft mit 115200 Baud im Format 8N1. Auf Vorschlag der Elektronik werden feste Binärframes übertragen, die der Pico direkt aus dem UART-Buffer in ein C-Struct kopieren kann. Der Raspberry Pi übersetzt intern zwischen seinen eigenen Datenstrukturen und diesen Frames, auf dem Pico ist also kein Parsen nötig.

Jeder Frame besteht aus dem Startbyte `0xA5`, einem Typbyte (`0x01` Befehl, `0x81` Telemetrie), dem Struct und einer CRC-8 (Polynom `0x07`) über Typ und Struct. Die Daten liegen in Little Endian und ohne Füllbytes (`packed`) vor, Flags sind feste Bitmasken. Startbyte und CRC erlauben es dem Empfänger, nach einem verlorenen Byte wieder Tritt zu fassen: Er wartet auf `0xA5`, nimmt die Länge aus dem Typ und prüft die CRC. Stimmt sie nicht, sucht er ein Byte weiter.

Der Raspberry Pi sendet alle 50 ms den vollständigen Sollzustand (@tab-uart-befehle), auch wenn sich nichts geändert hat. Radgeschwindigkeiten und Kopfneigung gelten immer und sofort. Zum Lenken schickt der Raspberry Pi unterschiedliche Sollwerte für das linke und das rechte Rad, zum Drehen an Ort gegenläufige. Der Pico regelt damit nur zwei Drehzahlen und braucht keine Kinematik. Die Auflösung von 0.1 min#super[−1] entspricht beim 80-mm-Rad 0.04 cm/s und reicht auch für die langsame Fahrt beim Knochen.

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, auto, 1fr),
      align: left + top,
      table.header([Feld], [Typ], [Bedeutung]),
      [`speed_left`], [`int16`], [Sollgeschwindigkeit linkes Rad in 0.1 min#super[−1], positiv vorwärts],
      [`speed_right`], [`int16`], [Sollgeschwindigkeit rechtes Rad in 0.1 min#super[−1], positiv vorwärts],
      [`head_tilt`], [`int8`], [Kopfneigung in 0.5°, −80 bis +100 (−40° bis +50°), positiv nach unten],
      [`flags`], [`uint8`], [Bit 0 `LEGS_FRONT`, Bit 1 `LEGS_BACK`, Bit 2 `BRAV`, Bit 3 `SIGNAL_FOUND`],
      [`seq`], [`uint8`], [Transaktionsnummer, +1 bei jedem Frame],
    )
  },
  caption: [UART-Befehl vom Raspberry Pi an den Pico (`Instructions_t`)],
) <tab-uart-befehle>

Für das Verhalten des Pico gelten folgende Regeln:

- *Haltungen:* Die beiden Bein-Bits kodieren vier feste Haltungen: 00 «Auf», 01 «Sitz», 10 Vorderbeine runter, 11 «Platz». Die Servowinkel pro Haltung legt die Firmware fest.
- *Stopp:* Einen eigenen Stopp-Befehl gibt es nicht. Beide Radgeschwindigkeiten auf 0 bremsen die Räder mit Rampe, die Servos bleiben in ihrer Haltung.
- *Einmal-Befehle:* `BRAV` und `SIGNAL_FOUND` starten, wenn das Bit von 0 auf 1 wechselt. Bleibt das Bit auf 1, passiert nichts weiter. Der Raspberry Pi setzt es für einige Frames und danach wieder auf 0.
- *Watchdog:* Kommt 500 ms lang kein gültiger Frame, stoppt der Pico die Räder. So bleibt der Roboter stehen, wenn der Raspberry Pi abstürzt oder die Verbindung unterbrochen ist.

Die Neutralstellung des Kopfs (0) entspricht dem CAD, die Kamera ist dort bereits um 20° nach unten geneigt. Der Raspberry Pi braucht bis 35° nach oben, um die Person und ihre Gesten zu sehen, und bis 45° nach unten für den Knochen direkt vor der Schnauze. Mit Reserve ergibt sich der Bereich von −40° bis +50°. Im Simulator wurde dafür ein Moment von 1.0 Nm bei einem geschätzten Kopfgewicht von 0.25 kg angenommen.
// TODO: Kopfgewicht am echten Kopf prüfen und bestätigen, dass der Servo 1.0 Nm im ganzen Bereich schafft.

Der Pico sendet alle 50 ms die Messwerte (@tab-uart-telemetrie), auch im Stillstand. Der Raspberry Pi zeichnet daraus Position und Richtung für die Rückkehr ins Startfeld auf (@kap-basis-navigation). Die Radwege sind vorzeichenbehaftet, weil der Roboter auch rückwärts fährt.

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, auto, 1fr),
      align: left + top,
      table.header([Feld], [Typ], [Bedeutung]),
      [`dist_left`], [`int16`], [Gesamtweg des linken Rads seit Start in mm, positiv vorwärts],
      [`dist_right`], [`int16`], [Gesamtweg des rechten Rads seit Start in mm, positiv vorwärts],
      [`ultrasonic`], [`uint16`], [Ultraschalldistanz in mm, `0xFFFF` ohne Echo],
      [`ack_seq`], [`uint8`], [`seq` des zuletzt empfangenen Befehls],
    )
  },
  caption: [UART-Telemetrie vom Pico an den Raspberry Pi (`SensorData_t`)],
) <tab-uart-telemetrie>

Ein Befehlsframe umfasst 10 Byte, ein Telemetrieframe 10 Byte. Bei je 20 Hz sind das zusammen 400 Byte/s, rund 3.5 % der Kapazität der Leitung von etwa 11.5 kB/s bei 115200 Baud.

== Berechnungen <kap-berechnungen>

// Abschnitte «Beinantrieb» und «Fahrgeschwindigkeit» neu (Claude, 04.12.2026): Zusammenfassung aus dem
// Versuchsbericht Beinprüfstand bzw. Rechnung aus den Motordaten (@tab-radmotor).

=== Beinantrieb <kap-ber-beinantrieb>

Die Beine heben den Körper aus Torso und Kopf mit rund 1.5 kg (@tab-gewicht). Mit Sicherheitsfaktor 2 wurde der Antrieb auf 3 kg ausgelegt, also auf 7.4 N pro Bein. Die NX-Simulation ergibt dafür ein maximales Moment von 862 N·mm am Servo, unter dem Haltemoment des Digital Servo 946R MG von 1.52 Nm bei 7.2 V @towerpro-mg946r. Im Prüfstand hob das Bein 9.8 bis 13.7 N; umgerechnet entspricht das 1.14 bis 1.60 Nm und damit dem Bereich des Haltemoments (@kap-test-bein-auswertung). Beim Aufstehen fliessen kurzzeitig rund 2.6 A, danach rund 0.25 A zum Halten. Diese Werte gehen in die Strombilanz ein (@kap-ber-strombilanz).

=== Fahrgeschwindigkeit <kap-ber-geschwindigkeit>

Mit der Leerlaufdrehzahl der Radmotoren von 240 min#super[−1] und einem Raddurchmesser von 80 mm beträgt die theoretische Höchstgeschwindigkeit:

$ v_max = pi dot d dot n = pi dot 0.08 "m" dot 240 / (60 "s") approx 1.0 "m/s" $

Für die Mindestgeschwindigkeit von 0.5 m/s (Anforderung 1.12) genügt damit eine Drehzahl von rund 120 min#super[−1], also etwa die Hälfte der Leerlaufdrehzahl. Für Suchweg und Rückkehr von je rund 5 m ergibt sich bei 0.5 m/s eine reine Fahrzeit von 20 s, was innerhalb der 2 min für den Suchvorgang (Anforderung 2.04) Reserve für Drehen und Suchen lässt.
// TODO: Drehzahl unter Last (Masse 2.4 kg, Rollwiderstand) messen und hier bestätigen.

// ┌ Abschnitte «Laufzeit» (3.2) und «Strombilanz» (8) aus «Energieversorgung_V2.docx».
// └ Wortlaut übernommen, nur Rechtschreibung und Grammatik korrigiert.

=== Laufzeit des Akkus <kap-ber-laufzeit>

Ein gesamter Lauf dauert laut Aufgabenstellung etwa 4 Minuten @aufgabe. Bei 100 W Dauerleistung würde das 6.7 Wh entsprechen, also etwa 13 % der nominalen Energie von 51.2 Wh (@tab-akku). Auch unter Volllast mit allen Verbrauchern im Dauerbetrieb (ca. 10 A × 12.8 V ≈ 128 W) reicht die Energie für etwa 24 Minuten. Für den Wettbewerb ist die Kapazität damit voraussichtlich ausreichend. Massgebend sind eher Tests und Inbetriebnahme mit längeren Betriebszeiten.

=== Strombilanz <kap-ber-strombilanz>

@tab-strombilanz zeigt die akkuseitigen Ströme bei 12.8 V mit einem angenommenen Wandlerwirkungsgrad von 90 %.

#figure(
  {
    set text(size: 8.5pt)
    set par(justify: false)
    table(
      columns: (1.4fr, auto, 1fr, 1.2fr, 1fr),
      align: left + top,
      table.header([Verbraucher], [Spannung], [Betrieb unter Last], [Worst Case], [Akkustrom (Betrieb / Worst Case)]),
      [*4 Beinservos und Kopfservo*], [7.2 V], [ca. 10 A (4 × 2 A + < 2 A)], [12.5 A (5 × 2.5 A), Wandler > 12 A (Rechnung mit 12 A)], [6.3 A / 7.5 A],
      [*2 Radmotoren*], [12 V], [< 2 × 1 A = 2 A], [2 × 3.5 A = 7 A (blockiert)], [2 A / 7.0 A],
      [*5-V-Schiene (Pi, Pico, Lautsprecher, Schwanzservo, LED-Matrix)*], [5 V], [ca. 4 A (Schätzung)], [5 A (Wandlergrenze)], [1.67 A / 2.2 A],
      [*Summe*], [], [], [], [*ca. 10 A / ca. 16.7 A*],
    )
  },
  caption: [Strombilanz (akkuseitig, Wirkungsgrad der Wandler 90 %)],
) <tab-strombilanz>

Im Betrieb unter Last liegt der Akkustrom unter 10 A und damit auch unter dem Dauerstrom von 12 A, da nie alle Verbraucher gleichzeitig angesteuert werden. Im Worst Case, bei dem alle Servos und beide Motoren blockieren, steigt er auf ca. 16.7 A. Das liegt über dem Dauerstrom, aber unter den 20 A maximal und weit unter den 40 A Puls des Akkus. Das ist ein theoretischer Grenzfall. Die Software begrenzt den Strom trotzdem, indem sie Beine und Räder nicht gleichzeitig unter Last setzt und blockierte Antriebe abschaltet. Die Mittelwerte für die Laufzeit müssen gemessen werden.

== Simulator <kap-simulator>

// ┌ Abschnitt neu geschrieben (Claude, 04.12.2026) auf Basis der Simulator-Dokumentation im
// │ Software-Repo (pren-software, Branch «develop»: docs/simulator/*, docs/concepts/*, docs/adr/*,
// │ PR #4 und #5). Ersetzt den Konzepttext aus MS2 («Python oder Web», «Erkennungsrate nachgebildet»).
// └ Die ausführliche Softwarearchitektur steht im Anhang (@kap-anhang-simulator).

Die Aufgabenstellung verlangt einen Simulator, der die Prozessschritte, vor allem die Befehlserkennung und das Auffinden des Knochens, sichtbar macht und die Entwicklung der Software ohne Hardware ermöglicht @aufgabe. Eine erste lauffähige Version ist auf Meilenstein 3 gefordert. Der Simulator ersetzt dafür den Körper und die Umgebung des Roboters. Das «Gehirn», die Software dog-core mit Ablauflogik und Erkennung, ist dasselbe Programm, das später auf dem Raspberry Pi läuft. Der Simulator ist damit ein einfacher digitaler Zwilling: Die Steuerlogik wird gegen ein Modell des Roboters getestet, bevor dieser gebaut ist (Software-in-the-Loop). Die Softwarearchitektur ist im Anhang dokumentiert (@kap-anhang-simulator).

=== Aufbau und Austauschgrenze <kap-basis-simulation>

Der Simulator besteht aus drei Teilen, die auf einem Laptop laufen (@fig-simulator-architektur):

- *dog-core:* die Software des Roboters (Ablauflogik, Objekt-, Gesten- und Spracherkennung). Sie wird unverändert ausgeführt, inklusive der trainierten Modelle.
- *Sim-Host:* ein Python-Programm, das die Hardware ersetzt. Die Physik-Engine MuJoCo @mujoco simuliert Roboter und Spielfeld. Ein Emulator bildet die Firmware des Pico 2 nach und ist über einen virtuellen seriellen Port mit dog-core verbunden. Die Kamera des Hundes wird aus der 3D-Szene gerendert.
- *Browser-Viewer:* eine Webseite mit three.js @threejs, die den Zustand der Simulation darstellt und Bedienbefehle an den Sim-Host schickt. Der Viewer simuliert selbst nichts.

#figure(
  include "../assets/simulatordiagramm.typ",
  caption: [Aufbau des Simulators: dog-core läuft unverändert, der Sim-Host ersetzt die Hardware.],
) <fig-simulator-architektur>

Die Austauschgrenze zwischen Simulator und Roboter liegt beim UART-Protokoll zwischen Raspberry Pi und Pico (@kap-schnittstellen). dog-core sendet dieselben Befehle und erhält dieselben Messwerte wie auf dem Roboter. Kamera und Mikrofon öffnet dog-core über dieselben Aufrufe. @tab-simulator-ersatz zeigt, was der Simulator jeweils ersetzt. Die Ablauflogik (@kap-zustandsablauf) bleibt damit unverändert, egal ob simulierte oder echte Komponenten angeschlossen sind (Anforderung 6.02). Auch Mischformen sind möglich, z. B. echte Webcam und echtes Mikrofon mit simuliertem Antrieb und gerenderter Hundekamera.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr, 1fr),
      align: left,
      table.header([Teil], [Roboter], [Simulator]),
      [Körper, Motoren, Sensoren], [Hardware], [MuJoCo-Modell aus den CAD-Teilen],
      [Firmware], [C-Programm auf dem Pico 2], [Pico-Emulator im Sim-Host],
      [UART-Verbindung], [serielle Schnittstelle des Raspberry Pi], [virtueller serieller Port],
      [Kamera und Objekterkennung], [Kameramodul, YOLO-Modell von dog-core], [gerenderte Hundekamera (640 × 480, 30 Bilder/s), dasselbe YOLO-Modell],
      [Gestenerkennung], [Kameramodul, MediaPipe und kNN-Klassifikator], [Webcam des Laptops, dieselben Modelle],
      [Spracherkennung], [USB-Mikrofon, Vosk], [Mikrofon des Laptops oder Sprach-Buttons, dasselbe Modell],
    )
  },
  caption: [Was der Simulator ersetzt und was gleich bleibt],
) <tab-simulator-ersatz>

=== Spielfeld und Robotermodell <kap-simulator-modell>

Das Spielfeld entspricht der Skizze der Aufgabenstellung @aufgabe: Startfeld von 20 × 50 cm in der Mitte eines Interaktionskreises mit 1.5 m Radius, dahinter das Suchsegment mit 30° Öffnung bis 5 m und je eine Pylone an den äusseren Ecken. Boden und Knochen sind dem realen Spielfeld nachgebildet, damit die Objekterkennung auf den gerenderten Bildern realistisch arbeitet. Der Boden ist eine Textur, die aus Fotos des Linoleumbodens erstellt wurde. Der Knochen ist ein 3D-Scan des echten Knochens, auf die Wettbewerbsgrösse von 21 cm skaliert.

Die Beine des Roboters sind aus den STL-Dateien des Beinprüfstands aufgebaut (@kap-test-beinpruefstand): Jedes Bein ist ein Viergelenk aus Grundplatte, Antriebsstütze, Koppel und Bein, angetrieben von einem Servo MG946R (1.3 Nm). Die vorderen Räder (Durchmesser 80 mm, Radius 40 mm) sind angetrieben, hinten stützen passive Omni-Wheels mit je 24 freien Rollen. Kamera (20° nach unten geneigt, über das Kopfneigegelenk `neck_tilt` zusätzlich schwenkbar), IMU, Radencoder und Ultraschallsensor sind im Modell enthalten. Die Haltungen «Auf», «Sitz», «Platz» und «Vorderbeine runter» werden über die Servowinkel eingestellt. Ein Skript zerlegt den STL-Export der CAD-Baugruppe in die beweglichen Teile und baut daraus das Modell. Die Gelenkpunkte sind dabei von Hand aus den Bohrungen gemessen. Ändert sich die Geometrie, müssen diese Punkte und allenfalls die Regeln zur Zuordnung der Teile nachgeführt werden.

// TODO: Rumpf, Kopf, Schwanz, Massen und Federrate sind noch Annahmen aus der Skizze (Gesamtmasse
//       im Modell 2.8 kg bei angenommener PLA-Dichte 1250 kg/m³). Nach Freigabe des CAD-Modells nachführen.

=== Bedienung und Visualisierung <kap-simulator-viewer>

@fig-simulator-viewer zeigt den Viewer. Er macht sichtbar, was der Roboter erkennt, in welchem Zustand er ist und warum er entscheidet:

- *Laufuhr:* Sie startet mit dem Befehl «Such» und zeigt für jede Phase (Befehle, Suche, Gefunden, Rückkehr) eine Zwischenzeit. Überschreitet die Suche die zwei Minuten der Aufgabenstellung, wird sie rot.
- *Szene und Hundekamera:* die 3D-Welt mit den wahren Positionen und daneben das Bild, das die Objekterkennung von dog-core erhält. Gestrichelt ist die wahre Lage der Objekte eingezeichnet, grün die von YOLO erkannten Boxen mit Konfidenz.
- *Webcam:* das Bild, das die Gestenerkennung sieht.
- *Protokoll:* jede Logzeile von dog-core, Sim-Host und UART, filter- und durchsuchbar.
- *Bedienung:* Sprach-Buttons für die Befehle (Such, Hier, Sitz, Platz, Auf, Brav), Knochen und Person per Klick platzieren oder den Knochen zufällig im Suchsegment ablegen, Licht verändern, Haltungen und Pico-Befehle direkt auslösen, Not-Aus und Reset.

Befehle und Knochenposition sind damit frei einstellbar (Anforderung 6.04).

#figure(
  image("../assets/simulator-viewer.jpg", width: 100%),
  caption: [Browser-Viewer des Simulators: Laufuhr, 3D-Szene, Hundekamera mit Erkennungen, Bedienung und Protokoll],
) <fig-simulator-viewer>
// TODO(grafik-stil): Screenshot aus der Simulator-Doku (800 × 500 px) übernommen. Für die Abgabe einen
//       Screenshot in höherer Auflösung während einer Suche (grüne Box um den Knochen) erstellen.

=== Entwicklung seit Meilenstein 2 <kap-simulator-entwicklung>

Im Oktober war ein 2D-Simulator in Python geplant, ein Prototyp mit Pygame wurde erstellt. Am 06.11.2026 entschied das Team, den Simulator als 3D-Webanwendung umzusetzen, weil nur eine 3D-Szene zeigt, was die Kamera des Roboters sieht. Am 19.11.2026 kam die Physik-Engine MuJoCo dazu: Das Team wollte sehen, wie sich Servolasten, Federn und Kippen verhalten, was ein einfaches Bewegungsmodell nicht zeigt. Weil dog-core bereits über das UART-Protokoll mit dem Pico spricht, wurde der Simulator hinter dieses Protokoll gesetzt. Physiksimulatoren für Robotik-Lernen wie ManiSkill wurden verworfen, da sie keinen Browser unterstützen und auf GPUs ausgelegt sind. Die Entscheide sind im Anhang aufgeführt (@tab-simulator-entscheide).

=== Nutzen des Simulators <kap-simulator-nutzen>

// Entwurf (Claude), zum Prüfen.
Der Simulator macht die Erkennung testbar, bevor die Hardware existiert. Ein Beispiel ist die Knochenerkennung: Im Simulator zeigte sich, dass das vorgesehene Modell YOLOE-26n den Knochen auf dem Spielfeld kaum erkennt. Daraufhin wurde ein eigenes Modell trainiert, teilweise mit Bildern aus dem Simulator. Ein Prüfstand im Simulator vergleicht Modellversionen auf denselben 1000 Bildern. Die Trefferquote stieg dort von 2 % auf 97 % (@kap-test-knochenerkennung).

Weitere Erkenntnisse, die ohne Hardware gewonnen wurden:

- *Ablauflogik:* Im Simulator zeigte sich, dass der Zustand «Suchen» den Roboter ursprünglich dauerhaft anhielt, wenn der Knochen nach dem ersten Sehen in einzelnen Bildern fehlte. Daraufhin wurden eine Aussetzer-Überbrückung (6 Bilder), eine aktive Kopfneigung (`head_tilt`) zur Verfolgung im Nahbereich sowie eine 15-s-Wiederaufnahmesequenz implementiert.
- *Schnittstelle:* Der UART-Code von dog-core lief unverändert gegen den Simulator und deckte dabei einen Fehler in der Zeilenaufteilung des simulierten seriellen Ports auf. Die JSON-Telemetrie des Simulators umfasst rund 130 bis 150 Byte. Bei 20 Hz sind das höchstens rund 3 kB/s, weit unter den rund 11.5 kB/s der UART-Verbindung bei 115200 Baud. Der virtuelle Port des Simulators hat keine Bandbreitengrenze, die Auslastung der echten Leitung lässt sich so aber vorab rechnerisch prüfen.
- *Sensorik:* Die Kamera allein erkennt nicht, wann der Roboter beim Knochen ist, weil ein angeschobener Knochen im Bild bleibt. Ein waagrecht ausgerichteter Ultraschallsensor in der Brust misst über den flachen Knochen hinweg. Um 45° nach unten geneigt erfasst er ihn kurz vor dem Roboter. Damit beendet dog-core die Suche. Ob der echte Sensor den Knochen so erfasst, muss am Roboter geprüft werden.
- *Mechanik:* Das CAD-Modell enthält keine Federn. Im Stand («Auf») hält ein vorderer Beinservo im Modell 0.38 Nm, knapp 30 % seines Haltemoments von 1.3 Nm. Mit gesenkten Vorderbeinen sind es 0.68 Nm, rund die Hälfte. Springt ein Servo ungebremst um einen grossen Winkel, kann das Viergelenk in die überkreuzte Lage durchschlagen. Das Modell hat dafür einen Anschlag am Kniegelenk, am echten Bein ist ein mechanischer Anschlag zu prüfen. Bremst die H-Brücke die Räder, während sich die Beine bewegen, blockieren die Servos, weil die Räder beim Spreizen der Beine abrollen müssen. Der Emulator fährt die Servos deshalb mit Rampe und lässt die Räder frei rollen, solange sich die Beine bewegen.

// TODO: Servolasten beruhen auf geschätzten Massen (Rumpf 2.0 kg, Kopf 0.25 kg, gedruckte Teile mit
//       PLA 1250 kg/m³, Gesamtmasse im Modell 3.4 kg). Lage und Neigung des Ultraschallsensors sind angenommen,
//       er ist im CAD noch nicht enthalten. Mit der Mechanikgruppe prüfen.

Damit unterstützt der Simulator die drei Ziele der Aufgabenstellung: Risiken werden früh erkannt (Erkennung, Schnittstelle, Knochenberührung), Material und Kosten werden gespart, weil Fehler vor dem Bau gefunden werden, und Abläufe wie die Suche lassen sich wiederholt unter gleichen Bedingungen prüfen.

=== Grenzen und Ausblick <kap-simulator-grenzen>

Die erste Version zeigt die Befehlserkennung und die Knochensuche mit dem echten dog-core. Für PREN2 sind die Aufzeichnung und Wiedergabe von Läufen (Anforderung 6.03), ein Szenario-Modus mit automatischer Bewertung und eine Live-Ansicht des realen Roboters vorgesehen. Bekannte Probleme der ersten Version sind die noch falsche Fundgeste, das Anprallen am Knochen beim Zurückgehen und der Befehl «Hier», der zugunsten von «Such» bewusst zurückgestellt wurde (@tab-known-issues).
#vor-risiko(
  ([Gleicher Code für Ablauflogik und Erkennung in Simulator und Roboter], [Echte Erkennungsmodelle laufen auf gerenderten Bildern, Webcam und Mikrofon],[CAD-Modell kann angepasst werden], [Befehle und Knochenposition frei einstellbar]),
  ([Gerenderte Bilder unterscheiden sich von echten Kamerabildern; Ergebnisse der Objekterkennung im Simulator gelten nur mit Prüfung auf echten Bildern (@kap-test-knochenerkennung)], [Robotermodell teils mit geschätzten Werten, muss mit der Mechanik nachgeführt werden], [Virtueller Port hat keine Bandbreitengrenze, Engpässe der echten UART-Verbindung zeigen sich nicht], [Aufzeichnung und Wiedergabe von Läufen erst in PREN2]),
)
