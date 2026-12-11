// ─────────────────────────────────────────────────────────────
//  Kapitel: KI-Verzeichnis (nach dem Quellenverzeichnis)
//  Wird in «doc.typ» per #include eingebunden.
//  Feedback MS3 (04.12.2026): zusätzliches KI-Verzeichnis beim Quellenverzeichnis.
// ─────────────────────────────────────────────────────────────

#heading(numbering: none)[KI-Verzeichnis] <kap-ki-verzeichnis>

// Erstfassung (Claude, 04.12.2026) aus den Herkunftskommentaren im Typst-Code («Neu (Claude …)», «Entwurf (Claude)»).
// TODO: Team ergänzt weitere eingesetzte KI-Werkzeuge (z. B. ChatGPT, GitHub Copilot, DeepL) mit Verwendungszweck
//       und bestätigt die Einträge. Kapitelnummern nach der Endfassung prüfen.

Bei der Erstellung dieses Berichts und der Software wurden KI-Werkzeuge eingesetzt. @tab-ki-verzeichnis zeigt, welche Werkzeuge wofür verwendet wurden. Alle KI-generierten Inhalte wurden vom Team geprüft und überarbeitet; die Verantwortung für den Inhalt liegt beim Team. Die KI-Modelle, die der Roboter selbst verwendet (z. B. YOLO26n, MediaPipe, Vosk), sind im Lösungskonzept beschrieben (@kap-basis-erkennung) und hier nicht aufgeführt.

#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, 1fr, auto),
      align: left + top,
      table.header([Werkzeug], [Verwendung], [Kapitel]),
      [Claude (Anthropic), Claude Code], [Entwürfe und Überarbeitung von Texten auf Grundlage der Unterlagen des Teams (u. a. Zusammenfassung, Einleitung, Projektmanagement, Teile des Lösungskonzepts und des Testnachweises), Übernahme und Korrektur der Teamtexte, Satz in Typst], [@kap-zusammenfassung bis @kap-testnachweis, Anhang],
      [Claude (Anthropic), Claude Code], [Diagramme im einheitlichen Stil (Kontext-, Ablauf-, System- und Softwarediagramm) nach Vorlagen des Teams], [@kap-loesungskonzept],
      [Claude (Anthropic), Claude Code], [Unterstützung bei der Programmierung des Simulators und der Auswertung der Knochenerkennung (Repository «pren-software»)], [@kap-simulator, @kap-test-knochenerkennung],
    )
  },
  caption: [Eingesetzte KI-Werkzeuge],
) <tab-ki-verzeichnis>
