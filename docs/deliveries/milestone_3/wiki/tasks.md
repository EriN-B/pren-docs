# Meilenstein 3 – Anforderungen (Abgabe Fr 04.12.2026, 18:00, PDF via ILIAS)


MS3 ist der letzte Meilenstein für die Zulassung zum Kompetenznachweis. Danach folgt nur noch der Schlussbericht (08.01.2027, Teil der MEP).

## A. Kernforderungen MS3
- [ ] Gesamtkonzept freigegeben: ersichtlich, wie das Gesamtfunktionsmuster realisiert wird
- [ ] Alle Teilfunktionen im Detail klar umgesetzt
- [ ] Alle kritischen Punkte durch Teilfunktionsmuster und/oder Berechnungen verifiziert
- [ ] Überzeugend: Lösung ist die beste, funktioniert und erfüllt die Vorgaben
- [ ] Lauffähiger «Simulator» (erste Version; visualisiert Befehlserkennung und Objektsuche)
- [ ] Dokumentation zu 80 % fertig (Struktur Schlussbericht)

## B. Berichtsstruktur (Input 10, Textteil 60–80 Seiten)
| Kap. | Thema | ~Seiten | Gewicht |
|---|---|---|---|
| 1 | Zusammenfassung / Abstract (Bild erlaubt) | 1 | 3 % |
| 2 | Einleitung inkl. Skizze der Aufgabenstellung | 3 | 4 % |
| 3.1 | Projektmanagement | 8 | 5 % |
| 3.2 | Technische Anforderungen | 3 | 8 % |
| 3.3 | Funktionszerlegung + Technologierecherche pro Teilfunktion | 10 | 10 % |
| 3.4 | Lösungsfindung und Bewertung | 7 | 15 % |
| 3.5 | Favorisiertes Lösungskonzept | 20 | 30 % |
| 3.6 | Testnachweis kritischer Funktionen | 10 | 15 % |
| 4.1 | Reflexion Nachhaltigkeit | 4 | 3 % |
| 4.2 | Kosten und Funktionserfüllung | 2 | 2 % |
| 4.3 | Offene Punkte, Risiken PREN2 | 2 | 3 % |
| 4.4 | Reflexion Arbeitsweise / Zusammenarbeit | 2 | 2 % |
| 5/6 | Verzeichnisse, elektronischer Anhang (ZIP) | – | – |

## C. Projektmanagement (3.1)
- [ ] Projektziele, Organisation/Rollen, Scope inkl. Resultate
- [ ] Roadmap + Releaseplan; Projektsupport (Tools, Repos)
- [ ] Pro Iteration: Zusammenfassung, Ziele/Zielerreichung, Aufwandschätzung + Controlling (Soll-Ist), Review-/Retro-Findings, Risiko-Update

## D. Lösungskonzept (3.5)
- [ ] Übersichtszeichnung/-modell mit wichtigsten Dimensionen
- [ ] Komponentenbeschreibung
- [ ] Ablauf- und Blockdiagramme, Funktion der Blöcke und Beziehungen
- [ ] Schnittstellenbeschreibungen (z. B. UART Pi ↔ Pico)
- [ ] Softwaresubsysteme
- [ ] Wichtige Berechnungen (Resultate): Antriebe/Drehmoment, Energie/Akku, Leistungsbedarf
- [ ] «Digitaler Twin» / Simulator (Architekturdoku im Anhang)
- [ ] Diagramme laut Input 9: Kontext, Funktionsübersicht, Ablauf, Zustand, CAD, Energieversorgung, SW-Architektur (mit Legende)

## E. Testnachweis (3.6)
- [ ] Versuche/Tests mit Ergebnissen, Verweis auf Testprotokolle im Anhang
- [ ] Teilfunktionsmuster für kritische Funktionen (messbares Resultat)

## F. Aufgabenstellung 3.4
- [ ] Datenschutz (welche Daten von Kamera/Mikrofon/Sensoren, was gespeichert/verarbeitet)
- [ ] Datensicherheit (Ort der Verarbeitung, Schutz vor Zugriff)
- [ ] Nachhaltigkeit quantitativ: Material, Energie, Herstellung, Reparierbarkeit, Lebensdauer; graue/Nutzungsenergie; Verbesserungspotenzial («Zahlen statt Blabla»)
- [ ] Gesellschaftliche/ethische Aspekte
- [ ] Verantwortungsvoller KI-Einsatz (wo, Grenzen, Risiken von Fehlinterpretationen)

## G. Schlussdiskussion / Rahmen
- [ ] Nachweis der Anforderungserfüllung
- [ ] Kosten PREN1 (max. CHF 200.–), Ausblick Gesamtkosten (CHF 500.–), Leihmaterial zu 50 %, 3D-Druck-Menge ausgewiesen
- [ ] Offene Punkte / Risiken PREN2, Lessons Learned
- [ ] Quellen und Datenblätter (keine Shop-Links)
- [ ] Anhang: SW-Architektur Simulator, Berechnungen, Zeichnungen/Schemas, Test- und Sitzungsprotokolle

