# Simulator – Dokumentationsumfang für Abgabe 3 / Schlussbericht

Checkliste: Was muss im Bericht (MS3, 04.12.2026, und Schlussbericht, 08.01.2027) zum Simulator stehen, inklusive aller Stellen in *anderen* Kapiteln, die Informationen aus Konzeption und Entwicklung des Simulators brauchen.

Gliederung nach Input 10 «Aufbau PREN1-Bericht». Pro Punkt: **was** rein muss und **woher** die Infos kommen.

---

## 0. Vorgaben (worauf wir bewertet werden)

| Quelle | Vorgabe |
|---|---|
| Aufgabenstellung 3.3 | Prozessschritte (v. a. Befehlserkennung und Auffinden des Knochens) visualisieren. Vorgehen über PREN1 **und** PREN2 nachvollziehbar dokumentieren und testen (z. B. einfaches GUI in PREN1). |
| Aufgabenstellung 3.3 | Nutzen eines einfachen Digital Twin aufzeigen: Software ohne Hardware entwickeln und testen → **Risikominimierung, Kosten-/Materialeinsparung, Optimierung von Abläufen**. |
| Aufgabenstellung 3.3 / 4.3 | Erste **lauffähige Version Ende PREN1**; MS3 = «Freigabe Gesamtkonzept inkl. Simulator». |
| Aufgabenstellung 4.3 | «Simulator» ist explizit Bewertungskriterium im Block «Resultate und Ergebnisse» (60 %). |
| Aufgabenstellung 4.3 | Präsentation (10 %): Demonstration oder Video der Ergebnisse → Simulator-Demo. |
| Input 10, Kap. 3.5 | «Digitaler Twin» / Simulator im Lösungskonzept, **Softwarearchitektur-Dokumentation im Anhang**. |
| Input 9 | Diagramme mit Legende, u. a. Ablauf-, Zustands- und SW-Architekturdiagramm. |

> Jede der drei Nutzen-Aussagen (Risiko, Kosten/Material, Abläufe) braucht im Bericht einen **konkreten, möglichst quantifizierten Beleg** aus unserem Projekt – nicht nur die Behauptung.

---

## 1. Zusammenfassung / Abstract

- [ ] Ein Satz zum Simulator: was er ist (einfacher Digital Twin), was er zeigt (Befehlserkennung + Knochensuche), Status (lauffähige erste Version).
- [ ] Optional: Screenshot des Simulators als Bild (Bild im Abstract erlaubt).

## 2. Einleitung

- [ ] Simulator als Teil des Auftrags nennen (Aufgabenstellung 3.3) und Zweck in 2–3 Sätzen.
- [ ] Hinweis, wo er im Bericht beschrieben ist (Verweis auf Kap. 3.5 Simulator und Anhang).

---

## 3.1 Projektmanagement

- [ ] **Rollen:** Verantwortliche Simulator (Cédric Gerber, Erin Bachmann), Abgrenzung zu Firmware/Elektronik.
- [ ] **Arbeitspakete im Projektplan:** 1.2.05 Simulator (PREN1), 2.1.05 Simulator (PREN2) mit Zeitachse.
- [ ] **Scope / Resultate:** Was ist Lieferumfang Simulator Ende PREN1, was explizit nicht (z. B. keine Physik, kein UART-Emulator).
- [ ] **Releaseplan Simulator:** Versionen/Inkremente (z. B. v0.1 Zustandsmaschine mit Tastatur, v0.2 Welt + Fahrmodell, v0.3 Gesten/Sprache live, v0.4 Szenarien + Aufzeichnung), Zuordnung zu Iterationen und Meilensteinen.
- [ ] **Projektsupport / Tools:**
  - Repos: Doku-Repo `pren-docs`, Software-Repo `pren-software` (Projekte `dog-core` und `dog-simulator`), Links + Branch-Strategie.
  - Stack und Werkzeuge: Python 3.12 + `uv` (dog-core), React (dog-simulator), GitHub (Issues, PRs, CI), Modellablage `models/manifest.yaml`, Aufzeichnungen auf Team-OneDrive.
  - Konventionen: Code/Bezeichner Englisch, Doku Deutsch (CH).
