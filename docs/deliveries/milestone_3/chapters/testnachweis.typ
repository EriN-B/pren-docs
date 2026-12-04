// ─────────────────────────────────────────────────────────────
//  Kapitel: Testnachweis der kritischen Funktionen
//  Wird in «doc.typ» per #include eingebunden.
//  (Input 10: ca. 10 Seiten, 15 %)
// ─────────────────────────────────────────────────────────────

= Testnachweis der kritischen Funktionen <kap-testnachweis>

// ── Hilfsfunktionen ──────────────────────────────────────────

// Platzhalter aus dem Originaltext (Wortlaut unverändert, nur rot hervorgehoben – vor der Abgabe klären!)
#let offen(body) = text(fill: rgb("#b91c1c"))[#body]

// Einleitung neu (Claude, 04.12.2026) aus Risikoanalyse und den Abschnitten dieses Kapitels.
// TODO: Weitere Teilfunktionsmuster ergänzen (Gestenerkennung auf dem Raspberry Pi,
//       Spracherkennung live über Mikrofon, UART-Kommunikation).

Als kritisch gelten Funktionen, bei denen ein Versagen den Wettbewerb gefährdet und die in der Risikoanalyse (@tab-risikoanalyse) hoch bewertet sind. @tab-kritische-funktionen zeigt, wie sie nachgewiesen wurden.

#figure(
  {
    set text(size: 8.5pt)
    set par(justify: false, leading: 0.5em)
    table(
      columns: (1fr, auto, 1.3fr, auto),
      align: left + top,
      table.header([Kritische Funktion], [Risiken], [Nachweis], [Abschnitt]),
      [Knochen erkennen], [R15, R17, R18], [Vergleich von Modellen auf Testbildern, Nachtraining, Prüfstand im Simulator, reale Bilder], [@kap-test-objekterkennung, @kap-test-knochenerkennung],
      [Sprachbefehle erkennen], [R04, R17], [Vergleich von Vosk, Whisper und Whistle auf Aufnahmen], [@kap-test-spracherkennung],
      [Rechenleistung Raspberry Pi 4], [R01, R19], [Messung der CPU-Auslastung bei gleichzeitigem Betrieb], [@kap-test-cpu],
      [Gesamtablauf der Software], [–], [Vollständiger Lauf im Simulator], [@kap-test-simulator],
      [Beine heben den Rumpf], [R13, R23, R24], [Teilfunktionsmuster Beinprüfstand, Vergleich mit NX], [@kap-test-beinpruefstand],
      [Ansteuerung von Servo und Radmotor], [–], [Teilfunktionsmuster mit Pico 2, Strommessung, Drehzahlregelung], [@kap-test-motoren],
      [Akkulaufzeit], [R09], [Berechnung], [@kap-ber-laufzeit],
    )
  },
  caption: [Kritische Funktionen und ihr Nachweis],
) <tab-kritische-funktionen>

Noch nicht nachgewiesen sind die Gestenerkennung und die Spracherkennung live auf dem Raspberry Pi sowie die UART-Kommunikation zwischen Raspberry Pi und Pico. Sie werden zu Beginn von PREN2 getestet.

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

Der Raspberry Pi 4 kann die bevorzugte Modellkombination somit grundsätzlich bewältigen und wird für das Gesamtkonzept verbindlich eingesetzt (@kap-basis-steuerung). Die obige Abschätzung basiert auf dem in Meilenstein 2 getesteten YOLOE-26n; für das im Lösungskonzept eingesetzte nachtrainierte YOLO26n (@kap-test-knochenerkennung) entfällt der Text-Encoder, sodass eine vergleichbare oder geringere Last zu erwarten ist (abschliessende Messung auf dem Raspberry Pi 4 folgt). Der Raspberry Pi 5 bleibt lediglich als Rückfalloption im Risikomanagement bestehen (@kap-risiken), falls im Gesamtsystem unter PREN2 unerwartete Leistungsengpässe auftreten.

#pagebreak()
== Lauffähigkeit des Simulators <kap-test-simulator>

// ┌ Entwurf (Claude, 04.12.2026). Quellen: pren-software PR #4 (Abschnitt «Checked»),
// └ docs/simulator/core-integration.md und devlog.md (Branch «develop»).

=== Ziel und Vorgehen

