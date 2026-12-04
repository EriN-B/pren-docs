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

// ┌ Text aus «Versuchsbericht_Beinpruefstand-1.docx» (OneDrive Abgaben/Schlussdokumentation),
// │ ersetzt die Fassung vom 26.11.2026. Kopfzeile Original: «PREN Team 03 · Jan Grisiger · 02.12.2026»
// │ Wortlaut übernommen, nur Rechtschreibung und Grammatik korrigiert. Technisch angepasst:
// │   – Abbildungs-/Tabellenverweise als Typst-Verweise (Nummern automatisch)
// │   – «Anhang A» (Anforderungsliste) → @kap-anforderungen, «Anhang B» (Risikoanalyse) → @tab-risikoanalyse
// │   – Quellenangabe «(HEBU-shop, o. J.)» im IEEE-Stil der Vorlage: @hebu-servo-946r
// └ Bild- und Tabellenunterschriften wie im Original.

=== Ziel <kap-test-bein-ziel>

Der Versuch prüft, ob ein Bein beim Aufstehen ein Viertel der Auslegungsmasse von 3 kg (7.4 N) heben kann, und vergleicht das Ergebnis mit der NX-Simulation.

=== Ausgangslage <kap-test-bein-ausgangslage>

Der Hunderoboter muss «Sitz» und «Platz» einnehmen und darf laut Anforderungsliste (@kap-anforderungen) höchstens 7 kg wiegen. Die Beine bewegen dafür Servos. In der Risikoanalyse (@tab-risikoanalyse) waren zwei Risiken zu diesem Antrieb hoch bewertet (@tab-bein-risiken).

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, 1fr, 1.3fr),
      align: left + top,
      table.header([Quelle], [Inhalt], [Folge für den Versuch]),
      [Anforderung 1.11 (M)], [«Sitz» und «Platz» einnehmen], [Das Bein muss den Rumpf aus der eingefahrenen Stellung anheben.],
      [Anforderung 1.02 (M)], [Gewicht höchstens 7 kg], [Obere Grenze der Last],
      [Risiko 23 (4 × 4 = 16)], [Beinmechanismus braucht zu viel Drehmoment], [Moment am Servo messen, nicht nur rechnen],
      [Risiko 24 (3 × 4 = 12)], [Gewicht über der Auslegungslast der Antriebe], [Last aus der Gewichtsabschätzung ableiten],
    )
  },
  caption: [Anforderungen und Risiken zum Beinantrieb (Auszug aus Anforderungsliste und Risikoanalyse)],
) <tab-bein-risiken>

Das Bein ist ein Viergelenk (@fig-bein-kinematik). Der Servo dreht den Oberschenkel um A, die Schwinge B–D führt den Unterschenkel, und das Rad sitzt in E. Zwischen der eingefahrenen Stellung und dem Stand hebt das Bein den Rumpf um 130 mm. Eine Handrechnung bei 0° (Oberschenkel waagrecht) ergab ein Moment von 3.17 Nm am Servo. Sie ging von der Maximalmasse von 7 kg aus, mit 60 % der Last auf den Hinterbeinen und einem Stossfaktor von 1.5, also 30.9 N pro Bein. Das war zu viel: Für dieses Moment waren kaum passende Servos zu finden; der gewählte Servo 946R hält zum Vergleich 1.52 Nm bei 7.2 V. Darum ist Risiko 23 hoch bewertet.

// TODO(grafik-stil): Kinematik-Skizze 1:1 übernommen. Am Ende im einheitlichen Stil prüfen.
#figure(
  image("../assets/beinpruefstand-kinematik.jpg", width: 55%),
  caption: [Kinematik des Beins (Prototyp «Hundebein»), eingefahren und im Stand],
) <fig-bein-kinematik>

Deshalb wurde das Gewicht abgeschätzt, um die tatsächliche Last zu kennen (@tab-gewicht).
// TODO: Vollständige Gewichtsabschätzung (im Versuchsbericht «Anhang C») in den Anhang aufnehmen.

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, 1fr, auto),
      align: (x, _) => if x == 2 { right + top } else { left + top },
      table.header([Baugruppe], [Inhalt], [Masse]),
      [Kopf], [Kamera, 2 LED-Matrizen, Ultraschallsensor, Mikrofon, Struktur 100 g], [172 g],
      [Torso], [Akku 630 g, 6 Servos 298 g, Raspberry Pi 4 64 g, übrige Elektronik 33 g, Struktur 300 g], [1325 g],
      [Körper (Torso + Kopf)], [Last, die die Beine heben], [1497 g],
      [Beine], [2 Fahrmotoren mit Encoder 720 g, Struktur 4 × 50 g], [920 g],
      [*Gesamt*], [], [*2417 g*],
    )
  },
  caption: [Gewichtsabschätzung (Auszug)],
) <tab-gewicht>