- [ ] **Pro Iteration:** Ziele Simulator, Zielerreichung, Aufwand Soll/Ist, Review-/Retro-Findings mit Bezug Simulator.
- [ ] **Risiken mit Bezug Simulator** (in Risikoliste + Update je Iteration):
  - Sim-to-Real-Lücke (Simulator verhält sich besser als Roboter).
  - Raspberry Pi zu langsam für Erkennung (Latenzmessung über Zeitstempel als Gegenmassnahme).
  - Architekturwechsel / Aufwand Web-3D vs. Zeitbudget MS3.
  - Abhängigkeit von gemessenen Erkennungsraten (ohne Messdaten nur Annahmen).
  - Datenschutz bei Aufzeichnungen.

## 3.2 Technische Anforderungen

- [ ] Simulator-Anforderungen in der Anforderungsliste mit ID, Muss/Wunsch und **Prüfkriterium**:
  - **6.02** Austauschbare Schnittstellen: gleiche Ablauflogik mit simulierten oder echten Komponenten (auch gemischt).
  - **6.03** Jeder Lauf (Simulator und Roboter) vollständig aufzeichenbar und wiederabspielbar (Kamera, Audio, Befehle, Sensoren, Entscheide).
  - **6.04** Szenarien: Befehle auslösbar, Knochenposition frei einstellbar.
  - Visualisierung von Befehlserkennung und Objektsuche (Aufgabenstellung 3.3).
  - Lauffähigkeit ohne Roboter-Hardware (nur Laptop mit Webcam/Mikrofon).
  - Ggf. weitere: Echtzeitfähigkeit/Bildrate, Plattform (Browser), Dashboard nicht im kritischen Pfad (Roboter läuft ohne GUI).
- [ ] Rückverfolgbarkeit: Anforderung → Kapitel Lösungskonzept → Test in 3.6.

## 3.3 Funktionszerlegung und Technologierecherche

- [ ] Simulator/Visualisierung als eigene Teilfunktion in der Funktionsstruktur (bzw. als Querschnittsfunktion «Entwicklung/Test»).
- [ ] Technologierecherche Simulator (Quelle: Projekt-Doc `simulator-recherche.md`), gegliedert nach:
  - Simulationsumgebung (Eigenentwicklung 2D/Web, IR-SIM, Webots, CoppeliaSim, Gazebo + ROS 2, PyBullet, ggf. ManiSkill)
  - Ablauflogik (python-statemachine, Behavior Trees / py_trees)
  - Visualisierung/GUI (Web-Frontend/React, NiceGUI, PyQt, Rerun, Foxglove)
  - Aufzeichnung/Replay (MCAP + Foxglove/Rerun, Fallback Ordner mit mp4/wav/jsonl)
  - Konzept Digital Twin / Software-in-the-Loop (zitierfähige Quellen)
- [ ] Pro Technologie: Kurzbeschreibung, Vor-/Nachteile, Quelle (keine Shop-Links).

## 3.4 Lösungsfindung und Bewertung

- [ ] Parameter des morphologischen Kastens im Bereich Simulation (Simulationsumgebung, Visualisierung, Ablauflogik) mit gewählten Ausprägungen je Variante.
- [ ] Gewichtung Simulator in der Nutzwertanalyse (5.8 %) und Begründung (im Wettbewerb nicht bewertet, aber Bewertungskriterium PREN1 und Entwicklungswerkzeug).
- [ ] Begründung Eigenentwicklung vs. Webots/CoppeliaSim/Gazebo (kein detailliertes Robotermodell, keine ROS-Einarbeitung, volle Kontrolle, bis MS3 machbar).
- [ ] **Entscheid und Begründung für Weiterentwicklung seit MS2:** Aufteilung in `dog-core` (Gehirn, läuft auf dem Pi) und `dog-simulator` (Web-App, React, 3D) – Datum, Alternativen (Python 2D/Pygame), Gründe, Konsequenzen.
- [ ] Entscheidungslog (Datum, Thema, Entscheid, Status) als Zusammenfassung oder im Anhang.