Meilenstein 3 verlangt einen lauffähigen Simulator, der die Befehlserkennung und die Knochensuche sichtbar macht (@kap-simulator). Geprüft wird, ob dog-core im Simulator unverändert startet, Befehle annimmt und die Suche ausführt. Dazu dienen automatische Tests des Sim-Hosts und Durchläufe mit dem echten dog-core (Start mit der Option `--core`).

=== Ergebnisse

@tab-test-simulator fasst die Prüfungen zusammen.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (1.2fr, 1.6fr, auto),
      align: (left, left, center),
      table.header([Prüfung], [Vorgehen], [Ergebnis]),
      [Automatische Tests Sim-Host], [Physik, Pico-Emulator, serielle Verbindung, Kameraprojektion (pytest)], [29 von 29 bestanden],
      [UART-Code von dog-core], [Echter UART- und Odometrie-Code gegen den Pico-Emulator], [läuft unverändert],
      [Start von dog-core], [Sim-Host mit `--core`, Modelle von dog-core geladen], [startet, Zustand «standing_idle»],
      [Sprachbefehl], [Befehl «Such» über das Laptop-Mikrofon bzw. den Sprach-Button, Knochen zufällig platziert], [Wechsel nach «searching»],
      [Gestenerkennung], [Gesten vor der Laptop-Webcam], [bestanden (Befehle erkannt)],
      [Vollständiger Lauf], [«Such» → Knochen gefunden → Fundsignal → Rückkehr ins Startfeld], [bestanden (vollständig durchlaufen)],
    )
  },
  caption: [Prüfungen zur Lauffähigkeit des Simulators],
) <tab-test-simulator>

=== Auswertung

Der Simulator ist lauffähig, und dog-core läuft darin ohne Änderung, inklusive Objekt-, Gesten- und Spracherkennung. Die Durchläufe haben zwei Schwächen von dog-core aufgedeckt, die daraufhin behoben werden konnten: Der Zustand «searching» brach ursprünglich ab, wenn der Knochen nach dem ersten Sehen in einzelnen Bildern fehlte (behoben durch Aussetzer-Überbrückung, aktive Kopfneigung und Wiederaufnahmesequenz, @kap-simulator-nutzen), und das vorgesehene Erkennungsmodell fand den Knochen auf dem Spielfeld kaum (behoben mit einem nachtrainierten Modell, @kap-test-knochenerkennung).

Zwei Schwächen sind noch offen: Die Fundgeste entspricht noch nicht dem vorgesehenen Ablauf, und beim Zurückgehen prallt der Roboter auf den Knochen, weil er nicht zuerst rückwärts fährt. Der Befehl «Hier» wurde nicht geprüft, da er im aktuellen Stand noch nicht funktioniert; der Fokus lag bewusst auf «Such».

#pagebreak()
== Knochenerkennung mit nachtrainiertem Modell <kap-test-knochenerkennung>

// ┌ Entwurf (Claude) zum Prüfen und Umschreiben. Quellen:
// │   – Simulator-Prüfstand (pren-software, docs/simulator/bench.md), Lauf 1 und Lauf 4
// │   – Trainingsdaten und Test auf realen Bildern: pren-software, docs/simulator/training-data.md
// └ Rohdaten (Trainingsordner, Prüfstand-Export) gehören ins elektronische ZIP (@kap-anhang).

