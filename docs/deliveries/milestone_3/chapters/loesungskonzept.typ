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

Die Austauschgrenze zwischen Simulator und Roboter liegt beim UART-Protokoll zwischen Raspberry Pi und Pico (@kap-schnittstellen). dog-core sendet dieselben JSON-Befehle und erhält dieselben Messwerte wie auf dem Roboter. Kamera und Mikrofon öffnet dog-core über dieselben Aufrufe. @tab-simulator-ersatz zeigt, was der Simulator jeweils ersetzt. Die Ablauflogik (@kap-basis-ablauflogik) bleibt damit unverändert, egal ob simulierte oder echte Komponenten angeschlossen sind (Anforderung 6.02). Auch Mischformen sind möglich, z. B. echte Webcam und echtes Mikrofon mit simuliertem Antrieb und gerenderter Hundekamera.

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

Die Beine des Roboters sind aus den STL-Dateien des Beinprüfstands aufgebaut (@kap-test-beinpruefstand): Jedes Bein ist ein Viergelenk aus Grundplatte, Antriebsstütze, Koppel und Bein, angetrieben von einem Servo MG946R (1.3 Nm). Die vorderen Räder (Radius 20 mm) sind angetrieben, hinten stützen reibungsfreie Kugeln. Kamera (20° nach unten geneigt), IMU, Radencoder und Ultraschallsensor sind im Modell enthalten. Die Haltungen «Auf», «Sitz», «Platz» und «Vorderbeine runter» werden über die Servowinkel eingestellt. Ein Skript erzeugt die Beine aus den Lochpositionen der CAD-Teile, sodass eine Änderung der Mechanik mit einem Befehl übernommen werden kann.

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

- *Ablauflogik:* Der Zustand «Suchen» hält den Roboter dauerhaft an, wenn der Knochen in einem Bild nicht erkannt wird, nachdem er schon einmal gesehen wurde. Bei einer flackernden Erkennung bricht die Suche damit ab. Die Suche muss einzelne Fehlbilder tolerieren.
- *Schnittstelle:* Das vorgeschlagene Messpaket mit rund 350 Byte JSON bei 50 Hz braucht 17.5 kB/s. Bei 115200 Baud überträgt die UART-Verbindung nur rund 11.5 kB/s (@kap-schnittstellen). Ausserdem hat der Test des echten UART-Codes von dog-core einen Fehler im seriellen Port des Simulators aufgedeckt.
- *Sensorik:* Der Ultraschallsensor auf der Brust sieht den Knochen nicht, sein Strahl geht darüber hinweg. Mit gesenkten Vorderbeinen liegt die Schnauze noch 226 mm über dem Boden, der Roboter fährt also über den Knochen. Das Berühren des Knochens braucht eine andere Lösung (Kopfneigung, Taster oder Kamera).
- *Mechanik:* Ohne Federn hält jeder vordere Servo im Stand 0.61 Nm, rund die Hälfte seines Haltemoments. Eine Zugfeder senkt dies im Modell auf 0.35 Nm. Springt ein Servo ungebremst um einen grossen Winkel, kann das Viergelenk durchschlagen. Der Emulator fährt die Servos deshalb mit Rampe, und die Räder rollen frei, solange sich die Beine bewegen.

// TODO: Die Zahlen zu Servolast und Federwirkung beruhen auf geschätzten Massen und einer angenommenen
//       Federrate (600 N/m). Mit der Mechanikgruppe prüfen, ob sie im Bericht stehen sollen.

Damit unterstützt der Simulator die drei Ziele der Aufgabenstellung: Risiken werden früh erkannt (Erkennung, Schnittstelle, Knochenberührung), Material und Kosten werden gespart, weil Fehler vor dem Bau gefunden werden, und Abläufe wie die Suche lassen sich wiederholt unter gleichen Bedingungen prüfen.

=== Grenzen und Ausblick <kap-simulator-grenzen>

Die erste Version zeigt die Befehlserkennung und die Knochensuche mit dem echten dog-core. Für PREN2 sind die Aufzeichnung und Wiedergabe von Läufen (Anforderung 6.03), ein Szenario-Modus mit automatischer Bewertung und eine Live-Ansicht des realen Roboters vorgesehen.
#vor-risiko(
  ([Gleicher Code für Ablauflogik und Erkennung in Simulator und Roboter], [Echte Erkennungsmodelle laufen auf gerenderten Bildern, Webcam und Mikrofon], [Physik zeigt Servolasten, Federn und Kippen], [Mechanikänderungen aus dem CAD mit einem Befehl übernehmbar], [Befehle und Knochenposition frei einstellbar]),
  ([Gerenderte Bilder unterscheiden sich von echten Kamerabildern; Ergebnisse der Objekterkennung im Simulator gelten nur mit Prüfung auf echten Bildern (@kap-test-knochenerkennung)], [Robotermodell teils mit geschätzten Werten, muss mit der Mechanik nachgeführt werden], [Virtueller Port hat keine Bandbreitengrenze, Engpässe der echten UART-Verbindung zeigen sich nicht], [Aufzeichnung und Wiedergabe von Läufen erst in PREN2]),
)