Für die Auslegung zählt der Körper aus Torso und Kopf mit rund 1.5 kg, den die Beine heben. Mit Sicherheitsfaktor 2 wurde der Antrieb auf 3 kg ausgelegt. Bei gleichmässiger Verteilung auf vier Beine und ohne Stossfaktor folgt daraus die Kraft, die ein Bein heben muss:

$ F_"Bein" = (m_"Ausl" dot g) / 4 = (3 "kg" dot 9.81 "m/s"^2) / 4 = 7.4 "N" $

Ob der gewählte Servo das schafft, soll dieser Versuch klären, bevor der ganze Roboter gebaut wird.

=== Versuchsaufbau <kap-test-bein-aufbau>

Ein Schlitten auf einer senkrechten Linearführung ersetzt den Rumpf und trägt Servo und Bein (@fig-beinpruefstand). Dreht der Servo, streckt sich das Bein und hebt den Schlitten an. Die Bauteile sind in @tab-beinpruefstand-bauteile aufgeführt.

// TODO(grafik-stil): Foto 1:1 übernommen. Am Ende einheitlich zuschneiden (gleiches
//   Seitenverhältnis/Breite wie andere Fotos), Beschriftungen im Diagramm-Stil (Inter, 8 pt).
#figure(
  image("../assets/beinpruefstand-aufbau.jpg", height: 9cm),
  caption: [Prüfstand],
) <fig-beinpruefstand>

#figure(
  {
    set par(justify: false)
    table(
      columns: (auto, 1fr),
      table.header([Bauteil], [Ausführung]),
      [Linearführung], [Profilschiene mit Laufwagen (Rexroth)],
      [Antrieb], [Digital Servo 946R MG, Metallgetriebe],
      [Bein], [Viergelenk, 3D-gedruckt, Gelenkachsen aus Aluminiumstab],
      [Rad], [3D-gedruckt, rollt auf der Grundplatte],
      [Messmittel], [Federwaage für die Last am Rad; Shunt 0.15 Ω in der Versorgung des Servos, Spannung mit Oszilloskop Tektronix 2 Series aufgezeichnet],
    )
  },
  caption: [Bauteile],
) <tab-beinpruefstand-bauteile>

=== Erwartung aus der NX-Simulation <kap-test-bein-erwartung>

NX liefert für 7.4 N pro Bein ein maximales Moment von rund 862 N·mm bei 90° Drehwinkel im NX-Modell (@fig-nx-moment). Das liegt unter dem Haltemoment des Servos von 1.52 Nm bei 7.2 V @hebu-servo-946r.

// TODO(grafik-stil): NX-Export 1:1 übernommen (Farbverlauf, NX-Schrift). Am Ende als eigener
//   Graph im einheitlichen Stil neu zeichnen (NX-Daten als CSV, Farbe stil.reihen.at(0)).
//   Hinweis: Text nennt «bei 90°», die x-Achse zeigt die Zeit (s).
#figure(
  image("../assets/beinpruefstand-nx-moment.jpg", width: 80%),
  caption: [Momentenverlauf am Servo beim Aufstehen (NX)],
) <fig-nx-moment>

=== Versuchsdurchführung <kap-test-bein-durchfuehrung>

Entscheidend ist die Last am Rad: die mit der Federwaage gemessene Last und das Zusatzgewicht.

$ F_"Rad" = F_S + m_Z dot g $

+ Last am Rad $F_S$ mit der Federwaage messen (Servo stromlos).
+ Bein ohne Zusatzgewicht aufstehen lassen, fünfmal hintereinander, und die Spannung am Shunt aufzeichnen.
+ Gewicht in 250-g-Schritten erhöhen, bis der Servo es nicht mehr schafft.

Der Strom folgt aus der Spannung am Shunt:

$ I = U_"Shunt" / R_"Shunt", quad R_"Shunt" = 0.15 Omega $

=== Ergebnisse <kap-test-bein-ergebnisse>

Die Federwaage am Schlitten zeigte beim Losbrechen 1000 bis 1400 g (@fig-bein-federwaage). Das ergibt die Last am Rad, also das Gewicht des Schlittens samt Servo und Bein plus die Reibung der Schiene:

$ F_S = m_"FW" dot g = 1.0 ... 1.4 "kg" dot 9.81 "m/s"^2 approx 9.8 ... 13.7 "N" $