// Hilfsfunktion: Trefferquote nach Distanz und Winkel als Farbfeld.
// Zeilen: Distanz, Spalten: Winkel; `none` = keine Bilder in diesem Feld.
#let farbfeld(werte) = {
  let skala = gradient.linear(rgb("#e5484d"), rgb("#e9c46a"), rgb("#46a758"))
  let winkel = ("−40…−30°", "−30…−20°", "−20…−10°", "−10…0°", "0…10°", "10…20°", "20…30°", "30…40°")
  let distanz = ("0–0.5 m", "0.5–1 m", "1–1.5 m", "1.5–2 m", "2–2.5 m", "2.5–3 m", "3–3.5 m", "3.5–4 m", "4–4.5 m", "4.5–5 m")
  set text(size: 7pt)
  grid(
    columns: (auto,) + (1fr,) * 8,
    gutter: 1.5pt,
    [], ..winkel.map(w => align(center, w)),
    ..range(distanz.len()).map(i => (
      align(right + horizon, distanz.at(i) + h(2pt)),
      ..werte.at(i).map(v => if v == none {
        box(width: 100%, height: 1.4em, fill: luma(240))
      } else {
        box(width: 100%, height: 1.4em, fill: skala.sample(v * 1%), align(center + horizon, [#v %]))
      }),
    )).flatten(),
  )
}



=== Ausgangslage <kap-test-knochen-ausgangslage>

Für die Knochenerkennung war bisher das vortrainierte Modell YOLOE-26n mit Textbeschreibungen vorgesehen (@kap-test-objekterkennung). Der Test mit fünf Einzelbildern sagte jedoch wenig darüber aus, wie zuverlässig das Modell den Knochen auf dem Spielfeld aus unterschiedlichen Distanzen und Blickwinkeln erkennt. Im Simulator (@kap-simulator) wird das Bild der Roboterkamera gerendert und demselben Erkennungscode übergeben, der auch auf dem Raspberry Pi läuft. Dabei zeigte sich, dass YOLOE-26n den Knochen auf dem gerenderten Spielfeld fast nie fand. Ein Test mit realen Aufnahmen des Spielfelds bestätigte die Schwäche: Das Modell erkannte den Knochen nur in 29 von 73 Bildern (@tab-knochen-real).

=== Massnahme: Nachtraining <kap-test-knochen-training>

Als Ersatz wurde das Modell YOLO26n @ultralytics-yolo26 auf einem eigenen Datensatz mit 315 realen und 909 gerenderten Bildern trainiert. Der Datensatz enthält die Klassen «Knochen», «Person» und «Schuh», damit das Modell Personen und Schuhe weiterhin erkennt.

- *Gerenderte Bilder:* Der Simulator erzeugt die Bilder samt Beschriftung automatisch. Die Bounding Box stammt aus dem Segmentierungsbild von MuJoCo und umfasst genau die sichtbaren Pixel des Knochens. Boden, Licht, Lage des Knochens, Kameraposition und Bildfehler (Unschärfe, Rauschen, JPEG-Kompression) werden zufällig gewählt. 15 % der Bilder enthalten keinen Knochen, damit das Modell Klebeband und Pylonen nicht als Knochen erkennt.
- *Reale Bilder:* Einzelbilder aus Videos des Spielfelds wurden mit dem grossen Modell YOLOE-26L vorbeschriftet und anschliessend in Label Studio von Hand geprüft. Von den 921 Bounding Boxes wurden 817 unverändert übernommen, 12 verschoben und 92 von Hand ergänzt. Die Bilder wurden blockweise in Trainings- und Validierungsdaten aufgeteilt, da benachbarte Videobilder fast identisch sind.

@fig-trainingsbilder-sim zeigt Beispiele aus den gerenderten Trainingsbildern mit der automatisch erzeugten Bounding Box. Gut sichtbar ist die Variation von Boden, Licht, Distanz und Lage des Knochens. Teilweise ist der Knochen am Bildrand abgeschnitten oder nur wenige Pixel gross.

#figure(
  image("../assets/trainingsbilder-simulator.jpg", width: 100%),
  caption: [Gerenderte Trainingsbilder aus dem Simulator mit automatisch erzeugter Bounding Box (grün)],
) <fig-trainingsbilder-sim>

Trainiert wurde ausgehend von den vortrainierten Gewichten von YOLO26n über 100 Epochen mit einer Bildgrösse von 512 Pixeln und einer Batchgrösse von 16. Das Training dauerte auf einem Laptop (Apple M3 Pro) rund 1.1 Stunden. Das resultierende Modell hat 2.4 Mio. Parameter. Nach jeder Epoche wurde das Modell auf 76 realen Bildern geprüft, die nicht im Training verwendet wurden (Validierung). Übernommen wurde der beste Zwischenstand aus Epoche 81. Der Trainingsverlauf und weitere Auswertungen stehen im Anhang (@kap-anhang-training).

@tab-knochen-training zeigt die Kennzahlen des übernommenen Modells auf den Validierungsbildern. Die *Precision* gibt an, welcher Anteil der gefundenen Boxen tatsächlich ein Objekt der richtigen Klasse enthält. Der *Recall* gibt an, welcher Anteil der vorhandenen Objekte gefunden wird. Der *mAP50* fasst beide über alle Konfidenzschwellwerte zusammen, wobei eine Box als richtig gilt, wenn sie die tatsächliche Box zu mindestens 50 % überlappt. Der *mAP50-95* ist strenger und verlangt zusätzlich eine genaue Lage der Box (Überlappung 50 bis 95 %).

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (1fr, auto, auto, auto, auto, auto),
      align: (x, _) => if x == 0 { left } else { center },
      table.header([Klasse], [Objekte], [Precision], [Recall], [mAP50], [mAP50-95]),
      [Knochen], [74], [0.983], [0.986], [0.985], [0.820],
      [Person], [52], [0.687], [0.677], [0.686], [0.538],
      [Schuh], [36], [0.840], [0.778], [0.849], [0.553],
    )
  },
  caption: [Kennzahlen des nachtrainierten Modells auf den 76 realen Validierungsbildern],
) <tab-knochen-training>

