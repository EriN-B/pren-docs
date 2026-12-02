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
// TODO: Weitere Teilfunktionsmuster ergänzen (z. B. Fahrantrieb, Gestenerkennung auf dem Raspberry Pi,
//       Spracherkennung live über Mikrofon, UART-Kommunikation).

// ┌ Abschnitte Objekterkennung, Spracherkennung und Rechenauslastung übernommen aus MS2
// │ (git show e7c3735:docs/deliveries/milestone_2/chapters/loesungsprinzipien.typ),
// │ ursprünglich aus «Sprach- und Objekterkennung.docx». Wortlaut weitgehend unverändert,
// └ in die Gliederung Ziel/Vorgehen – Ergebnisse – Auswertung gebracht.

== Objekterkennung <kap-test-objekterkennung>

=== Ziel und Vorgehen

Zur Erkennung des Knochens wurden YOLO-World @ultralytics-yoloworld und YOLO-26n @ultralytics-yolo26 vorgesehen. Da YOLO-26n Fine-Tuning benötigt, ist es kaum sinnvoll. Bei der genaueren Evaluation von YOLO-World ist das Modell YOLOE-26n @ultralytics-yoloe aufgefallen. Es ist kleiner als das World-Modell, benötigt aber kein eigenes Training. Beide Modelle wurden auf einem Raspberry Pi 4 getestet. Dabei wurden drei Positivbilder mit Knochen und zwei Negativbilder ohne Knochen verwendet.

Für den späteren Videobetrieb wurde YOLOE-26n auf die Ausgabe von Bounding Boxes ohne Segmentierung reduziert und im NCNN-Format exportiert. Das Modell verwendet eine feste Eingabeauflösung von 512 × 384 Pixeln und einen Konfidenzschwellwert von 0.30. Die vier Textbeschreibungen «bone», «dog bone», «dog chew bone» und «chew toy» sind im exportierten Modell fest hinterlegt. Neue Beschreibungen erfordern einen erneuten Export.

=== Ergebnisse

@tab-test-objekterkennung zeigt die Ergebnisse beider Modelle.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (1fr, auto, auto),
      align: (x, _) => if x == 0 { left } else { center },
      table.header([Kriterium], [YOLO-World], [YOLOE-26n]),
      [Ø Inferenzzeit], [2.06 s], [0.235 s],
      [FPS], [0.12], [4.20],
      [Ø CPU-Auslastung], [136 %], [179 %],
      [True Positives], [2/3], [3/3],
      [False Positives], [1/2], [0/2],
      [Total Ergebnisse], [3/5], [5/5],
    )
  },
  caption: [Vergleich der Objekterkennung auf dem Raspberry Pi 4],
) <tab-test-objekterkennung>

=== Auswertung

YOLOE-26n mit NCNN wird bevorzugt, da alle fünf Testbilder korrekt ausgewertet wurden und der separate Leistungstest durchschnittlich 4.26 Bilder pro Sekunde erreichte. YOLO-World erkannte im letzten Vergleichstest nur eines der drei Positivbilder. Bei beiden Modellen wurden die zwei Negativbilder korrekt zurückgewiesen.
// TODO: Widerspruch klären – Tabelle: YOLO-World 2/3 TP und 1/2 FP; Text: 1/3 erkannt, beide
//       Negativbilder korrekt zurückgewiesen, aber im nächsten Absatz «ein False Positive».

YOLOE-26n mit NCNN benötigt während der Inferenz zwar mehr CPU-Leistung, verarbeitet die Bilder jedoch wesentlich schneller. Bei YOLO-World trat zudem ein False Positive auf (@fig-yoloworld-fp). Aufgrund der längeren Inferenzzeit und geringeren Zuverlässigkeit wird dieses Modell nicht weiter priorisiert.

#figure(
  image("../assets/yoloworld-false-positive.jpg", width: 70%),
  caption: [False Positive von YOLO-World: Murmeltier als «dog chew bone» erkannt (Konfidenz 0.357)],
) <fig-yoloworld-fp>

Die Tests wurden noch nicht mit der endgültigen Kamera durchgeführt.

#pagebreak()
== Spracherkennung <kap-test-spracherkennung>

=== Ziel und Vorgehen

Für die Spracherkennung wurden Whisper @whisper, Whistle und Vosk @vosk auf einem Raspberry Pi 4 verglichen. Gemessen wurden die Verarbeitungszeit einer Audioaufnahme von 12.14 s, die CPU-Auslastung und die Erkennung von sechs gesprochenen Testwörtern.
// TODO: Quelle für Whistle ergänzen; Picovoice Rhino – Begründung, weshalb nicht getestet.