#figure(
  image("../assets/beinpruefstand-federwaage.jpg", width: 50%),
  caption: [Federwaage am Schlitten (unten), Ablesung rund 1000 g (links) und 1400 g (rechts)],
) <fig-bein-federwaage>

@tab-beinpruefstand-ergebnisse stellt die Messung der Erwartung gegenüber.

#figure(
  table(
    columns: (1fr, auto, auto),
    table.header([Grösse], [Erwartung], [Messung]),
    [Last am Rad $F_S$ (Federwaage)], [10 N], [9.8 – 13.7 N],
    [Aufstehen ohne Zusatzgewicht], [ja], [ja, knapp],
    [Strom beim Aufstehen (Spitze)], [3 A], [≈ 2.6 A],
    [Strom nach ca. 100 ms (Halten)], [0.5 A], [≈ 0.25 A],
    [Zusatzgewicht möglich], [250 g], [nein],
    [Gehobene Last am Rad], [7.4 N], [9.8 – 13.7 N],
  ),
  caption: [Messung und Erwartung],
) <tab-beinpruefstand-ergebnisse>

Beim Einschalten springt die Spannung am Shunt auf rund 0.39 V und klingt in etwa 100 ms auf rund 0.04 V ab (@fig-bein-oszilloskop). Die Zacken im Abstand von etwa 1.7 ms stammen von der Pulsweitensteuerung im Servo.

$ I_max = (0.39 "V") / (0.15 Omega) approx 2.6 "A", quad I_"Halten" = (0.04 "V") / (0.15 Omega) approx 0.25 "A" $

// TODO(grafik-stil): Foto des Oszilloskops 1:1 übernommen. Am Ende Messdaten exportieren und als
//   Graph im einheitlichen Stil zeichnen oder Foto einheitlich zuschneiden.
#figure(
  image("../assets/beinpruefstand-oszilloskop.jpg", width: 80%),
  caption: [Spannung am Shunt beim Aufstehen (200 mV/div, 20 ms/div)],
) <fig-bein-oszilloskop>

=== Auswertung <kap-test-bein-auswertung>

Das Bein hob 9.8 bis 13.7 N am Rad, also mindestens 32 % mehr als die Auslegungslast von 7.4 N. Nimmt man das Moment als proportional zur Last an, braucht es nach NX dafür:

$ M_"Servo" = M_"NX" dot F_"Rad" / F_"Bein" = 862 "N·mm" dot (9.8 ... 13.7 "N") / (7.4 "N") approx 1.14 ... 1.60 "Nm" $

Das liegt im Bereich des Haltemoments des Servos (1.52 Nm bei 7.2 V). Dass er nur knapp aufstand, stimmt also mit der Simulation überein.

Zu den Unsicherheiten: Die Last am Rad streute zwischen 9.8 und 13.7 N, also um rund 40 %. Die tatsächliche Grenze des Beins bleibt deshalb offen. Die Ströme sind aus einem Foto des Oszilloskops abgelesen und auf etwa ±0.13 A genau.

=== Fazit und weiteres Vorgehen <kap-test-bein-fazit>

Das Bein hob mindestens 32 % mehr als die Auslegungslast, und das Ergebnis stimmt mit der NX-Simulation überein. Damit ist Risiko 23 für diese Last entschärft. Der Servo arbeitet aber nahe an seinem Haltemoment: Wird der Roboter schwerer als abgeschätzt (Risiko 24), wird es knapp. Für weitere Versuche sollte die Reibung der Schiene gesenkt werden.

Als Schadensbegrenzung für Risiko 23 sind in der Risikoanalyse kleinere Beine vorgesehen (@tab-risikoanalyse). Auf 70 % skaliert sinkt das nötige Moment um 30 %, bei der Auslegungslast von 7.4 N also von 0.86 auf 0.60 Nm. Weitere Möglichkeiten sind eine Untersetzung 1:2 oder eine Feder.

#pagebreak()
== Motorenansteuerung über Mikrocontroller <kap-test-motoren>

// ┌ Text aus «Testbericht – Motorenansteuerung über Mikrocontroller (WIP).docx»
// │ (OneDrive Abgaben/Schlussdokumentation). Das Dokument ist als «WIP» markiert.
// │ Wortlaut übernommen, nur Rechtschreibung und Grammatik korrigiert. Zwischentitel als
// └ Unterabschnitte, Bildunterschriften neu (im Original keine).
// TODO: Vor der Abgabe mit den Verfassenden prüfen, ob der Testbericht fertig ist (Stand WIP).