Für den Knochen erreicht das Modell eine Precision und einen Recall von je rund 98 %: Fast jeder Knochen wird gefunden, und fast jede gefundene Box ist tatsächlich ein Knochen. Personen und Schuhe werden weniger zuverlässig erkannt. Für die Suche ist der Knochen massgebend.

Auf dem Roboter wird eine Box nur übernommen, wenn das Modell sich ausreichend sicher ist, also ihre Konfidenz mindestens 0.30 beträgt (@kap-test-objekterkennung). Ob dieser Schwellwert sinnvoll ist, zeigt die F1-Kurve in @fig-training-f1. Der F1-Wert ist das harmonische Mittel aus Precision und Recall und wird nur dann hoch, wenn beide hoch sind.

// TODO(grafik-stil): Ultralytics-Ausgabe «BoxF1_curve.png» (sim-real-2) 1:1 übernommen, Achsen englisch.
#figure(
  image("../assets/training-f1-kurve.png", width: 80%),
  caption: [F1-Wert in Abhängigkeit vom Konfidenzschwellwert auf den Validierungsbildern (bone = Knochen, person = Person, shoe = Schuh, all classes = Mittel über alle Klassen)],
) <fig-training-f1>

So ist die Grafik zu lesen: Auf der x-Achse steht der Konfidenzschwellwert, ab dem eine Box akzeptiert wird, auf der y-Achse der F1-Wert, der sich damit ergibt. Ein tiefer Schwellwert (links) akzeptiert viele unsichere Boxen. Es werden zwar fast alle Objekte gefunden, aber auch viele falsche Boxen geliefert. Ein hoher Schwellwert (rechts) verwirft auch richtige Boxen, sodass Objekte übersehen werden. In beiden Fällen sinkt der F1-Wert. Gesucht ist der Schwellwert, bei dem die Kurve am höchsten ist.

Über alle Klassen (dicke blaue Linie) liegt das Maximum mit F1 = 0.83 bei einer Konfidenz von 0.301. Das entspricht dem Schwellwert von 0.30, den der Erkennungscode auf dem Roboter verwendet. Die Kurve des Knochens (dünne blaue Linie) bleibt zwischen einer Konfidenz von etwa 0.05 und 0.75 über 0.95 und fällt erst danach ab. Der Knochen wird also mit hoher Sicherheit erkannt, und die genaue Wahl des Schwellwerts ist für ihn unkritisch.

Das Modell wird wie bisher im NCNN-Format mit einer Eingabeauflösung von 384 × 512 Pixeln exportiert und mit unveränderten Schwellwerten im Erkennungscode des Roboters ausgeführt.
// TODO: Kennzahlen und Verlauf stammen aus dem Trainingslauf «sim-real-2» (args.yaml: yolo26n.pt,
//       imgsz 512, batch 16, epochs 100, patience 20). Im Prüfstand lief «sim-real-final».
//       Bestätigen, dass das der exportierte best.pt von sim-real-2 ist. 909 gerenderte Bilder =
//       datasets/sim-1000 (Train-Split), bestätigt.

=== Prüfung auf realen Bildern <kap-test-knochen-real>

