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
- [ ] IMU als Backup beschreiben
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

## J. Offene Punkte aus den übernommenen Kapiteln (27.11.)
- [x] Versuchsbericht: Strom beim Aufstehen («3.5 A prüfen») und Messmittel («Netzteil oder Multimeter») klären (Jan) – erledigt mit Fassung vom 02.12.
- [x] Versuchsbericht: 36 % → 35 %, 1.64 Nm → 1.63 Nm prüfen (Jan) – erledigt mit Fassung vom 02.12.
- [x] Texte wurden 1:1 übernommen (keine Korrekturen). Seit 04.12. gilt: Wortlaut übernehmen, Rechtschreib- und Grammatikfehler aber korrigieren – in allen übernommenen Texten umgesetzt.
- [ ] Verbindungstexte fehlen noch: Systemdiagramm im Lösungskonzept, Schnittstellen und Berechnungen (Material dafür liegt 1:1 im Anhang bzw. im Testnachweis)
- [ ] Servo-Quelle: Shop-Link durch Datenblatt ersetzen (`quellen.bib`, `hebu-servo-946r`)
- [ ] Systemdiagramm: «Led-control» beim Pico vs. LED-Matrix am Raspberry Pi klären, «PMW» → «PWM»
- [ ] Hauptschalter: Entscheid ADC oder Hilfskontakt
- [ ] Schnittstellen: UART-Protokoll aus `Konzeption/UART/UART_PROTOCOL.docx` ergänzen

## K. Integration Schlussdokumentation (04.12.)
- [ ] Energieversorgung: «Mittels ADC des Raspberry Pi» – der Pi 4 hat keinen ADC, mit Verfassenden klären (`loesungskonzept.typ`)
- [ ] Objekterkennung «Such»/«Hier» (Software.docx) nennt YOLOE-26n; an nachtrainiertes Modell (PR 18) angleichen
- [ ] Testbericht Motorenansteuerung ist «WIP» – Endfassung abwarten
- [ ] Gewichtsabschätzung (Versuchsbericht «Anhang C») in den Anhang aufnehmen
- [ ] Neue Grafiken (Blockschaltbild Energie, Zustandsdiagramme, Handskizzen Testaufbau, Oszilloskop) im einheitlichen Stil prüfen (`TODO(grafik-stil)`)