---

## 3.5 Favorisiertes Lösungskonzept → Kapitel «Simulator / Digitaler Twin»

Kernkapitel. Kurz und verständlich im Hauptteil, Details im Anhang (Architekturdoku).

### 3.5.a Zweck und Nutzen
- [ ] Was der Simulator ist (einfacher Digital Twin, Software-in-the-Loop) und was er **nicht** ist (keine Physiksimulation).
- [ ] Nutzen konkret belegen:
  - **Risikominimierung:** Ablauflogik, Suchstrategie und Erkennung testbar, bevor Hardware existiert; Fehler früh gefunden (Beispiele nennen).
  - **Kosten-/Materialeinsparung:** Anzahl Testläufe im Simulator vs. nötige Läufe am Roboter; weniger Prototypen/Akkuzyklen/3D-Druck.
  - **Optimierung von Abläufen:** z. B. Vergleich Suchstrategien, Schwellwerte (Confidence) abstimmen, Laufzeit bis Knochen gefunden.

### 3.5.b Systemkontext und Einsatz
- [ ] Kontextdiagramm: Benutzer (Hundeführer, Entwickler), Laptop (Webcam, Mikrofon, Browser), dog-core, dog-simulator, später Roboter (Pi + Pico).
- [ ] Umgebungen: Training (separat, z. B. Colab) · Workbench/Testumgebung pro Erkenner · Simulator · Roboter – gleiche Erkennungs-Codebasis und gleiche Modelldateien.

### 3.5.c Softwarearchitektur
- [ ] Grundidee: Simulator ist eine **Architekturentscheidung** – die Ablauflogik spricht nur mit Ports, Sim oder Roboter = welche Adapter beim Start eingesteckt werden (Konfiguration, Composition Root).
- [ ] Aufteilung `dog-core` / `dog-simulator`: Verantwortlichkeiten, Kommunikation dazwischen (z. B. WebSocket, Nachrichtenformat), Deployment (was läuft wo).
- [ ] Schichtenmodell mit **Austauschgrenze** auf Ebene Fahrbefehle (`drive(v, omega)` / `pose()`), Begründung warum nicht höher (Skills ungetestet) oder tiefer (UART-Protokoll müsste früh eingefroren werden).
- [ ] Ports: `Camera`, `Microphone`, `Drive`, `Feedback` (LEDs, Ton), `Buttons` (Start, Not-Aus), `Clock`.
- [ ] Message Bus: typisierte, zeitgestempelte Nachrichten, Pub/Sub; keine Rohdaten über den Bus; GUI/Logger/Recorder hören nur zu.
- [ ] SW-Architekturdiagramm (Komponenten + Abhängigkeitsrichtung) mit Legende.

### 3.5.d Ablauflogik
- [ ] Zustandsdiagramm (z. B. IDLE → BEFEHL_ERKANNT → QUITTIEREN → SUCHEN → GEFUNDEN → ZURÜCK → SITZ, inkl. Fehler-/Abbruchzustände, Not-Aus) – identisch für Simulator und Roboter.
- [ ] Ablaufdiagramm eines Wettbewerbslaufs (Start bis Sitz im Startfeld).
- [ ] Übergänge mit Trigger und Bedingungen (z. B. Confidence-Schwellen), Logging von Entscheiden **mit Begründung**.

