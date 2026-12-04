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

// TODO: Übersichtszeichnung / Übersichtsmodell inkl. wichtigster Dimensionen, Kontextdiagramm.

== Mechanik <kap-mechanik>

=== Fortbewegung <kap-basis-fortbewegung>

Der Roboterhund bewegt sich auf vier Beinen fort, an deren Enden je ein Rad sitzt. Die eigentliche Fortbewegung erfolgt rollend über die Räder, während die Beine für die Höhenverstellung und die Körperhaltungen «Sitz», «Platz» und «Auf» genutzt werden. Gelenkt wird über unterschiedliche Raddrehzahlen der linken und rechten Seite (Differenzialantrieb). Dadurch kann sich der Roboter auch an Ort drehen, beispielsweise beim Befehl «Such» in Richtung Suchbereich.

Gegenüber Laufbeinen ist die Fortbewegung auf Rädern deutlich schneller, energieeffizienter und einfacher zu regeln, da kein Gleichgewicht beim Gehen gehalten werden muss. Durch die Beine bleibt das Erscheinungsbild eines Hundes trotzdem erhalten.

// TODO: Aufbau, Komponenten, Antriebe der Variante «Spass» (@kap-spass-mechanik): Knickbeine mit
//       Servomotoren (Auslegung siehe @kap-test-beinpruefstand), DC-Motoren mit Encoder.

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
Für die visuelle Erkennung von Objekten oder Gesten wird eine RGB-Kamera eingesetzt, welche am Kopf des Hundes montiert wird. Zusätzlich sorgt ein Ultraschallsensor am vorderen Ende (Bodennähe) des Hundes für die Distanzeinschätzung, wenn sich der Roboter in der Nähe des Knochens befindet.
#vor-risiko(
  (),
  ([Kabelführung Kamera zu Raspberry Pi beachten (kurze Distanzen, Schirmung)],),
)
// TODO: Vorteile Visuelle Erfassung (in MS2 leer) ergänzen.

#thema[Audioerfassung]
Für die Audioerfassung wird ein USB-Mikrofon verwendet, welches direkt am Raspberry Pi eingesteckt werden kann. Somit ist die Audioerfassung komplett von der Mikrocontroller-Steuerung entkoppelt, und das digitale Audiosignal kann vom Raspberry Pi verarbeitet werden.
#vor-risiko(
  ([Zeitunkritische Audioerfassung vom Mikrocontroller ausgelagert],),
  ([Qualität des Mikrofons unzureichend, um Sprache zu erkennen],),
)

=== Akustische Ausgabe <kap-basis-ausgabe>

Der Roboter verfügt über einen Lautsprecher mit Verstärker am Raspberry Pi. Ein akustisches Signal ist gemäss Aufgabenstellung zwingend: Die sitzende Endposition im Startfeld muss akustisch unterstützt werden @aufgabe. Der Lautsprecher ist deshalb in allen Lösungsvarianten integriert.

=== Pinbelegung und Systemdiagramm <kap-pinbelegung>

// ┌ Text 1:1 aus «Pinbelegung_Pico_RP.docx» (OneDrive Abgaben/Schlussdokumentation,
// │ Stand 25.11.2026), Einleitung vor Abschnitt 1. Wortlaut nicht verändert.
// └ Abschnitte 1–4 des Dokuments stehen unverändert im Anhang (@kap-anhang-pinbelegung).

Für eine erste Einschätzung zur Pinbelegung am Raspberry Pico und zur Aufteilung der Aktoren, Sensoren auf den Pico sowie Pi wurde eine vorläufige Pinbelegung erstellt. Dabei wurde auf den RaspberryPi nur jene Hardware ausgelagert die als emotionales Feedback dient oder für die Bild/Spracherkennung nötig ist.

Somit liest der Pico Messwerte des Stromsensors, des Ultraschallsensors, der IMU, Encoderwerte und Taster/Schalter Stellungen ein und steuert Servomotoren sowie die Antriebsmotoren der Beine. Zusätzlich trennt der Pico beim Betätigen des Hauptschalters oder bei kritischem Akkuzustand die Versorgungsspannung des RaspberryPi und seine eigene Versorgung mit einem weiteren Ausgangssignal an GP2. Die IMU ist im Pinout als optional markiert, da dieser Sensor nicht zwingend verbaut wird.

