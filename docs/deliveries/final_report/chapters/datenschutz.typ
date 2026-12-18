// ─────────────────────────────────────────────────────────────
//  Kapitel: Datenschutz, Datensicherheit und gesellschaftliche Aspekte
//  Wird in «doc.typ» per #include eingebunden.
//  (Aufgabenstellung Abschnitt 3.4)
// ─────────────────────────────────────────────────────────────

= Datenschutz und gesellschaftliche Aspekte <kap-datenschutz>

// ┌ Texte aus «Datenschutz.docx» (OneDrive Abgaben/Schlussdokumentation).
// └ Wortlaut übernommen, nur Rechtschreibung und Grammatik korrigiert.

== Datenschutz <kap-datenschutz-daten>

Kamera und Mikrofon können Bilder und Stimmen von Personen im Umfeld erfassen. Die Daten sollen lokal auf dem Raspberry Pi verarbeitet und im regulären Betrieb nicht dauerhaft gespeichert werden. Bei den Aufnahmen für das Fine-Tuning der Knochenerkennung sollen keine identifizierbaren Personen abgebildet werden, oder die abgebildeten Personen sind mit der Verwendung einverstanden.

== Datensicherheit <kap-datensicherheit>

Die Erkennung erfolgt ohne Übertragung von Bild- oder Audiodaten an externe Dienste. Der Zugriff auf den Raspberry Pi und die gespeicherten Trainingsdaten soll auf das Projektteam beschränkt werden.

== Gesellschaftliche und ethische Aspekte <kap-gesellschaft>

Als Lern- und Demonstrationsprojekt hat der Roboter nur geringe direkte gesellschaftliche Auswirkungen. Ethisch relevant ist vor allem der Umgang mit Kamera und Mikrofon: Anwesende sollen wissen, welche Daten verarbeitet werden, und ohne ihre Zustimmung nicht gezielt für Trainingsaufnahmen erfasst werden.

== Verantwortungsvoller Einsatz von KI <kap-ki>

Die KI-Modelle können Befehle falsch interpretieren oder Objekte verwechseln. Ihre Ergebnisse sollen deshalb nur innerhalb der vorgegebenen Steuerungslogik (@kap-ablaeufe) Aktionen auslösen. Tests unter den vorgesehenen Einsatzbedingungen sollen diese Grenzen aufzeigen, wobei die Verantwortung für einen zuverlässigen Betrieb beim Projektteam bleibt.