### 3.5.e Weltmodell und Bewegungsmodell
- [ ] Spielfeld gemäss Aufgabenstellung (Startfeld, Suchsegment, Pylone, Knochen) mit Massen und Koordinatensystem.
- [ ] Kinematikmodell Differenzialantrieb (Formeln, Parameter wie Radabstand/Raddurchmesser aus dem CAD, Integrationsschritt).
- [ ] Vereinfachungen (kein Schlupf, keine Dynamik, ideale Odometrie o. ä.) und deren Auswirkung.

### 3.5.f Wahrnehmung im Simulator
- [ ] **Gesten (MediaPipe)** und **Sprache (Vosk, Grammatik-Modus)** live über Laptop-Webcam/-Mikrofon, gleicher Code wie auf dem Pi; Visualisierung der Landmarks / erkannten Wörter und Confidence.
- [ ] **Knochenerkennung:** simulierter Detektor, parametriert mit **gemessenen Erkennungsraten** (pro Distanz/Winkel), später echter Detektor (YOLO o. ä.) mit Testbildern.
- [ ] Weitere Sensoren falls modelliert (Ultraschall, Encoder, IMU als Backup) – Modell und Rauschen.

### 3.5.g Visualisierung / GUI
- [ ] Screenshots mit Beschriftung: Spielfeldansicht, Roboterpose und Pfad, aktueller Zustand, Erkennungsergebnisse, Log.
- [ ] Bedienelemente: Befehle auslösen (Sprache, Geste, Button), Knochenposition setzen, Start/Reset, Szenario laden.

### 3.5.h Szenarien
- [ ] Aufbau eines Szenarios (Knochenposition, Befehlsfolge, Rauschen/Störungen, erwartetes Ergebnis), Beispiel.

### 3.5.i Zeitstempel, Aufzeichnung und Replay
- [ ] Zeitstempel-Konzept: `captured_at` an der Quelle, `published_at` am Bus → Latenz pro Erkenner; Zeit nur über `Clock`-Port (Echtzeit, Sim-Zeit, Replay-Zeit).
- [ ] Was aufgezeichnet wird (Eingänge, Ausgänge, Telemetrie, Bus-Nachrichten inkl. aller Scores, Entscheide mit Begründung, Metadaten: Commit, Konfiguration, Modellversionen, Seeds).
- [ ] Zwei Replay-Modi: Playback (was ist passiert?) und Re-Run (hätte der Fix die Entscheidung geändert?) inkl. Grenze (Open Loop ab Divergenz).
- [ ] Format (z. B. MCAP oder Ordner mit Video/Audio/JSONL), Viewer, Speicherbedarf (Abschätzung pro Lauf).

### 3.5.j Schnittstelle zum realen Roboter
- [ ] Wie derselbe `dog-core` auf dem Raspberry Pi läuft: Adapter Pi-Kamera, USB-Mikrofon, Antrieb via UART zum Pico (Verweis auf Schnittstellenkapitel Pi ↔ Pico).
- [ ] Mischbetrieb (HIL), z. B. echte Kamera + simulierter Antrieb.

### 3.5.k Grenzen und Status
- [ ] Ehrliche Liste: was die erste Version kann / nicht kann, bekannte Abweichungen zum realen Roboter.

---

## 3.6 Testnachweis kritischer Funktionen

- [ ] **Testkonzept mit Simulator:** Teststufen Unit · Komponente (Erkenner mit aufgezeichneten Daten) · Integration/SIL (ganzer Ablauf im Simulator, Szenarien) · HIL (gemischte Adapter).
- [ ] **Lauffähigkeitsnachweis Simulator** (MS3-Kernforderung): definierte Testläufe mit Ergebnis, z. B. pro Befehl korrekt erkannt und Reaktion ausgelöst; Knochen an n Positionen gefunden; Rückkehr ins Startfeld.
- [ ] **Messungen Erkennung** (in der Testumgebung, live oder mit Aufzeichnungen): Erkennungsrate, Fehlalarme, Latenz – für Gesten (0.5/1/2 m, Licht, mehrere Personen), Sprache (4 Wörter, Sprecher, Distanz, Lärm, Negativwörter), Knochen (Distanz 0.5–5 m, leere Bilder).
- [ ] Bezug: gemessene Raten → Parameter des simulierten Detektors.
- [ ] Optional: Plausibilisierung Bewegungsmodell (Simulator vs. Messung am Prüfstand/Fahrgestell).
- [ ] Jeder Test mit Ziel, Aufbau, Durchführung, Resultat, Bewertung; Verweis auf Testprotokoll im Anhang.