=== Einleitung und Zweck <kap-test-motoren-zweck>

Um mögliche Frustrationen und Verzögerungen im Modul PREN2 zu umgehen, haben wir uns dazu entschieden, bereits in PREN1 möglichst viele Hardwaretests unter Einbezug des Raspberry Pi Pico 2 durchzuführen. Dadurch haben wir zusätzlich zu den Motordaten bereits ein gutes Stück funktionierende Software für die finale Umsetzung bereit.

=== Ansteuerung Servomotor (Digital Servo 946R MG) <kap-test-servo>

Um die gewählten Servomotoren der Gelenke zu testen, wurde ein Programm geschrieben, das den Servo mit zwei Tastern in seine zwei Endpositionen fährt. Ansonsten verharrt der Servo im neutralen Punkt (@fig-testaufbau-servo). Die Servos benötigen 7.2 VDC für die (volle) Leistung und ein PWM-Signal von ca. 5 VDC mit einer Frequenz von 50 Hz und einer Pulslänge von 0.5–2.5 ms für die volle Auslenkung von ±90°. Die neutrale Position 0° + Offset wird dabei im Mittelpunkt bei 1.5 ms Pulslänge erreicht. Da der Pico 2 nur eine Spannung von 3.3 VDC ausgeben kann, musste das PWM-Signal noch über eine nichtinvertierende OPV-Verstärkerschaltung auf 5 V erhöht werden. Dazu wurde die Verstärkung auf > 2 ausgelegt, sodass das Signal auf die Versorgungsspannung des OPV (5 V) angehoben wird.

Im Betrieb kam es beim Servo zu einer Einschaltstromspitze, die mit dem Oszilloskop (Single-Trigger) über einen Shuntwiderstand von 0.150 Ω gemessen wurde. Während des Aufrichtens des Beines benötigte der Servo durchschnittlich 1.8 A, um die gewünschte Position einzunehmen, und maximal 2.5 A als Stromspitze.

// TODO(grafik-stil): Handskizze 1:1 übernommen. Am Ende als Schema im einheitlichen Stil neu zeichnen.
#figure(
  image("../assets/testaufbau-servo.png", width: 85%),
  caption: [Testaufbau Ansteuerung Servomotor mit Pico 2 und OPV-Verstärkerschaltung],
) <fig-testaufbau-servo>

=== Ansteuerung DC-Motor mit Quadraturencoder <kap-test-dc-motor>

Für den Radantrieb wurden L-förmige Getriebemotoren mit Quadraturencoder ausgewählt, die beide mit einer Dual-Channel-2-A-H-Brücke (DRI0002) betrieben werden (@fig-testaufbau-dc-motor). Diese kann direkt mit dem Logikpegel von 3.3 VDC des PWM-Signals angesteuert werden. Für den Testaufbau wurde ein PI-Regler auf dem Pico programmiert, der die Drehzahl konstant hält. Dabei wurde das System als stabil angenommen und auf eine Modellierung mit genauer Parametrierung verzichtet. Dies wird bei Bedarf nach dem Aufbau in PREN2 umgesetzt. Die H-Brücke benötigt ein PWM-Signal sowie ein High/Low-Signal für die Drehrichtung. Der Sollwert wird im Programm als vorzeichenbehafteter Float geschrieben. Als Anti-Windup des Integrators wurde ein einfaches Clamping benutzt.

Im Test reagierten der Motor und das Programm wie erwartet. Getestet wurde das System auf Führungs- und Störverhalten. Für das Führungsverhalten wurde im Programm der Sollwert inkrementell alle 5 s erhöht. Der neue Sollwert wurde dabei in zirka 0.3 s erreicht. Das Störverhalten wurde mit Sprüngen der Versorgungsspannung in Schritten von 1 V (6 V–12 V) getestet. Dabei erhöhte sich die Drehzahl wie erwartet sofort, bis der Regler eingriff und den Duty-Cycle anpasste. Der Sollwert wurde auch dabei in zirka 0.3 s wieder erreicht.

// TODO(grafik-stil): Handskizze 1:1 übernommen. Am Ende als Schema im einheitlichen Stil neu zeichnen.
//   Hinweis: In der Skizze ist GP16 doppelt beschriftet (E1 und M1); laut Anschluss ist M1 an GP17.
#figure(
  image("../assets/testaufbau-dc-motor.png", width: 85%),
  caption: [Testaufbau Ansteuerung DC-Motor mit Quadraturencoder über H-Brücke DRI0002],
) <fig-testaufbau-dc-motor>