Beide Modelle wurden auf 76 realen Bildern geprüft, die nicht im Training verwendet wurden. Dabei kam derselbe Erkennungscode mit denselben Schwellwerten wie auf dem Roboter zum Einsatz. Ein Objekt gilt als erkannt, wenn eine Bounding Box die tatsächliche Box zu mindestens 50 % überlappt (IoU ≥ 0.5).

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (1fr, auto, auto),
      align: (x, _) => if x == 0 { left } else { center },
      table.header([Klasse], [YOLOE-26n (bisher)], [YOLO26n nachtrainiert]),
      [Knochen], [29 von 73], [73 von 73],
      [Schuh], [0 %], [78 %],
      [Person], [56 %], [65 %],
    )
  },
  caption: [Erkennungsrate auf 76 realen Bildern des Spielfelds],
) <tab-knochen-real>

@fig-val-real zeigt Erkennungen des nachtrainierten Modells auf 16 der realen Validierungsbilder. Jede Box ist ein vom Modell gefundenes Objekt: dunkelblau ein Knochen («bone»), hellblau eine Person («person») und weiss ein Schuh («shoe»). Die Zahl neben der Klasse ist die Konfidenz des Modells zwischen 0 und 1. Der Knochen wird sowohl aus der Nähe als auch in mehreren Metern Distanz erkannt, wo er nur wenige Pixel gross ist, und wird nicht mit den Pylonen oder den Schuhen verwechselt. Alle Knochen in diesen Bildern wurden mit einer Konfidenz von 0.7 bis 1.0 erkannt, also deutlich über dem Schwellwert von 0.30.

// TODO(grafik-stil): Ultralytics-Ausgabe «val_batch0_pred.jpg» 1:1 übernommen (Beschriftungen englisch,
//   Zahl = Konfidenz). Bei Bedarf auf 4–6 Bilder zuschneiden.
#figure(
  image("../assets/val-real-vorhersage.jpg", width: 100%),
  caption: [Erkennungen des nachtrainierten Modells auf realen Validierungsbildern (bone = Knochen, shoe = Schuh, Zahl = Konfidenz)],
) <fig-val-real>
// TODO: Werte stammen vom ersten nachtrainierten Modell (28.11.2026). Mit «sim-real-final»
//       nochmals messen: evaluate_detector.py datasets/real/images/val --model <sim-real-final>

=== Prüfung im Simulator-Prüfstand <kap-test-knochen-pruefstand>

Um die Erkennung systematisch über Distanz, Winkel und Umgebung zu prüfen, wurde ein Prüfstand für den Simulator entwickelt. Er rendert 1000 Einzelbilder aus Sicht der Roboterkamera (40 cm hoch, 20° nach unten geneigt, 640 × 480 Pixel) und übergibt sie dem Erkennungscode des Roboters. Jedes Bild wird aus einem festen Startwert erzeugt. Dadurch sehen beide Modelle genau dieselben Bilder. Variiert werden:

- Distanz zwischen Kamera und Knochen von 0.3 bis 5 m,
- Winkel, unter dem der Knochen gesehen wird, bis ±40° (das Bild ist ±31° breit, der Knochen kann also teilweise abgeschnitten sein),
- Drehung des Knochens, Boden (in der Hälfte der Bilder das Linoleum des Spielfelds) und Licht,
- eine Person mit Schuhen in Blickrichtung (30 % der Bilder) und Bildfehler (50 % der Bilder).

903 Bilder enthalten den Knochen, 97 Bilder nicht. Als Treffer zählt wie oben eine Überlappung von mindestens 0.5 (IoU), als Fehlalarm jede Bounding Box in einem Bild ohne Knochen. Der Erkennungscode war in beiden Läufen derselbe, nur das Modell wurde getauscht. @tab-knochen-pruefstand zeigt das Gesamtergebnis.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (1fr, auto, auto),
      align: (x, _) => if x == 0 { left } else { center },
      table.header([Kriterium], [YOLOE-26n (bisher)], [YOLO26n nachtrainiert]),
      [Knochen gefunden (903 Bilder)], [2 %], [97 %],
      [Fehlalarme (97 Bilder ohne Knochen)], [0 %], [0 %],
      [Zusätzliche Boxen neben gefundenem Knochen], [12], [14],
    )
  },
  caption: [Ergebnis des Simulator-Prüfstands mit 1000 Bildern],
) <tab-knochen-pruefstand>