=== Ergebnisse

Alle drei Modelle erkannten die sechs gesprochenen Testwörter korrekt (@tab-test-spracherkennung).

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (1fr, auto, auto, auto),
      align: (x, _) => if x == 0 { left } else { center },
      table.header([Modell], [Verarbeitungszeit (12.14 s Audio)], [CPU-Auslastung], [Testergebnisse]),
      [Whisper], [50.87 s], [362.6 %], [Alle bestanden],
      [Whistle], [5.18 s], [353.1 %], [Alle bestanden],
      [Vosk], [2.76 s], [99 %], [Alle bestanden],
    )
  },
  caption: [Vergleich der Spracherkennung auf dem Raspberry Pi 4],
) <tab-test-spracherkennung>

Die CPU-Auslastung bezieht sich auf die vier Kerne des Raspberry Pi 4, wobei 100 % einem vollständig ausgelasteten Kern entsprechen.

=== Auswertung

Vosk wird bevorzugt, da es die kürzeste Verarbeitungszeit und mit Abstand die geringste CPU-Auslastung aufwies.

Whisper wird aufgrund der sehr langen Verarbeitungszeit ausgeschlossen. Bereits bei alleiniger Ausführung benötigte das Modell rund 50 Sekunden für eine zwölf Sekunden lange Aufnahme.

Whistle verarbeitet die Aufnahme zwar schneller als in Echtzeit, beansprucht dabei jedoch nahezu alle vier CPU-Kerne. Bei gleichzeitiger Objekterkennung ist deshalb mit erheblichen Leistungseinbussen zu rechnen.

Vosk beansprucht dagegen nur ungefähr einen CPU-Kern und lässt somit deutlich mehr Ressourcen für die Bildverarbeitung frei.

Die Unterscheidung zwischen eigenständigen Sprachbefehlen und Wörtern innerhalb gewöhnlicher Sätze muss noch verbessert werden. Auch die Erkennung über ein Mikrofon im Livebetrieb steht noch aus.

== Rechenauslastung bei gleichzeitigem Betrieb <kap-test-cpu>

Die Tests zur Objekt- und Spracherkennung (@kap-test-objekterkennung, @kap-test-spracherkennung) wurden auf einem Raspberry Pi 4 mit vier CPU-Kernen durchgeführt. Aus den gemessenen CPU-Auslastungen lässt sich der gleichzeitige Betrieb abschätzen (@tab-cpu-kombination).

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (1fr, auto, auto),
      align: (x, _) => if x == 0 { left } else { center },
      table.header([Modellkombination], [Addierte CPU-Auslastung], [Verbleibende Kapazität]),
      [YOLOE-26n + Vosk], [279 %], [121 %],
      [YOLO-World + Vosk], [236 %], [164 %],
      [YOLOE-26n + Whistle], [565 %], [keine],
      [YOLOE-26n + Whisper], [547 %], [keine],
    )
  },
  caption: [Abschätzung der CPU-Auslastung auf dem Raspberry Pi 4 bei gleichzeitigem Betrieb],
) <tab-cpu-kombination>

Da maximal 400 % CPU-Leistung zur Verfügung stehen, können die Kombinationen mit Whisper und Whistle ihre einzeln gemessene Verarbeitungsgeschwindigkeit bei gleichzeitiger Ausführung nicht aufrechterhalten. Dadurch wären Verzögerungen zu erwarten.

YOLOE-26n und Vosk benötigen zusammen rechnerisch ungefähr 279 % CPU-Leistung. Damit verbleiben rund 121 % für Gestenerkennung, Navigation und weitere Systemprozesse, wobei nicht alle gleichzeitig laufen.

Der Raspberry Pi 4 könnte die bevorzugte Modellkombination somit grundsätzlich bewältigen. Allerdings ist unklar, ob die verbleibende Rechenleistung für alle weiteren Funktionen ausreicht. Der Raspberry Pi 5 bietet durch seinen leistungsfähigeren Prozessor zusätzliche Reserven. Falls im Verlauf weiterer Tests Bedenken zur Rechenkapazität aufkommen, sollte ein Wechsel zu dieser Plattform diskutiert werden.

// TODO: ENTSCHEID NÖTIG – In MS2 stand hier zusätzlich «Für die weitere Konzeptentwicklung wird der
//       Raspberry Pi 5 mit 4 GB RAM bevorzugt». Lösungskonzept und Pinbelegung gehen vom Raspberry Pi 4
//       aus. Nach dem Teamentscheid hier und in @kap-basis-steuerung angleichen.

#pagebreak()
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
