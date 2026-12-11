Hallo zusammen – für die finale Bereinigung der MS3-Doku brauche ich kurz euren aktuellen Stand zu folgenden Punkten (Raspberry Pi 4 ist bereits fix eingetragen). Bitte einfach direkt antworten (1 Satz pro Punkt reicht):

| Bereich | Zuständig | Thema | Offene Frage / Widerspruch |
|---|---|---|---|
| **Elektronik** | Eric / Samuel | 7.2-V-Buck-Wandler (Servos) | Wie wird der Wandler definitiv ausgelegt? Aktuell stehen drei Varianten im Raum: **> 12 A**, **< 12 A / begrenzt auf 12 A** oder **zwei PCBs à 8 A**. |
| **Elektronik** | Eric / Samuel | Akkuüberwachung (INA228) | Wird der **Stromsensor INA228** definitiv verbaut oder machen wir nur eine **Spannungsmessung**? |
| **Elektronik** | Eric / Samuel | Hauptschalter-Erkennung | Erkennt der Pico den Hauptschalter über **ADC** oder über einen **Hilfskontakt (GPIO)**? |
| **Elektronik** | Eric / Samuel | Lautsprecher | Ist der Lautsprecher definitiv ein **USB-Lautsprecher am Raspberry Pi** oder ein **Lautsprecher mit eigenem Verstärker**? |
| **Elektronik** | Eric / Samuel | DC-Motor-Testaufbau (Pins) | In der Testskizze ist **GP16 doppelt beschriftet** (E1 und M1), im Text ist M1 an **GP17**. Welcher Pin stimmt für den Testaufbau – und ist der Testbericht inzwischen final? |
| **Elektronik + SW** | Eric / Samuel / Cédric | UART-Bandbreite | Das vorgeschlagene 50-Hz-JSON-Messpaket (~350 B = 17.5 kB/s) passt bei **115200 Baud** (max. 11.5 kB/s) nicht über die Leitung. Erhöhen wir die Baudrate, senken wir die Rate oder kürzen wir das Format? |
| **Mechanik + Elektronik** | Lee / Jan / Eric | Ultraschallsensor-Position | Wo sitzt der Ultraschallsensor definitiv – **am vorderen Ende in Bodennähe**, **an der Brust** oder **im Kopf**? (Hinweis aus Simulation: Auf Brusthöhe sieht er den Knochen nicht.) |
| **Mechanik** | Lee / Jan | Gesamtgewicht & Robotermodell | Stimmt die aktuelle Gewichtsabschätzung (**~1.5 kg Körper / ~2.4 kg gesamt**, Auslegung 3 kg) noch? Im Simulator sind aktuell noch **2.8 kg** angenommen. |
| **Mechanik** | Lee / Jan | Variante «Schnell» (Odometrie) | Variante «Schnell» hat DC-Motoren **ohne Encoder**, die gemeinsame Navigation setzt aber Rad-Encoder voraus – wie war die Wegmessung bei «Schnell» gedacht (oder ist das ein Fehler in der Variantenbeschreibung)? |
| **Software / Sim** | Cédric | Simulator-Tests | Sind **Gestenerkennung über Webcam** und ein **vollständiger Lauf** («Such» → Knochen finden → Fundsignal → Rückkehr) im Simulator schon getestet, sodass wir das Ergebnis eintragen können? |