## H. Offenes Team-Feedback (Notiz 13.11.)
- [ ] 4.1: Tabelle rausnehmen
- [x] IMU als Backup beschreiben
- [ ] Kapitel besser untereinander verlinken
## I. Einheitlicher Grafikstil
Alle Diagramme, Schemas und Graphen sollen am Ende gleich aussehen. Stilwerte und Hilfsfunktionen: `docs/library/diagramme.typ` (Schrift Inter, Linien 0.8 pt #374151, Rechner #1f2937, Sensor blau, Aktor orange, Legende). Referenzbeispiel: Systemdiagramm (`milestone_3/assets/systemdiagramm.typ`). Im Code markiert mit `TODO(grafik-stil)` → `grep -rn "TODO(grafik-stil)" docs/`.
- [x] Systemdiagramm (Abb. Elektronik) nativ in Typst neu gezeichnet
- [ ] NX-Momentenverlauf Beinprüfstand (`loesungskonzept.typ`, Berechnungen) als eigener Graph neu zeichnen (NX-Daten als CSV)
- [ ] Pinbelegung Pico 2 (draw.io, Anhang) an Farben/Schrift anpassen
- [ ] Pinbelegung Raspberry Pi 4 (draw.io, Anhang) an Farben/Schrift anpassen
- [ ] Pinout Pico 2 allgemein (Fremdgrafik, Anhang): Quelle angeben oder nachzeichnen
- [ ] Foto Beinprüfstand: einheitlich zuschneiden, Beschriftungen im Diagramm-Stil
- [ ] Neue Grafiken (Kontext-, Ablauf-, Zustandsdiagramm, SW-Architektur, Energieversorgung) direkt mit `diagramme.typ` erstellen
- [ ] Grafiken aus MS1/MS2 beim Übernehmen in den Schlussbericht prüfen

## J. Todo-Liste: Klären und Überarbeiten (Stand 04.12.2026)

**Regel:** Alles, was geklärt oder überarbeitet werden muss (veraltet, widersprüchlich, falsch, fehlt), kommt in diese Liste. Im Code zusätzlich als `// TODO` an der Stelle markieren. Erledigtes abhaken statt löschen. Diese Liste ist die einzige; auch Punkte aus offenen PRs gehören hierher (markiert mit «PR 18», «PR 19», «PR 20»).

Legende: **Falsch/Widerspruch** = Inhalt stimmt so nicht · **Veraltet** = überholt durch neueren Stand · **Fehlt** = Inhalt noch nicht geschrieben · **Prüfen** = von Verfassenden bestätigen lassen

### Entscheide im Team
- [x] **Rechenplattform Raspberry Pi 4 oder 5:** MS2-Testnachweis bevorzugte den Pi 5, Lösungskonzept, Pinbelegung, Systemdiagramm und Gewichtsabschätzung nennen den Pi 4. Nach Entscheid überall angleichen (`testnachweis.typ` @kap-test-cpu, `loesungsfindung.typ`, `loesungskonzept.typ` @kap-basis-steuerung) *(Entscheid 04.12.: Raspberry Pi 4 ist fix; Pi 5 nur als Rückfalloption im Risikomanagement)*
- [x] **Hauptschalter:** ADC oder Hilfskontakt (Pinbelegung, Energieversorgung) *(Antwort Team 04.12.: Entscheid ADC oder GPIO in PREN2, Hardware für beides ausgelegt; Text Energieversorgung nachgeführt)*
- [x] **Akkuüberwachung:** Stromsensor INA228 oder nur Spannungsmessung (beide Varianten im Energie-Text, Stromsensor in der Pinbelegung optional) *(Antwort Team 04.12.: Hardware für beide Varianten wird verbaut, Entscheid in PREN2; Energie-Text und Komponentenliste nachgeführt)*
- [ ] **Bedeutung der Risikostufen 1–4** definieren (`projektmanagement.typ`, @tab-risiko-skala)

### 1 Zusammenfassung, 2 Einleitung
- [x] **Fehlt:** Zusammenfassung / Abstract (`zusammenfassung.typ`) *(Entwurf PR 25, 04.12.: bitte prüfen)*
- [x] **Fehlt:** Einleitung: Ausgangslage, Zielsetzung, Aufbau des Berichts (`einleitung.typ`) *(Entwurf PR 25, 04.12.: bitte prüfen)*

### 3.1 Projektmanagement
- [x] **Fehlt:** Projektziele, Umfang (Scope inkl. Resultate), Roadmap und Releaseplan, Iterationen (Soll-Ist), Projektsupport (Tools, Repositories) *(Entwurf PR 25, 04.12.: bitte prüfen)*
- [ ] **Fehlt:** Ist-Zeiten Sprint 6 in `Sprintplanung_v1.xlsx` nachtragen (erst 4 von 12 Aufgaben erfasst), dann @tab-sprints nachführen
- [ ] **Fehlt:** Findings aus Review und Retrospektive pro Sprint (in den Unterlagen nicht festgehalten, Input Team)
- [x] **Prüfen:** Einsatz von KI-Werkzeugen (Code, Dokumentation) im Bericht offenlegen? Entscheid Team (`projektmanagement.typ` @kap-projektsupport) *(Feedback MS3: KI-Verzeichnis nach dem Quellenverzeichnis ergänzt (`ki-verzeichnis.typ`); Team ergänzt weitere Werkzeuge)*
- [ ] **Prüfen:** Rollen seit MS1 geändert? (z. B. Verantwortung Simulator, Testnachweis)
- [x] **Fehlt:** Risiko-Updates pro Iteration (Entwicklung der Bewertungen seit MS1) *(Entwurf PR 25, 04.12.: bitte prüfen)*
- [ ] **Prüfen:** Risikobewertungen nach den Tests von Sprint 6 neu beurteilen (R13/R23, R17/R18, R19); seit MS2 unverändert
- [ ] **Prüfen:** R13 «Nicht genug Drehmoment» und R23 «Beinmechanismus» überschneiden sich; R03/R14/R24 (Gewicht) ebenfalls. Zusammenlegen oder abgrenzen
- [ ] **Prüfen:** Spalte «Funktion» der Risiken ist im Excel nicht erfasst (aus dem Inhalt abgeleitet)
- [ ] **Veraltet:** R06 «Audioortung» – Antwort der Betreuung festhalten (W = 0 bedeutet geklärt?)

### 3.2 Technische Anforderungen
- [x] **Fehlt:** Anforderungsliste (aktualisierter Stand). Der Versuchsbericht verweist auf Anforderungen 1.02 und 1.11, die im Bericht noch nicht stehen (`anforderungen.typ`) *(PR 25: Liste aus MS1 + 1.13 akustisches Signal; Verweis im Versuchsbericht auf 1.09 korrigiert)*
- [ ] **Veraltet:** `Anforderungsliste.docx` (Teams) hat eine andere Nummerierung als der Bericht (z. B. 1.11 = Sitz/Platz, 1.12 = akustisches Signal) und die Änderungen aus der Rückmeldung MS1 nicht. Word nachführen

### 3.3 Funktionszerlegung und Technologierecherche
- [x] **Fehlt:** Teilfunktionen je Funktionsbereich beschreiben (Rückmeldung MS1 «Genügend detailliert?») *(Entwurf PR 25, 04.12.: bitte prüfen)*
- [ ] **Prüfen:** Stereo-Kamera mit Bewertung 9, obwohl im morphologischen Kasten verworfen

### 3.4 Lösungsfindung und Bewertung
- [ ] **Prüfen:** Parameter des morphologischen Kastens entsprechen 1:1 der Funktionszerlegung? (17 Parameter mit Unterparametern)
- [x] **Widerspruch:** Navigation der gemeinsamen Basis setzt Rad-Encoder voraus – für Variante «Schnell» klären *(Antwort Team 04.12.: Bei «Schnell» lag der Fokus auf der Geschwindigkeit, die übrigen Teile wurden vernachlässigt; Satz in der Variante ergänzt)*
- [ ] **Fehlt:** Akkuüberwachung «Stabiles System» im Word nicht beschrieben
- [ ] **Prüfen:** Gewichtung Reaktion/Emotion (1.3 %), Bewertung «Stabiles System» mit Piezo-Buzzer (Word nachführen)
- [x] **Veraltet:** Rerun ist nicht umgesetzt, Replay kommt erst in PREN2. Bewertung Simulator «Spass» 10 vs. 9 und Texte zu Rerun anpassen (`loesungsfindung.typ`, auch @kap-zustandsablauf im Lösungskonzept)
- [ ] **Fehlt:** Kriterien Kosten/Budget und Gewicht fehlen in der Nutzwertanalyse (Risiken R03, R20)
- [x] **Fehlt:** Entscheid begründen, geringe Abstände der Nutzwerte diskutieren *(Entwurf PR 25, 04.12.: bitte prüfen)*

### 3.5 Lösungskonzept
Allgemein
- [x] **Fehlt:** Kontextdiagramm, Ablaufdiagramm, Softwarearchitektur-Diagramm, Komponentenliste *(Entwurf PR 25, 04.12.: bitte prüfen)*
- [x] **Fehlt:** Übersichtszeichnung bzw. Rendering aus dem CAD mit wichtigsten Dimensionen (Mechanik; CAD liegt nur als NX-.prt vor) *(Rendering aus dem CAD als Titelbild eingefügt (Feedback MS3); Masszeichnung weiterhin offen)*
- [x] **Veraltet:** `Komponentenwahl_provisorisch.xlsx`: Pi Camera Module 3 als bestellt markiert (gewählt ist OV4689), Akku «6Ah» vs. Link 4 Ah *(Feedback MS3: Camera Module 3 ist richtig, Bericht angepasst; Akku 6 Ah vs. 4 Ah bleibt im Excel zu korrigieren)*
- [x] **Fehlt:** Mechanik: Aufbau, Komponenten und Antriebe der Variante «Spass» (Knickbeine, DC-Motoren mit Encoder) *(Entwurf PR 25: Lee/Jan prüfen Masse, Material ABS/PLA, Befestigung Radmotoren)*
- [x] **Fehlt:** Vorteile «Visuelle Erfassung», Risiken «Ablauflogik» *(Vorteile-/Risiken-Boxen vorhanden, Stand 04.12.)*
- [ ] **Fehlt:** Verbindungstext zum Systemdiagramm (Verfassende Elektronik)

Elektronik und Energieversorgung
- [x] **Falsch:** Energie-Text «Mittels ADC des Raspberry Pi» – der Pi 4 hat keinen ADC; laut Pinbelegung misst der Pico (GP26/GP27)
- [x] **Widerspruch:** 7.2-V-Wandler: Tabelle «> 12 A (eigenes PCB)», Servoschiene «Wandler auf < 12 A ausgelegt», Text «zwei PCBs mit je 8 A». Einheitlich festlegen *(Antwort Team 04.12.: Wandler muss 12 A aushalten (> 12 A), 1 oder 2 PCBs wird in PREN2 entschieden)*
- [x] **Widerspruch:** Lautsprecher: «Lautsprecher mit Verstärker am Raspberry Pi» (@kap-basis-ausgabe) vs. «USB-Lautsprecher» (Systemdiagramm, Pinbelegung) *(PR 26: USB-Lautsprecher vereinheitlicht)*
- [x] **Widerspruch:** Ultraschallsensor: «am vorderen Ende (Bodennähe)» (@kap-basis-sensorik) vs. Gewichtsabschätzung (im Kopf). Zudem sieht der Ultraschall den Knochen nicht (Simulator, PR 19) *(Antwort Team 04.12.: vorne unten an der Grundplatte, muss noch nicht in die Doku)*
- [x] **Veraltet:** IMU ist laut Pinbelegung V2 optional, Navigation (@kap-basis-navigation) baut aber auf Encoder + IMU. Gemäss Feedback 13.11. IMU als Backup beschreiben; SLAM/V-SLAM getrennt betrachten (MS1-Feedback)
- [x] **Prüfen:** Systemdiagramm: «PMW» → «PWM», «Led-control» beim Pico vs. LED-Matrix am Raspberry Pi, IMU und Stromsensor als optional kennzeichnen, Schreibweise «RaspberryPi»
- [ ] **Prüfen:** LED-Matrix: Strom messen (Energie-Tabelle «offen, wird gemessen»)
- [ ] **Prüfen:** Gewichtsabschätzung (Akku 630 g, 6 Servos 298 g) mit gewählten Komponenten abgleichen

Mechanik: Räder (Abgleich mit Teams-Ordner, 04.12.2026)
- [x] **Fehlt:** Räder im Lösungskonzept beschreiben (@kap-basis-fortbewegung). *(in PR 25 unter «Räder und Antrieb» beschrieben)* Bestätigt (Erin, 04.12.): 2 × Rad Ø80 mm vorne, angetrieben, und 2 × Omni-Rad Ø80 mm hinten, alle selbst gedruckt (Quelle: «Komponentenwahl_provisorisch.xlsx», Stand 29.11.). Der Bericht nennt bisher weder Bauart, Durchmesser noch Antriebsachse
- [x] **Veraltet:** Simulator-Text (Lösungskonzept «Die vorderen Räder (Radius 20 mm)…», Anhang «Robotermodell» «hinteren Räder (im Modell reibungsfreie Kugeln)» als Annahme): Modell ist auf Radius 40 mm angepasst, hinten Omni-Räder als reibungsfreie Kugeln genähert (pren-software PR 7). Nach dem Merge Text nachführen; Rumpf steht 20 mm höher → erledigt 04.12.
- [ ] **Prüfen:** Radbreite im Simulator (vorne 5 mm, Omni-Räder ca. 16 mm) wie das Rad des Beinprüfstands (Annahme). Echte Breite der Räder Ø80 mm bei der Mechanik erfragen und im Modell nachführen (pren-software `dog.xml`)
- [ ] **Widerspruch:** Gewichtsabschätzung (@tab-gewicht, Versuchsbericht Tabelle 2) rechnet mit 2 Fahrmotoren à 360 g (NFP-GW4058 mit Schneckengetriebe, 720 g). Bestellt und im Bericht beschrieben ist der L-förmige DCGM-3865 240 RPM (@tab-radmotor), laut Antrieb-Recherche ca. 177 g pro Stück. Beine damit rund 350 g leichter; Abschätzung mit Mechanik (Jan) nachführen
- [ ] **Prüfen:** Im CAD-Gesamtmodell ist das Rad noch ein Platzhalter («Rad_Placeholder-et-01.prt», 27.11.). Bild und Masse des finalen Rads nachliefern, sobald es konstruiert ist
- [ ] **Prüfen:** Pinbelegungstext (@kap-pinbelegung) «Antriebsmotoren der Beine» meint die Radmotoren? Wortlaut bei Verfassenden bestätigen

Software
- [x] **Veraltet (PR 18):** YOLOE-26n ist durch ein nachtrainiertes YOLO26n ersetzt. Anpassen: @kap-basis-erkennung (Objekterkennung inkl. Vorteile/Risiken) und «Objekterkennung bei Such/Hier» aus Software.docx (PR 20)
- [x] **Veraltet:** Ablauflogik (@kap-basis-ablauflogik): Zustandsnamen passen nicht zum Code (startup, standing_idle, searching, found, returning, sitz, platz, perform_*); «Zurück zur Person» heisst jetzt Rückkehr ins Startfeld; «Übergang mit Grund protokolliert» ist nicht belegt. Mit @kap-zustandsablauf (PR 20) zusammenführen
- [x] **Prüfen:** dog-core: «searching» hält dauerhaft an, wenn der Knochen nach dem ersten Sehen in einzelnen Bildern fehlt. Behoben? Sonst unter Offene Punkte PREN2 *(geprüft: bis 6 fehlende Frames werden überbrückt, bei anhaltendem Verlust hält «searching» weiterhin an → als Risiko in @kap-zustandsablauf festgehalten)*

Schnittstellen und Berechnungen
- [x] **Fehlt:** Schnittstellenbeschreibung (UART Pi ↔ Pico, I2C, USB/CSI, PWM). UART-Protokoll aus `Konzeption/UART/UART_PROTOCOL.docx` *(Entwurf PR 25, 04.12.: bitte prüfen)*
- [ ] **Entscheid:** UART-Protokoll festlegen: JSON oder binäres Bitfeld (Kommentar SAFE), Not-Aus in der Telemetrie (Traktanden 27.11.), `sitz`/`platz` oder `legs_front`/`legs_back`, `heading_rad` ohne IMU
- [ ] **Widerspruch:** Motortreiber: Energie-Text/Komponentenwahl L298N, Testbericht Motorenansteuerung DRI0002
- [ ] **Falsch:** UART: Das 50-Hz-JSON-Messpaket (ca. 350 B) passt bei 115200 Baud nicht auf die Leitung (17.5 statt 11.5 kB/s). Baudrate, Rate oder Format anpassen
- [x] **Fehlt:** Berechnungen: Auslegung Beinantrieb zusammenfassen (steht im Versuchsbericht) *(Entwurf PR 25, 04.12.: bitte prüfen)*
- [ ] **Prüfen:** Fahrgeschwindigkeit unter Last messen (theoretisch 1 m/s bei 240 min⁻¹, @kap-ber-geschwindigkeit)

Simulator (PR 19)
- [ ] **Fehlt:** Viewer-Screenshot (800 × 500) durch schärferen ersetzen, aufgenommen während einer Suche
- [ ] **Prüfen:** Annahmen im Robotermodell mit der Mechanik prüfen (Rumpf/Kopf, 2.8 kg, PLA-Dichte, Federrate 600 N/m, Servowelle). Klären, ob die Servolast 0.61 → 0.35 Nm im Bericht bleibt

Known Issues Simulator (Erin, 04.12.2026)
- [x] **Fehlt:** Bekannte Probleme in den Bericht aufnehmen *(Tabelle @tab-known-issues in @kap-offene-punkte, je ein Satz in @kap-simulator-grenzen und @kap-test-simulator)*:
  - Fundgeste «Suchen gefunden» im Simulator noch falsch. Gewünscht: Schwanz wedeln, abhocken, aufstehen, zurück
  - Roboter prallt beim Zurückgehen auf den Knochen, weil er nicht zuerst rückwärts fährt. Rückwärtsfahren mit den Rädern in PREN2 gründlich testen (noch nie getestet)
  - «Hier» funktioniert noch nicht (bewusste Priorisierung auf «Such»; Rahmen durch Modell und Simulator-Tests gegeben)
- [ ] **Prüfen:** Falls einer der drei Punkte vor der Abgabe behoben wird, @tab-known-issues und die Sätze in @kap-simulator-grenzen / @kap-test-simulator nachführen

### 3.6 Testnachweis
- [x] **Fehlt:** Einleitung (welche Funktionen kritisch sind und wie sie nachgewiesen werden) *(Entwurf PR 25, 04.12.: bitte prüfen)*
- [ ] **Fehlt:** Weitere Teilfunktionsmuster (Gestenerkennung auf dem Pi, Spracherkennung live, UART)
- [ ] **Widerspruch:** Objekterkennung YOLO-World: Tabelle 2/3 TP und 1/2 FP, Text 1/3 erkannt und beide Negativbilder korrekt
- [ ] **Fehlt:** Quelle für Whistle; Begründung, weshalb Picovoice Rhino nicht getestet wurde
- [ ] **Prüfen:** Spracherkennung «Unterscheidung eigenständiger Befehle muss verbessert werden» – mit Software.docx (Reaktion auf exaktes Zwischenergebnis) noch aktuell?
- [ ] **Veraltet:** Rechenauslastung (@kap-test-cpu) rechnet mit YOLOE-26n; nachtrainiertes Modell auf dem Pi 4 messen (Inferenzzeit, CPU) (PR 18)
- [ ] **Prüfen (PR 18):** Bestätigen, dass «sim-real-final» (Prüfstand Lauf 4) der exportierte best.pt aus «sim-real-2» ist
- [x] **Widerspruch (PR 18):** Konfusionsmatrix, Spalte «background» (25 Knochen-, 243 Personen-, 52 Schuh-Boxen ohne Objekt) passt nicht zur Precision 0.983 (vermutlich tiefere Konfidenzschwelle bei Ultralytics). Klären, bevor sie im Text erwähnt wird *(geklärt & in `anhang.typ` erklärt: Ultralytics nutzt conf=0.25 für die Matrix vs. F1-optimaler Schwellwert für Precision)*
- [ ] **Veraltet (PR 18):** Messung auf realen Bildern (Tabelle «Erkennungsrate auf 76 realen Bildern») mit sim-real-final wiederholen
- [ ] **Prüfen (PR 18):** Anzahl Bilder pro Feld im Prüfstand-Farbfeld prüfen (Randfelder evtl. nur wenige Bilder)
- [x] **Fehlt (PR 19):** Tabelle «Lauffähigkeit»: Gesten und vollständigen Lauf (Such → Fund → Fundsignal → Rückkehr) im Simulator durchführen und mit Datum und Commit eintragen, wenn möglich Video im ZIP *(getestet und bestanden, am 04.12. eingetragen)*
- [x] **Prüfen (PR 20):** Testbericht Motorenansteuerung ist «WIP» – Endfassung abwarten *(Abgeglichen mit der aktuellen Fassung im Abgabeordner, 04.12.: Wortlaut identisch)*
- [x] **Fehlt (PR 20):** Vollständige Gewichtsabschätzung (Versuchsbericht «Anhang C») in den Anhang *(Feedback MS3: im Anhang @tab-gewicht-anhang, Stand Excel 04.12.)*

### 3.4 Aufgabenstellung (Datenschutz, Nachhaltigkeit)
- [ ] **Prüfen:** Datenschutz (PR 20): Trainingsdaten mit Personen (Klasse «person», reale Bilder) – Einverständnis vorhanden?

### 4 Schlussdiskussion
- [x] **Fehlt:** Kosten und Funktionserfüllung, Offene Punkte/Risiken PREN2 *(Entwurf PR 25, 04.12.: bitte prüfen)*
- [ ] **Teilweise:** Nachhaltigkeit: Gerüst mit vorhandenen Zahlen (PR 25). Fehlt: gedruckte Masse und Druckzeit (Slicer/CAD), graue Energie mit Quelle, Akku-Zyklen
- [ ] **Fehlt:** Reflexion Arbeitsweise und Zusammenarbeit (Input Team: Stichworte pro Person)
- [ ] **Fehlt:** 3D-Druck-Menge ausweisen (Anforderung 5.03) und HSLU-Lagermaterial (50 %) im Budget kennzeichnen
- [ ] **Widerspruch:** `PREN-Budget.xlsx` vs. Komponentenwahl: gekaufte «Räder und Lenkrolle» (gewählt: gedruckte Räder), «RGB-Kamera» CHF 20.78 (gewählt: OV4689)
- [ ] **Fehlt:** Kunststück festlegen (Anforderung 2.09; im Konzept nicht beschrieben)
- [x] **Fehlt:** Offene Punkte PREN2: Knochen berühren – Ultraschall sieht den Knochen nicht, Schnauze bleibt 226 mm über dem Boden (Simulator, PR 19) *(in @kap-offene-punkte, PR 25)*
- [x] **Veraltet:** Tabelle «Umgang mit Rückmeldungen», Spalte «Umsetzung» nachführen *(PR 26: Spalte nachgeführt, MS2-Zeilen ergänzt)*

### 5/6 Quellen und Anhang
- [x] **Falsch (Vorgabe «keine Shop-Links»):** Shop-Links durch Datenblätter ersetzen: `hebu-servo-946r`, `hebu-sg90`, `bastelgarage-l298n`, `bastelgarage-dcgm`, `akkuking-eremit`
- [x] **Fehlt:** Quelle für Pinout Pico 2 (Fremdgrafik)
- [ ] **Fehlt:** Inhalt des elektronischen Anhangs (ZIP): Testprotokolle (Versuchsbericht Beinprüfstand 02.12., Testbericht Motorenansteuerung), Sitzungsprotokolle, Berechnungen, MkDocs-Doku von pren-software (PR 19)
- [ ] **Fehlt:** Sitzungsprotokolle: im Teams-Ordner nur SW2–SW4, Traktanden bis 27.11. (Eric/Samuel)
- [x] **Fehlt (PR 19):** Commit-Hash bzw. Tag der abgegebenen pren-software-Version (Anhang) *(PR 26: develop 8cc93f1 eingetragen, vor Abgabe prüfen)*

### Grafiken (`TODO(grafik-stil)`, siehe Abschnitt I)
- [ ] Neu aus PR 20: Blockschaltbild Energie, Zustandsdiagramm (Übersicht und UML), Kinematik-Skizze, Federwaage- und Oszilloskop-Foto, Handskizzen Testaufbau Servo und DC-Motor (in der DC-Motor-Skizze ist GP16 doppelt beschriftet)
- [ ] Aus PR 18/19: Ultralytics-Grafiken (training-*.png, «val_batch0_pred.jpg») ggf. im Diagrammstil neu zeichnen, Simulator-Grafiken

### Erledigt
- [x] Versuchsbericht: Strom beim Aufstehen und Messmittel geklärt, 36 % / 1.64 Nm korrigiert (Fassung vom 02.12., PR 20)
- [x] Übernommene Texte: Wortlaut beibehalten, Rechtschreib- und Grammatikfehler korrigiert (PR 20)
- [x] Datenschutz-Kapitel gefüllt (PR 20)
- [x] «Simulationsumgebung» (MS2-Text) durch Kapitel Simulator (@kap-simulator) ersetzt (PR 19)
- [x] Doppelter Anhang «Softwarearchitektur Simulator» nach dem Zusammenführen von PR 19 und PR 21 entfernt (PR 22)
- [x] Trainingsparameter (args.yaml) und 909 gerenderte Bilder (= datasets/sim-1000) bestätigt (PR 18)

## K. Rückmeldung Meilenstein 2

Quelle: `Projektunterlagen/Abgaben/Meilenstein 2/Rückmeldung.pdf` (OneDrive, handschriftliche Notizen der Betreuung im Bericht v3.1.0). Die Notizen sind kurz; die Spalte «Punkt» gibt den Wortlaut (soweit lesbar) und unsere Deutung wieder. Kapitel- und Seitenangaben beziehen sich auf den MS2-Bericht, in Klammern die Stelle im MS3-Bericht. Im Code zusätzlich als `// TODO: Rückmeldung MS2` markiert. Status: **offen**, **teilweise**, **erledigt**, **siehe J/H** (schon in einer anderen Liste erfasst).

Positiv vermerkt (Häkchen, nichts zu tun): Einleitung (S. 1), Soll-Ist-Vergleich (S. 2), Verlinkung im Vorgehen 3.1 («Link ✓», S. 4), Risikoanalyse (S. 26).

| Kap. MS2 (MS3) | Punkt | Status |
|---|---|---|
| 3.2 Morph. Kasten, S. 5 (`loesungsfindung.typ` @fig-morph-kasten) | «Die einzigen Bilder – schade»: Die Design-Skizzen A/B/C im Kasten sind die einzigen Bilder der Beinvarianten. Mehr Skizzen/Bilder zeigen (z. B. Designvarianten als eigene Abbildung, Übersichtszeichnung) | offen |
| 4.1 Übersicht, S. 6 (@tab-varianten-uebersicht) | «Skizze A / Skizze C – wo? Link»: Auf die Skizzen wird verwiesen, sie sind aber nirgends als Abbildung referenzierbar. Abbildung der Designvarianten einfügen und verlinken (auch in den Varianten «Schnell» und «Spass», Mechanik/Design) | offen |
| 4.1 Übersicht, S. 6 (@tab-varianten-uebersicht) | «Aussage Tabelle? Schlussfolgerung? Siehe Kap. 4.2?»: Tabelle steht ohne Aussage da. Schlussfolgerung formulieren oder Tabelle herausnehmen (Team-Notiz 13.11. «4.1: Tabelle rausnehmen») | erledigt (Stand docs/milestone-3, 04.12.) |
| 4.2.1 Fortbewegung, S. 8 (@kap-basis-fortbewegung) | Skizze «Vorteile / Risiken»: Als einziger Abschnitt der gemeinsamen Basis ohne Vorteile-/Risiken-Box. Box ergänzen | erledigt (Stand docs/milestone-3, 04.12.) |
| 4.2.3 Navigation, S. 9 (@kap-basis-navigation) | «Entsprechend voll Sensor-Fusion»: Das Vergleichen von Encoder und IMU mit «Mittelungsverfahren» als Sensorfusion benennen und das Verfahren konkretisieren (z. B. Komplementär- oder Kalman-Filter) | offen |
| 4.2.3 Navigation, S. 9 (@kap-basis-navigation) | «VSLAM – Verweis»: Quelle für SLAM/VSLAM fehlt im Lösungskonzept (in der Technologierecherche ohne Quelle). Zudem SLAM und V-SLAM getrennt betrachten (MS1) | erledigt (Stand docs/milestone-3, 04.12.) |
| 4.2.3 Navigation, S. 9 (@kap-basis-navigation) | «Stimmt die Behauptung?»: Aussage «zu rechenintensiv und mit dem Budget nicht umsetzbar» belegen (Zahlen, Quelle) oder abschwächen | offen |
| 4.2.3 Navigation (@kap-basis-navigation) | IMU als Backup beschreiben (Besprechung 13.11.) | erledigt (Stand docs/milestone-3, 04.12.) |
| 4.2.5 Objekterkennung, S. 10 (@kap-basis-erkennung) | «2× verweisen»: Quellen für YOLOE-26n und das NCNN-Format. YOLOE ist inzwischen zitiert (@ultralytics-yoloe), NCNN noch nicht. Text wird durch das nachtrainierte YOLO26n ohnehin ersetzt (PR 18) | teilweise |
| 4.2.5 Spracherkennung, S. 11 (`loesungskonzept.typ` Spracheingabe) | «Vosk ?»: Quelle bzw. kurze Erklärung zu Vosk. Im MS3-Text mit @vosk zitiert | erledigt |
| 4.2.7 Simulationsumgebung, S. 12 (@kap-simulator) | «Verweise» bei MediaPipe, Vosk, Knochenerkennung, Webots, CoppeliaSim, Gazebo, ROS 2: Quellen fehlten. Text durch das Kapitel Simulator ersetzt (PR 19). Dort werden MediaPipe und Vosk (@tab-simulator-ersatz) ohne Quelle genannt (zitiert erst in @kap-basis-erkennung), Webots/Gazebo/ROS 2 nicht mehr. Beim ersten Nennen zitieren | teilweise |
| 4.3–4.5 Varianten, S. 13 (@kap-variante-schnell ff.) | «Einleitung, Verweis morph. Kasten»: Jede Variante mit einem einleitenden Satz beginnen und auf die gewählte Linie im morphologischen Kasten verweisen | offen |
| 4.3.1 «Schnell», Antrieb, S. 13 (@kap-schnell-mechanik) | «Navigation? IMU reicht nicht → Risiko» und Skizze «Vorteile / Risiken»: Ohne Encoder reicht die IMU für die Navigation vermutlich nicht. Als Risiko festhalten und für den Antrieb eine Vorteile-/Risiken-Box ergänzen (Widerspruch Encoder auch in J) | erledigt (Stand docs/milestone-3, 04.12.) |
| 4.5.4 «Spass», Simulation, S. 19 (@kap-variante-spass) | «(Abschnitt 4.2.7)» eingekreist: Querverweis als Link. Im MS3-Bericht als @kap-basis-simulation verlinkt | erledigt |
| 5.1 Paarweiser Vergleich, S. 20 (@tab-paarweiser-vergleich) | «Bold»: Spalte mit den Kürzeln (Fb, De, An …) fett setzen, damit Zeilen- und Spaltenköpfe lesbar sind | offen |
| Gesamter Bericht | Kapitel besser untereinander verlinken (Besprechung 13.11.); in MS3 weitgehend mit `@kap-…` umgesetzt, am Schluss nochmals durchsehen | teilweise, siehe H |
| 4 Schlussdiskussion (@tab-rueckmeldungen) | Punkte dieser Liste in die Tabelle «Umgang mit Rückmeldungen» (Zeilen MS 2) aufnehmen und Spalte «Umsetzung» nachführen | offen, siehe J |

## L. Feedback Meilenstein 3 (Teamreview 04.12.2026)

Quelle: OneDrive `Abgaben/Schlussdokumentation/MS3/MS3_Feedback.md`.

| Punkt | Rückmeldung | Umsetzung |
|---|---|---|
| – | Fehlende Kapitel (Bild im Teams-Chat, Samuel) | offen: Bild liegt nur im Teams-Chat |
| 1 | Zusammenfassung: Raddurchmesser, Akkuenergie zu genau; Ausblick PREN2 mit fertigem Aufbau | erledigt: Zahlen gerundet bzw. entfernt, Ausblick ergänzt |
| 2 | 3.7 Projektsupport: VS Code für MCU-Code | erledigt |
| 3 | Titelbild aus CAD | erledigt (`assets/titelbild-cad.jpg`, Vorlage hat neu `cover-image`) |
| 4 | 6.4.2 NWA: Grundlage Technologierecherche, aber neue Bewertung durch weitere Recherche und Evaluation | erledigt (Text Nutzwertanalyse) |
| 4 | 6.3 Morphologischer Kasten in der Übersicht der Lösungsvarianten löschen | erledigt (Abbildung und Asset entfernt) |
| 5 | 7.3.2/7.3.4/7.3.5/7.4: Kamera ist das Raspberry Pi Camera Module 3 (CSI-Flachbandkabel), nicht USB | erledigt (Sensorik, Systemdiagramm, Komponentenliste, Softwarediagramm, Anhang Pinbelegung, Glossar) |
| 5 | 7.3.6.5 Servoschiene: Wandler > 12 A statt < 12 A | erledigt |
| 5 | 7.6 Tabelle Schnittstellen entfernen, nur UART | erledigt |
| 6 | Seite 91 Tabelle unten Zeilen übereinander | erledigt im separaten Dokument Schlussdiskussion (Tabelle umbrechbar) |
| 7 | KI-Verzeichnis beim Quellenverzeichnis | erledigt (Erstfassung, Team ergänzt Werkzeuge) |
| 8 | Excel-Tabellen in den Anhang (Projektplanung, Gewicht, Komponentenwahl) | erledigt: Projektplan, Gewichtsabschätzung, Komponentenwahl im Anhang |
| 9 | 8.6.2 Gewichtsabschätzung fehlt im Anhang | erledigt; Hinweis zu Akku 630 g (Versuchsauslegung) vs. 400 g (Excel aktuell) im Text |
| – | Kapitel 10 Schlussdiskussion aus der Abgabe nehmen, separat überarbeiten | erledigt: `docs/entwuerfe/schlussdiskussion/` (eigenes PDF, Verweise auf MS3 als «MS3, Abschnitt …») |

Offen aus dem Feedback:
- [ ] **Fehlt:** Fehlende Kapitel gemäss Bild von Samuel (Teams-Chat) – Bild nachliefern
- [ ] **Prüfen:** KI-Verzeichnis durch das Team ergänzen (weitere Werkzeuge) und bestätigen
- [ ] **Veraltet:** Gewichtsabschätzung (Excel) zählt noch 2 × NFP-GW4058 (720 g) und die Weitwinkel-Kamera; gewählt sind DCGM-3865 und Camera Module 3 Standard

