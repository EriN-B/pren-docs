// ─────────────────────────────────────────────────────────────
//  Kapitel: Einleitung und Zielsetzung
//  Wird in «doc.typ» per #include eingebunden.
//  (Input 10: ca. 3 Seiten, 4 %)
//  Übernommen aus Meilenstein 3 (11.12.2026), Wortlaut unverändert.
//  Zielstruktur: 2.1 Ausgangslage, 2.2 Zielsetzung und Aufbau des Berichts, 2.3 Aufgabenskizze.
// ─────────────────────────────────────────────────────────────

= Einleitung <kap-einleitung>

// Neu geschrieben (Claude, 04.12.2026) auf Basis der Aufgabenstellung und des Aufbaus nach Input 10.

== Ausgangslage <kap-ausgangslage>

Das Modul PREN behandelt dieses Jahr das Thema «interaktive Roboter». Solche Roboter nutzen Sensoren, Kameras und künstliche Intelligenz, um auf menschliche Anweisungen zu reagieren, und zeigen Reaktionen wie Töne, Signale oder Körperbewegungen @aufgabe. Die Aufgabe ist, mit den verfügbaren Mitteln einen kompakten Roboter zu entwickeln, der autonom auf Sprach- und Gestenbefehle reagiert und die Eigenschaften eines Hundes zeigt. Der Roboter muss sich selbstständig bewegen, mit einer fremden Person interagieren, die Befehle eindeutig quittieren und einen «Knochen» suchen und finden @aufgabe.

Die Funktion wird am Ende von PREN2 in einem Wettbewerb geprüft. Der Roboter reagiert im Interaktionsbereich auf die Befehle «Sitz», «Platz», «Auf», «Hier» und «Brav», sucht nach dem Befehl «Such» den Knochen im Suchfeld, meldet den Fund und kehrt innerhalb von 2 min ins Startfeld zurück, wo er sich mit einem akustischen Signal hinsetzt. Zusätzlich führt er ein Kunststück vor (@fig-aufgabenskizze).

== Zielsetzung und Aufbau des Berichts <kap-zielsetzung>

// TODO(schlussbericht): Zielsetzung beschreibt noch Meilenstein 3 (Freigabe Gesamtkonzept, 80 % Dokumentation); für den Schlussbericht anpassen.

In PREN1 erarbeitet das Team das Lösungskonzept, das in PREN2 als Funktionsmuster gebaut wird @aufgabe. Meilenstein 3 ist die Freigabe dieses Gesamtkonzepts: Es soll ersichtlich sein, wie das Funktionsmuster realisiert wird, alle Teilfunktionen sollen im Detail festgelegt und die kritischen Punkte mit Teilfunktionsmustern oder Berechnungen verifiziert sein. Dazu gehört eine erste lauffähige Version des Simulators, der die Befehlserkennung und die Objektsuche visualisiert. Die Dokumentation soll zu 80 % fertig sein und folgt bereits der Struktur des Schlussberichts.

// TODO(schlussbericht): Verweise wieder als Labels setzen, sobald die Kapitel existieren:
//   Kapitel 3 → @kap-projektmanagement, Kapitel 4 → @kap-anforderungen, Kapitel 5 → @kap-funktionszerlegung,
//   Kapitel 6 → @kap-loesungsfindung, Kapitel 7 → @kap-loesungskonzept, Kapitel 8 → @kap-testnachweis,
//   Abschnitt 9.2 → @kap-datenschutz, Kapitel 9 → @kap-schlussdiskussion.
//   Nummern gemäss Zielstruktur; Aufzählung an die Zielstruktur anpassen (z. B. Datenschutz neu in Kapitel 9).
Kapitel 3 beschreibt Ziele, Organisation, Planung mit Soll-Ist-Vergleich und Risiken. Kapitel 4 enthält die Anforderungsliste. Kapitel 5 gliedert das System in Funktionsbereiche und fasst die Technologierecherche zusammen. In Kapitel 6 werden daraus mit dem morphologischen Kasten drei Lösungsvarianten gebildet und mit einer Nutzwertanalyse bewertet. Kapitel 7 beschreibt das gewählte Lösungskonzept mit Mechanik, Elektronik, Software, Schnittstellen, Berechnungen und Simulator. Kapitel 8 weist die kritischen Funktionen mit Tests und Teilfunktionsmustern nach. Abschnitt 9.2 behandelt Datenschutz, Datensicherheit sowie gesellschaftliche und ethische Aspekte, und Kapitel 9 schliesst mit Nachhaltigkeit, Kosten, offenen Punkten und der Reflexion ab.

// Ursprünglich aus Meilenstein 1, Kapitel «Aufgabenskizze».
// Querformat, damit die Skizze möglichst gross dargestellt wird
#[
  #set page(flipped: true)

  == Aufgabenskizze <kap-aufgabenskizze>

  @fig-aufgabenskizze fasst die Aufgabenstellung @aufgabe zusammen: die Befehle im Interaktionsbereich (r = 1.5 m), die Suche im Suchbereich (Kreissegment 30°, r = 5 m) und das Kunststück mit den jeweiligen Zeitvorgaben.

  #align(center + horizon)[
    #figure(
      image("../assets/aufgabenskizze.png", height: 12cm),
      caption: [Aufgabenskizze],
    ) <fig-aufgabenskizze>
  ]
]