// Grafik: «Systemdiagramm_v3.png» – Beschriftungen 1:1, nur im einheitlichen Stil neu gezeichnet.
// Bildunterschrift neu (im Original keine vorhanden).
#figure(
  include "../assets/systemdiagramm.typ",
  placement: auto,
  caption: [Systemdiagramm],
) <fig-systemdiagramm>

// TODO: Verbindungstext zum Systemdiagramm (@fig-systemdiagramm) durch Verfassende ergänzen.
// TODO: Komponentenliste, Energieversorgung (Akku, Spannungsregler, Leistungsbedarf) ergänzen.
// TODO: Gemäss Team-Feedback (13.11.) die IMU als Backup beschreiben.

== Software <kap-software>

// TODO: Softwaresubsysteme (Übersicht, Architekturdiagramm mit Legende).

=== Erkennung von Objekten, Gesten und Sprache <kap-basis-erkennung>

#thema[Objekterkennung]
Für die Erkennung des Knochens kommt das KI-Modell YOLOE-26n @ultralytics-yoloe zum Einsatz. Dieses wird im NCNN-Format auf dem Raspberry Pi ausgeführt und verarbeitet die Bilder der RGB-Kamera. Das Modell benötigt kein zusätzliches Training und erkennt den Knochen anhand vordefinierter Objektbeschreibungen.
// TODO: Überholt – YOLOE-26n wird durch ein nachtrainiertes YOLO26n ersetzt (@kap-test-knochenerkennung).
//       Absatz und Vorteile/Risiken anpassen (Training nötig; Erkennung im Simulator und auf realen Bildern geprüft). Die erkannten Objekte werden durch Bounding Boxes im Kamerabild lokalisiert.

Bei bisherigen Tests auf dem Raspberry Pi 4 konnte das Modell durchschnittlich 4.2 Bilder pro Sekunde verarbeiten und alle fünf Testbilder korrekt auswerten (@kap-test-objekterkennung).
#vor-risiko(
  ([Kein zusätzliches Training des Modells erforderlich], [Gute Erkennungsresultate bei bisherigen Tests], [Deutlich schnellere Verarbeitung als YOLO-World]),
  ([Hohe CPU-Auslastung bei der Bilderkennung], [Erkennung noch nicht mit der endgültigen Kamera getestet], [Zuverlässigkeit bei unterschiedlichen Lichtverhältnissen und Knochenpositionen noch unklar]),
)

#thema[Gestenerkennung]
Für die Erkennung der drei Handgesten «Sitz», «Platz» und «Auf» wird MediaPipe Hand Landmarker @mediapipe verwendet. Das Modell erkennt die Gelenkpunkte der Hand und liefert deren Koordinaten. Anhand dieser Positionen werden die einzelnen Gesten durch einen k-Nearest-Neighbors-Klassifikator unterschieden und den entsprechenden Roboterbefehlen zugeordnet.

MediaPipe wurde bereits auf einem Laptop getestet und aufgrund des geringen Rechenaufwands und der Qualität gegenüber MobileCLIP2-S2 @mobileclip bevorzugt.
#vor-risiko(
  ([Geringer Rechenaufwand im Vergleich zu MobileCLIP2-S2], [Verwendung derselben RGB-Kamera wie bei der Objekterkennung], [Gesten können durch eigene Logik definiert und angepasst werden]),
  ([Gestenerkennung wurde noch nicht auf dem Raspberry Pi 4 getestet], [Ähnliche Fingerstellungen können zu Fehlinterpretationen führen], [Zusätzlicher Implementierungsaufwand für die Unterscheidung der Gesten]),
)

#thema[Spracherkennung]
Für die Spracherkennung wird die Software Vosk @vosk auf dem Raspberry Pi eingesetzt. Die über das USB-Mikrofon aufgenommenen Sprachsignale werden lokal verarbeitet und auf die vier definierten Befehle «Hier», «Brav», «Sitz» und «Such» überprüft. Erkannte Befehle werden anschliessend an die Steuerungslogik weitergegeben.