---

## 3.x Datenschutz, Datensicherheit, KI (Aufgabenstellung 3.4)

- [ ] **Datenschutz:** Simulator und Aufzeichnungen erfassen Gesicht und Stimme (Teammitglieder, Testpersonen, später Schiedsrichter) → Einverständnis, was gespeichert wird, Aufbewahrungsdauer/Löschkonzept, Aufzeichnung abschaltbar.
- [ ] **Datensicherheit:** Verarbeitung lokal/offline (keine Cloud-Dienste für Erkennung), Ablage nur auf Team-OneDrive, nicht im Git; Zugriff; Web-Simulator nur lokal erreichbar.
- [ ] **Verantwortungsvoller KI-Einsatz:** wo KI im System steckt (Gesten, Sprache, Knochen), Grenzen, Risiko von Fehlinterpretationen, Gegenmassnahmen (Confidence-Schwellen, «unbekannt»-Klasse, Entscheide mit Begründung protokolliert → nachvollziehbar und mit Replay prüfbar).
- [ ] Falls KI-Werkzeuge bei der Entwicklung (Code, Recherche, Text) genutzt wurden: Deklaration gemäss HSLU-Vorgaben.

---

## 4.1 Reflexion Nachhaltigkeit

- [ ] Beitrag des Simulators quantifizieren («Zahlen statt Blabla»): eingesparte Testläufe/Akkuladungen, vermiedene Prototypen bzw. 3D-Druck-Material, Energiebedarf Laptop-Simulation vs. Roboterbetrieb.
- [ ] Software-Nachhaltigkeit: Wiederverwendung gleicher Code Sim/Roboter, Wartbarkeit, Open-Source-Komponenten.

## 4.2 Kosten und Funktionserfüllung

- [ ] Kosten Simulator: Software/Lizenzen (Open Source → CHF 0), verwendete Lizenzen auflisten (z. B. MediaPipe, Vosk, React, Ultralytics/AGPL beachten).
- [ ] Funktionserfüllung Simulator: Nachweis Anforderungen 6.02–6.04 und Aufgabenstellung 3.3 (Tabelle Anforderung → erfüllt/teilweise/offen).

## 4.3 Offene Punkte und Risiken PREN2

- [ ] Ausbau Simulator in PREN2: echter Knochendetektor, MCU-/UART-Emulator als zusätzlicher Adapter, ggf. physikbasierte Simulation, Szenario-Bibliothek, automatisierte Regressionstests (CI), Diff-Tool für Läufe.
- [ ] Risiken: Sim-to-Real-Lücke, Rechenleistung Pi, Pflegeaufwand Simulator neben Roboter.

## 4.4 Reflexion Arbeitsweise

- [ ] Lessons Learned Simulator: Architekturwechsel (Python 2D → Web 3D, Aufteilung Core/Simulator), was gut lief, was wir anders machen würden, Zusammenarbeit Software ↔ Elektronik/Mechanik (z. B. Parameter aus CAD).

---

## 5. Verzeichnisse

