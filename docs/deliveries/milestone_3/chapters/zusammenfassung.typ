// ─────────────────────────────────────────────────────────────
//  Kapitel: Zusammenfassung
//  Wird in «doc.typ» per #include eingebunden.
//  (Input 10: ca. 1 Seite, 3 %)
// ─────────────────────────────────────────────────────────────

= Zusammenfassung <kap-zusammenfassung>

// Neu geschrieben (Claude, 04.12.2026) aus den Ergebnissen dieses Berichts.
// TODO: Am Schluss mit dem finalen Stand abgleichen (Zahlen, offene Punkte); optional Bild (Rendering) ergänzen.

Team 03 entwickelt im Modul PREN einen autonomen Roboterhund, der auf Sprach- und Gestenbefehle reagiert, einen Knochen im Suchfeld findet und innerhalb von 2 min ins Startfeld zurückkehrt @aufgabe. Dieser Bericht beschreibt das Gesamtkonzept zur Freigabe in Meilenstein 3.

Aus einer Technologierecherche zu zwölf Funktionsbereichen wurden mit einem morphologischen Kasten drei Lösungsvarianten gebildet. Die Nutzwertanalyse bevorzugt die Variante «Spass», die in keinem Kriterium schlechter abschneidet als die anderen. Der Roboter fährt auf vier Rädern mit 80 mm Durchmesser, vorne angetrieben von zwei Getriebemotoren mit Encoder, hinten mit Omni-Rädern. Vier Knickbeine mit je einem Servo ermöglichen die Haltungen «Sitz», «Platz» und «Auf». Ein Raspberry Pi 4 erkennt Objekte, Gesten und Sprache lokal und steuert den Ablauf mit einem Zustandsautomaten; ein Raspberry Pi Pico 2 übernimmt die Motoren, Servos und Sensoren. Ein LiFePO4-Akku mit 51.2 Wh versorgt das System; ein Lauf braucht auch unter Volllast nur rund 13 % davon.

Die kritischen Funktionen sind nachgewiesen: Ein nachtrainiertes YOLO26n-Modell erkennt den Knochen im Simulator-Prüfstand in 97 % der Fälle ohne Fehlalarme und auf realen Bildern mit einer Precision von 0.983. Ein Beinprüfstand zeigt, dass ein Bein mindestens 32 % mehr als die Auslegungslast hebt, der Servo dabei aber nahe an seinem Haltemoment arbeitet. Die Ansteuerung von Servos und Radmotoren mit dem Pico ist getestet. Ein Simulator mit Physik-Engine führt die echte Robotersoftware auf gerenderten Kamerabildern aus und hat einen vollständigen Lauf von der Suche bis zur Rückkehr gezeigt. Die Kosten liegen mit CHF 147.70 in PREN1 und geplanten CHF 448.22 insgesamt im Budget.

Offen für PREN2 sind vor allem das Berühren des Knochens, die Tests von Gesten- und Spracherkennung live auf dem Raspberry Pi, das UART-Protokoll sowie das Gewicht, das die Beinservos begrenzt.