Bei bisherigen Tests auf dem Raspberry Pi 4 konnte Vosk eine Audioaufnahme von 12.14 Sekunden innerhalb von 2.76 Sekunden verarbeiten. Dabei wurde durchschnittlich ungefähr ein CPU-Kern ausgelastet. Im Vergleich zu Whisper und Whistle benötigt Vosk somit deutlich weniger Rechenleistung (@kap-test-spracherkennung).
#vor-risiko(
  ([Geringer Rechenaufwand im Vergleich zu Whisper und Whistle], [Erfolgreiche Erkennung aller bisherigen Testwörter]),
  ([Erkennung über das Mikrofon im Livebetrieb noch nicht getestet], [Gleichzeitige Ausführung mit anderen Modellen könnte die CPU überlasten (@kap-test-cpu)]),
)

=== Navigation <kap-basis-navigation>

Die Navigation des Roboters wird über eine Positionsschätzung durch Odometrie aus den Daten der Encoder und der IMU realisiert, da dies für den kleinen Such- und Aufenthaltsbereich der Aufgabenstellung als ausreichend erachtet wird. Dabei werden die Rückmeldungen des Mikrocontrollers (zurückgelegte Strecken links und rechts) und der IMU (Beschleunigung → Geschwindigkeit, Winkel) miteinander verglichen und die Position im Raum mit einem geeigneten Mittelungsverfahren approximiert. Diese wird mit dem geschätzten Zielort des Knochens bzw. der Person verglichen und daraus ein zielführender Weg berechnet.

Eine höhere Präzision liesse sich durch ein Umgebungsmapping über Kamera oder LiDAR erreichen (SLAM- bzw. VSLAM-Algorithmus). Dies erweist sich jedoch als zu rechenintensiv und ist mit der dafür nötigen Hardware im Rahmen des Budgets nicht umsetzbar.
#vor-risiko(
  ([Kostengünstig], [Einfache Umsetzung]),
  ([Zu geringe Präzision kann zu langsamer Zielerreichung führen],),
)
// TODO: Rückmeldungen umsetzen: IMU als Backup beschreiben (Encoder primär, MS2-Feedback 13.11.)
//       und SLAM / V-SLAM getrennt betrachten (MS1-Feedback).

== Abläufe und Zustände <kap-ablaeufe>

// TODO: Ablaufdiagramm, Zustandsdiagramm.

=== Ablauflogik <kap-basis-ablauflogik>

Die Ablauflogik wird als Zustandsautomat mit der Bibliothek python-statemachine umgesetzt. Die Zustände bilden den Ablauf gemäss Aufgabenstellung ab, z. B. «Warten auf Befehl», «Befehl quittieren», «Suchen», «Knochen gefunden», «Zurück zur Person» und «Sitz». Übergänge werden durch erkannte Befehle, Erkennungen der Kamera oder Rückmeldungen der Steuerung ausgelöst. Jeder Übergang wird mit Zeitstempel und Grund protokolliert (z. B. «Knochen erkannt, Konfidenz 0.82»). Aus dem Code lässt sich automatisch ein Zustandsdiagramm erstellen, das direkt in die Dokumentation übernommen werden kann. Der aktuelle Zustand wird im Simulator angezeigt (@kap-simulator). Für die Visualisierung und Wiedergabe von Läufen ist bei der Variante «Spass» zusätzlich Rerun vorgesehen (@kap-variante-spass).
#vor-risiko(
  ([Zustände und Übergänge übersichtlich und nachvollziehbar], [Zustandsdiagramm für die Dokumentation automatisch generierbar], [Prozessschritte, Befehlserkennung und Suche werden visualisiert (Anforderung 6.01)]),
  (),
)
// TODO: Risiken Ablauflogik (in MS2 leer) ergänzen.

== Schnittstellen <kap-schnittstellen>