@fig-knochen-feld-alt und @fig-knochen-feld-neu zeigen die Trefferquote aufgeschlüsselt nach Lage des Knochens. Jede Zeile steht für einen Distanzbereich zwischen Kamera und Knochen (oben nah, unten weit), jede Spalte für den Winkel, unter dem der Knochen im Bild erscheint (negativ = links, positiv = rechts der Bildmitte). Die Zahl in einem Feld gibt an, in wie viel Prozent der Bilder mit dieser Lage der Knochen gefunden wurde. Die Farbe verläuft von rot (0 %) über gelb bis grün (100 %). Graue Felder enthalten keine Bilder. In den äussersten Spalten (über ±31°) liegt der Knochen teilweise ausserhalb des Bildes.

Das bisherige Modell fand den Knochen nur bis 2.5 m und auch dort höchstens in jedem vierten Bild. Das nachtrainierte Modell erkennt den Knochen fast überall zuverlässig, Lücken gibt es nur ganz nah am Bildrand und in der grössten Distanz.

#figure(
  farbfeld((
    (0, 0, 0, 0, 0, 25, 0, 0),
    (7, 8, 0, 0, 0, 21, 0, 0),
    (0, 15, 11, 0, 8, 11, 6, 0),
    (0, 0, 9, 0, 0, 22, 0, 0),
    (0, 0, 0, 0, 0, 0, 12, 0),
    (0, 0, 0, 0, 0, 0, 0, 0),
    (0, 0, 0, 0, 0, 0, 0, 0),
    (0, 0, 0, 0, 0, 0, 0, 0),
    (0, 0, 0, 0, 0, 0, 0, 0),
    (none, 0, 0, 0, 0, 0, 0, none),
  )),
  caption: [Trefferquote von YOLOE-26n nach Distanz und Winkel (negativ = links)],
) <fig-knochen-feld-alt>

#figure(
  farbfeld((
    (67, 100, 100, 100, 83, 75, 100, 0),
    (93, 100, 100, 100, 100, 100, 100, 90),
    (78, 100, 100, 100, 100, 100, 100, 100),
    (100, 100, 100, 100, 100, 100, 100, 100),
    (100, 93, 100, 100, 100, 100, 100, 100),
    (100, 100, 100, 100, 91, 94, 100, 100),
    (100, 100, 100, 100, 100, 100, 100, 100),
    (100, 100, 100, 100, 95, 94, 100, 100),
    (100, 100, 100, 92, 75, 90, 91, 100),
    (none, 93, 93, 85, 80, 50, 93, none),
  )),
  caption: [Trefferquote des nachtrainierten Modells nach Distanz und Winkel (negativ = links)],
) <fig-knochen-feld-neu>

@tab-knochen-bedingungen schlüsselt die Trefferquote nach den einzelnen Bedingungen auf.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr, auto, auto, auto),
      align: (x, _) => if x < 2 { left } else { center },
      table.header([Merkmal], [Ausprägung], [Bilder], [YOLOE-26n], [nachtrainiert]),
      table.cell(rowspan: 4)[Grösse im Bild], [sehr klein (< 150 px)], [264], [0 %], [93 %],
      [klein], [291], [1 %], [98 %],
      [mittel], [226], [5 %], [99 %],
      [gross], [122], [5 %], [98 %],
      table.cell(rowspan: 3)[Drehung], [zur Kamera zeigend], [309], [2 %], [96 %],
      [schräg], [282], [2 %], [97 %],
      [quer], [312], [3 %], [98 %],
      table.cell(rowspan: 3)[Boden], [Linoleum Spielfeld], [434], [2 %], [97 %],
      [anderes Linoleum], [230], [3 %], [98 %],
      [Fliesen], [239], [2 %], [96 %],
      table.cell(rowspan: 3)[Licht], [schwach], [295], [4 %], [97 %],
      [mittel], [288], [1 %], [97 %],
      [hell], [320], [2 %], [97 %],
      table.cell(rowspan: 2)[Person im Bild], [nein], [649], [2 %], [98 %],
      [ja], [254], [4 %], [94 %],
      table.cell(rowspan: 2)[Bildfehler], [nein], [444], [1 %], [98 %],
      [ja], [459], [3 %], [95 %],
    )
  },
  caption: [Trefferquote im Simulator-Prüfstand nach Bedingung],
) <tab-knochen-bedingungen>

=== Auswertung <kap-test-knochen-auswertung>

Das nachtrainierte Modell findet den Knochen im Prüfstand in 97 % der Bilder statt in 2 %, ohne dass Fehlalarme dazukommen. Auf realen Bildern erkennt es den Knochen in allen 73 Bildern statt in 29. Die Verbesserung zeigt sich damit sowohl im Simulator als auch auf echten Aufnahmen.

