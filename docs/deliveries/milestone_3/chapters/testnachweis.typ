// ─────────────────────────────────────────────────────────────
//  Kapitel: Testnachweis der kritischen Funktionen
//  Wird in «doc.typ» per #include eingebunden.
//  (Input 10: ca. 10 Seiten, 15 %)
// ─────────────────────────────────────────────────────────────

= Testnachweis der kritischen Funktionen <kap-testnachweis>

// ── Hilfsfunktionen ──────────────────────────────────────────

// Platzhalter aus dem Originaltext (Wortlaut unverändert, nur rot hervorgehoben – vor der Abgabe klären!)
#let offen(body) = text(fill: rgb("#b91c1c"))[#body]

// TODO: Einleitung: welche Funktionen als kritisch gelten und wie sie nachgewiesen werden.
// TODO: Weitere Teilfunktionsmuster ergänzen (z. B. Objekterkennung, Spracherkennung, Antrieb).

== Beinprüfstand <kap-test-beinpruefstand>

// ┌ Text 1:1 aus «Versuchsbericht_Beinpruefstand.docx» (OneDrive Abgaben/Schlussdokumentation).
// │ Kopfzeile Original: «PREN Team 03 · Jan Grisiger · 26.11.2026»
// │ Wortlaut nicht verändert. Technisch angepasst:
// │   – Abbildungs-/Tabellenverweise («Abbildung 2») als Typst-Verweise (Nummern automatisch)
// │   – Quellenangabe «(HEBU-shop, o. J.)» im IEEE-Stil der Vorlage: @hebu-servo-946r
// └ Bildunterschriften wie im Original.

=== Ziel <kap-test-bein-ziel>

Der Versuch prüft, ob ein Bein beim Aufstehen ein Viertel der Auslegungsmasse von 3 kg (7.4 N) heben kann, und vergleicht das Ergebnis mit der NX-Simulation.

=== Versuchsaufbau <kap-test-bein-aufbau>

Ein Schlitten auf einer senkrechten Linearführung ersetzt den Rumpf und trägt Servo und Bein. Dreht der Servo, streckt sich das Bein und hebt den Schlitten an.

// TODO(grafik-stil): Foto 1:1 übernommen. Am Ende einheitlich zuschneiden (gleiches
//   Seitenverhältnis/Breite wie andere Fotos), Beschriftungen im Diagramm-Stil (Inter, 8 pt).
#figure(
  image("../assets/beinpruefstand-aufbau.jpg", height: 9cm),
  caption: [Prüfstand],
) <fig-beinpruefstand>

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Bauteil], [Ausführung]),
    [Linearführung], [Profilschiene mit Laufwagen (Rexroth)],
    [Antrieb], [Digital Servo 946R MG, Metallgetriebe],
    [Bein], [Viergelenk, 3D-gedruckt, Gelenkachsen aus Alustab],
    [Rad], [3D-gedruckt, rollt auf der Grundplatte],
    [Messmittel], [Federwaage für den Widerstand am Rad, #offen[\[Netzteil oder Multimeter\]] für den Strom],
  ),
  caption: [Bauteile],
) <tab-beinpruefstand-bauteile>

=== Erwartung aus der NX-Simulation <kap-test-bein-erwartung>

Die Gewichtsabschätzung ergibt 1.5 kg für Torso und Kopf. Mit Sicherheitsfaktor 2 wird auf 3 kg ausgelegt:

$ F_"Bein" = (m_"Ausl" dot g) / 4 = (3 "kg" dot 9.81 "m/s"^2) / 4 = 7.4 "N" $

NX liefert für diese Last ein maximales Moment von rund 862 N·mm bei 90° (@fig-nx-moment). Das liegt unter dem Haltemoment des Servos von 1.52 Nm bei 7.2 V @hebu-servo-946r.

// TODO(grafik-stil): NX-Export 1:1 übernommen (Farbverlauf, NX-Schrift). Am Ende als eigener
//   Graph im einheitlichen Stil neu zeichnen (NX-Daten als CSV, Farbe stil.reihen.at(0)).
//   Hinweis: Text nennt «bei 90°», die x-Achse zeigt die Zeit (s).
#figure(
  image("../assets/beinpruefstand-nx-moment.jpg", width: 80%),
  caption: [Momentenverlauf am Servo beim Aufstehen (NX)],
) <fig-nx-moment>

=== Versuchsdurchführung <kap-test-bein-durchfuehrung>

Entscheidend ist die Kraft am Rad: Widerstand am Rad plus Zusatzgewicht.

$ F_"Rad" = F_S + m_Z dot g $

+ Widerstand am Rad $F_S$ mit der Federwaage messen (Servo stromlos).
+ Bein ohne Zusatzgewicht aufstehen lassen, fünfmal hintereinander, und den Strom ablesen.
+ Gewicht in 250-g-Schritten erhöhen, bis der Servo es nicht mehr schafft.

=== Ergebnisse <kap-test-bein-ergebnisse>

#figure(
  table(
    columns: (1fr, auto, auto),
    table.header([Grösse], [Erwartung], [Messung]),
    [Widerstand am Rad $F_S$ (Federwaage)], [–], [10 – 14 N],
    [Aufstehen ohne Zusatzgewicht], [ja], [ja, knapp],
    [Strom beim Aufstehen], [–], [#offen[\[3.5 A prüfen\]]],
    [Zusatzgewicht möglich], [–], [nein],
    [Grösste geschaffte Kraft am Rad], [7.4 N], [10 – 14 N],
  ),
  caption: [Messung und Erwartung],
) <tab-beinpruefstand-ergebnisse>

=== Auswertung <kap-test-bein-auswertung>

// TODO(inhalt): Zahlen mit Jan prüfen (Wortlaut bewusst nicht geändert):
//   10 N / 7.4 N = 1.35 → 35 % (im Text 36 %); 862 N·mm · 14 / 7.4 = 1.63 Nm (im Text 1.64 Nm).
Das Bein schaffte 10 bis 14 N am Rad, also mindestens 36 % mehr als die Auslegungslast von 7.4 N. Nach NX braucht es dafür:

$ M_"Servo" = M_"NX" dot F_"Rad" / F_"Bein" = 862 "N·mm" dot (10 ... 14 "N") / (7.4 "N") approx 1.17 ... 1.64 "Nm" $

Das liegt im Bereich des Haltemoments des Servos (1.52 Nm bei 7.2 V). Dass er nur knapp aufstand, bestätigt also die Simulation. Die tatsächliche Grenze des Beins bleibt offen, weil die Reibung der Schiene die Last bestimmt und stark streut.

=== Fazit <kap-test-bein-fazit>

Das Bein trägt die Auslegungslast von 3 kg mit Reserve, und die NX-Simulation ist bestätigt. Für weitere Versuche sollte die Reibung der Schiene gesenkt werden.