- [ ] **Quellen** (quellen.bib): Simulatoren und Bibliotheken, Digital-Twin-/SIL-Literatur, Simulatorvergleiche, MediaPipe, Vosk, YOLO, Zustandsmaschine, Aufzeichnungsformat/Viewer.
- [ ] **Abbildungen/Tabellen:** alle Simulator-Diagramme und Screenshots mit Legende.
- [ ] **Glossar/Abkürzungen:** Digital Twin, SIL, HIL, Port/Adapter, Composition Root, Zustandsmaschine, Confidence, Landmark, Replay, MCAP, WebSocket, Odometrie.

---

## 6. Anhang (elektronischer Anhang / ZIP)

### 6.1 Softwarearchitektur-Dokumentation Simulator (Pflicht laut Input 10)
Vorschlag Gliederung (angelehnt an arc42, schlank):
1. Einführung und Ziele (Aufgabenstellung, Qualitätsziele: Austauschbarkeit, Nachvollziehbarkeit/Replay, Lauffähigkeit ohne Hardware)
2. Randbedingungen (Team, Zeit, Sprache, Plattform Pi, Offline-Pflicht)
3. Kontextabgrenzung (Kontextdiagramm, externe Schnittstellen)
4. Lösungsstrategie (Ports & Adapters, Austauschgrenze, Bus)
5. Bausteinsicht (`dog-core`, `dog-simulator`, Module, Abhängigkeitsregeln)
6. Laufzeitsicht (Sequenzdiagramme: Befehl erkennen → quittieren; Suche → Knochen gefunden → Rückkehr)
7. Verteilungssicht (Laptop/Browser vs. Raspberry Pi + Pico)
8. Querschnittliche Konzepte (Nachrichten/Zeitstempel, Clock, Logging/Aufzeichnung/Replay, Konfiguration, Fehlerbehandlung, Datenschutz)
9. Architekturentscheidungen (Decision Log / ADRs mit Datum und Begründung)
10. Risiken und technische Schulden
11. Glossar

### 6.2 Weitere Anhänge
- [ ] Nachrichten- und Schnittstellenspezifikation (Bus-Nachrichten, Core ↔ Simulator, Verweis UART Pi ↔ Pico).
- [ ] README / Installations- und Bedienungsanleitung Simulator (Start, Voraussetzungen, Bedienung).
- [ ] Quellcode: Repo-Link + Commit-Hash/Tag der abgegebenen Version (bzw. Code-Snapshot im ZIP).
- [ ] Szenario-Dateien und Konfigurationen.
- [ ] Modell-Manifest (Modelle, Versionen, Quellen, Prüfsummen, Metriken).
- [ ] Testprotokolle Simulator und Erkennungsmessungen (Rohdaten/Auswertung).
- [ ] Beispielaufzeichnung eines Laufs (ohne personenbezogene Daten oder mit Einverständnis) und/oder Demo-Video.
- [ ] Screenshots in voller Auflösung.
- [ ] Sitzungsprotokolle mit Simulator-Entscheiden.
- [ ] Einverständniserklärung Aufzeichnungen (Vorlage).

---

## 7. Diagramm-Checkliste (Input 9, mit Legende)

- [ ] Kontextdiagramm Simulator
- [ ] SW-Architektur-/Komponentendiagramm (Core, Simulator, Ports, Adapter)
- [ ] Schichtenmodell mit Austauschgrenze
- [ ] Zustandsdiagramm Ablauflogik
- [ ] Ablaufdiagramm Wettbewerbslauf
- [ ] Sequenzdiagramm(e) Befehlserkennung und Knochensuche
- [ ] Zeitstempel-/Datenfluss (Quelle → Erkenner → Bus → Aufzeichnung)
- [ ] Verteilungsdiagramm (Laptop vs. Pi/Pico)
- [ ] Spielfeld mit Koordinatensystem
- [ ] Screenshots GUI

## 8. Präsentation / Demo

- [ ] Live-Demo oder Video: Befehl per Geste/Sprache → Quittierung → Suche → Knochen gefunden → Rückkehr → Sitz.
- [ ] Replay eines Laufs zeigen (Nachvollziehbarkeit).