Die verbleibenden Fehler liegen an zwei Stellen. Sehr nahe am Roboter (unter 0.5 m) und am Bildrand ist der Knochen teilweise abgeschnitten, ganz rechts wurde er dort in keinem Bild gefunden. Bei 4.5 bis 5 m, wo der Knochen nur noch wenige Pixel gross ist, sinkt die Trefferquote auf 50 bis 93 %. Eine Person im Bild und Bildfehler senken die Trefferquote leicht, auf 94 % bzw. 95 %. Für die Suche ist das unkritisch, da der Roboter sich dem Knochen nähert und ihn dabei in mehreren Bildern sieht.
// TODO: Anzahl Bilder pro Feld prüfen: einzelne Felder (z. B. 0–0.5 m, 30…40°) enthalten evtl. nur
//       wenige Bilder, dann ist die Prozentzahl wenig aussagekräftig.

Die Ergebnisse haben Grenzen:

- Der Prüfstand verwendet gerenderte Bilder aus demselben Simulator, mit dem auch ein Teil der Trainingsdaten erzeugt wurde. Das Ergebnis im Prüfstand ist deshalb eher zu optimistisch. Massgebend ist der Test auf realen Bildern.
- Die realen Testbilder stammen aus demselben Raum wie die realen Trainingsbilder. In einer anderen Umgebung ist eine tiefere Erkennungsrate zu erwarten.
- Der Knochen liegt immer flach, und der Roboter steht still. Bewegungsunschärfe beim Fahren ist nicht geprüft.
- Die Tests wurden noch nicht mit der endgültigen Kamera durchgeführt.
// TODO: Inferenzzeit und CPU-Auslastung des nachtrainierten Modells auf dem Raspberry Pi 4 messen
//       und mit @tab-test-objekterkennung vergleichen (Auswirkung auf @kap-test-cpu).

=== Fazit <kap-test-knochen-fazit>

Das nachtrainierte Modell ersetzt YOLOE-26n für die Knochenerkennung. Der Simulator hat damit eine entscheidende Schwäche aufgedeckt, bevor die Hardware des Roboters zur Verfügung steht, und das verbesserte Modell konnte im Simulator und auf realen Bildern nachgewiesen werden. Offen sind ein Test mit der endgültigen Kamera, in einer anderen Umgebung und während der Fahrt.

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
      [Anforderung 1.09 (M)], [«Sitz» und «Platz» einnehmen], [Das Bein muss den Rumpf aus der eingefahrenen Stellung anheben.],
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

Deshalb wurde das Gewicht mit der Gewichtsabschätzung des Teams abgeschätzt, um die tatsächliche Last zu kennen. @tab-gewicht zeigt den Stand, mit dem der Versuch ausgelegt wurde. Die vollständige, nachgeführte Gewichtsabschätzung steht im Anhang (@tab-gewicht-anhang).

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
  caption: [Gewichtsabschätzung zum Zeitpunkt der Versuchsauslegung (Auszug)],
) <tab-gewicht>
// TODO: Fahrmotoren 720 g = 2 × NFP-GW4058 (Schneckengetriebe); gewählt ist der DCGM-3865 (ca. 177 g/Stk.). Mit Jan klären.

Für die Auslegung zählt der Körper aus Torso und Kopf mit rund 1.5 kg, den die Beine heben. In der nachgeführten Abschätzung ist der Akku mit 400 g statt 630 g eingesetzt, der Körper wiegt damit rund 1.3 kg (@tab-gewicht-anhang). Die folgende Auslegung liegt damit auf der sicheren Seite. Mit Sicherheitsfaktor 2 wurde der Antrieb auf 3 kg ausgelegt. Bei gleichmässiger Verteilung auf vier Beine und ohne Stossfaktor folgt daraus die Kraft, die ein Bein heben muss:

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

NX liefert für 7.4 N pro Bein ein maximales Moment von rund 862 N·mm bei 90° Drehwinkel im NX-Modell (@fig-nx-moment). Das liegt unter dem Haltemoment des Servos von 1.52 Nm bei 7.2 V @towerpro-mg946r.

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
// Abgeglichen mit der aktuellen Fassung im Abgabeordner (Stand 04.12.2026, 10:48): Wortlaut unverändert.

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
