// ─────────────────────────────────────────────────────────────
//  Kapitel: Lösungskonzept (Gesamtfunktionsmuster)
//  Wird in «doc.typ» per #include eingebunden.
//  (Input 10: ca. 20 Seiten, 30 %)
// ─────────────────────────────────────────────────────────────

// ── Hilfsfunktionen ──────────────────────────────────────────

// Einheitlicher Diagramm-Stil (Farben, Pfeile, Blöcke)
#import "../../../library/diagramme.typ": *

// ─────────────────────────────────────────────────────────────
//  Grafik-TODOs: Alle Abbildungen sollen am Ende im einheitlichen Stil aus
//  «library/diagramme.typ» erscheinen. Markierung im Code: «TODO(grafik-stil)».
//  Übersicht: wiki/tasks.md, Abschnitt «I. Einheitlicher Grafikstil».
// ─────────────────────────────────────────────────────────────

= Lösungskonzept <kap-loesungskonzept>

== Übersicht <kap-konzept-uebersicht>

// TODO: Übersichtszeichnung / Übersichtsmodell inkl. wichtigster Dimensionen, Kontextdiagramm.

== Mechanik <kap-mechanik>

// TODO: Aufbau, Komponenten, Antriebe.

== Elektronik und Energieversorgung <kap-elektronik>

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

// TODO: Softwaresubsysteme.

== Abläufe und Zustände <kap-ablaeufe>

// TODO: Ablaufdiagramm, Zustandsdiagramm.

== Schnittstellen <kap-schnittstellen>

// TODO: Schnittstellenbeschreibungen. Vorhandenes Material (1:1 im Anhang, @kap-anhang-pinbelegung):
//   UART Pi ↔ Pico, I2C, USB/CSI (Abschnitt «Raspberry Pi 4 – Belegung»), PWM-Slices.
//   Protokoll: «Konzeption/UART/UART_PROTOCOL.docx».

== Berechnungen <kap-berechnungen>

// TODO: Wichtige Berechnungen (Resultate). Die Auslegung des Beinantriebs (3 kg, 7.4 N,
//   862 N·mm aus NX) steht im Versuchsbericht, Abschnitt «Erwartung aus der NX-Simulation»
//   (@kap-test-bein-erwartung). Hier bei Bedarf durch Verfassende zusammenfassen.

== Simulator <kap-simulator>

// TODO: «Digitaler Twin» (Softwarearchitektur-Dokumentation im Anhang).