// TODO: Schnittstellenbeschreibungen. Vorhandenes Material (1:1 im Anhang, @kap-anhang-pinbelegung):
//   UART Pi ↔ Pico, I2C, USB/CSI (Abschnitt «Raspberry Pi 4 – Belegung»), PWM-Slices.
//   Protokoll: «Konzeption/UART/UART_PROTOCOL.docx».

== Berechnungen <kap-berechnungen>

// TODO: Wichtige Berechnungen (Resultate). Die Auslegung des Beinantriebs (3 kg, 7.4 N,
//   862 N·mm aus NX) steht im Versuchsbericht, Abschnitt «Erwartung aus der NX-Simulation»
//   (@kap-test-bein-erwartung). Hier bei Bedarf durch Verfassende zusammenfassen.

== Simulator <kap-simulator>

// TODO: «Digitaler Twin» (Softwarearchitektur-Dokumentation im Anhang), aktueller Stand und
//       Screenshot des Simulators. Vorlage: wiki/simulator-dokumentation.md.

=== Simulationsumgebung <kap-basis-simulation>

Der Simulator wird als Eigenentwicklung (Python oder Web) umgesetzt. Er zeigt das Spielfeld mit Startfeld, Suchbereich, Knochen und Roboter in einer 2D- oder 3D-Ansicht. Die Bewegung wird über ein einfaches Modell des Differenzialantriebs berechnet. Für die Gesten- und Spracherkennung werden Webcam und Mikrofon des Laptops verwendet, sodass MediaPipe und Vosk mit demselben Code laufen wie auf dem Raspberry Pi. Die Knochenerkennung wird über eine aus Tests ermittelte Erkennungsrate nachgebildet.

Kamera, Mikrofon und Antriebe sind über austauschbare Schnittstellen angebunden. Die Ablauflogik (@kap-basis-ablauflogik) bleibt gleich, egal ob simulierte oder echte Komponenten angeschlossen sind (Anforderung 6.02). So kann der Simulator in PREN2 oder schon früher als Testumgebung für die reale Hardware dienen, auch in Mischformen (z. B. echte Kamera mit simuliertem Antrieb).

Gegenüber Webots, CoppeliaSim oder Gazebo mit ROS 2 braucht die Eigenentwicklung kein detailliertes Robotermodell und keine Einarbeitung in ROS. Als mögliche Erweiterung wird ein physikbasierter Simulator wie ManiSkill geprüft, sobald die Eigenentwicklung läuft. Dank der austauschbaren Schnittstellen wäre er ohne Änderung der Ablauflogik anbindbar.
#vor-risiko(
  ([Volle Kontrolle über Darstellung und Bedienung], [Leichtgewichtig und bis Meilenstein 3 lauffähig umsetzbar], [Gleicher Code für Ablauflogik und Erkennung in Simulator und Roboter], [Testszenarien mit Befehlen und Knochenposition frei einstellbar]),
  ([Keine echte Physik: Schlupf, Trägheit und Ungenauigkeit der Odometrie werden nur vereinfacht abgebildet], [Kamerabild des Roboters wird nicht simuliert; die simulierte Knochenerkennung ist nur so gut wie die gemessenen Erkennungsraten], [Aufwand für Darstellung und Bedienelemente liegt vollständig beim Team]),
)

=== Nutzen des Simulators <kap-simulator-nutzen>

// Entwurf (Claude), zum Prüfen.
Der Simulator macht die Erkennung testbar, bevor die Hardware existiert. Ein Beispiel ist die Knochenerkennung: Im Simulator zeigte sich, dass das vorgesehene Modell YOLOE-26n den Knochen auf dem Spielfeld kaum erkennt. Daraufhin wurde ein eigenes Modell trainiert, teilweise mit Bildern aus dem Simulator. Ein Prüfstand im Simulator vergleicht Modellversionen auf denselben 1000 Bildern. Die Trefferquote stieg dort von 2 % auf 97 % (@kap-test-knochenerkennung).
// TODO: Unter «Simulationsumgebung» ist überholt: «Kamerabild des Roboters wird nicht simuliert» und
//       «Knochenerkennung über eine aus Tests ermittelte Erkennungsrate nachgebildet» – der
//       MuJoCo-Simulator rendert inzwischen das Kamerabild.
