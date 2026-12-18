// ─────────────────────────────────────────────────────────────
//  Verzeichnis: KI-Verzeichnis (Hilfsmittelverzeichnis)
//  Wird in «doc.typ» direkt beim Quellenverzeichnis per #include eingebunden.
// ─────────────────────────────────────────────────────────────

#heading(numbering: none)[KI-Verzeichnis] <kap-ki-verzeichnis>

// TODO: Im Team prüfen und bei Bedarf weitere eingesetzte KI-Werkzeuge, Modelle oder Kapitel ergänzen.

Im Rahmen der Dokumentation und der Softwareentwicklung wurden KI-gestützte Werkzeuge als Hilfsmittel eingesetzt. Sämtliche erzeugten Inhalte, Texte, Diagramme und Codeabschnitte wurden vom Projektteam fachlich geprüft, überarbeitet und verantwortet. @tab-ki-verzeichnis dokumentiert den Einsatz dieser Werkzeuge.

#figure(
  {
    set text(size: 8.5pt)
    set par(justify: false, leading: 0.5em)
    table(
      columns: (auto, auto, 1fr, auto),
      align: left + top,
      table.header([Werkzeug], [Anbieter], [Verwendungszweck], [Betroffene Bereiche]),
      [Claude / Claude Code], [Anthropic], [Unterstützung beim Strukturieren, sprachlichen Überarbeiten und Formatieren der Typst-Dokumentation, Erstellen von Diagrammen in Typst sowie Unterstützung bei Code und Simulator-Dokumentation], [Gesamter Bericht, Simulator, Software],
      [ChatGPT / GitHub Copilot], [OpenAI / GitHub], [Unterstützung bei Recherchen, Formulierungshilfen, Code-Vervollständigung und Fehlersuche], [Dokumentation, Softwareentwicklung],
    )
  },
  caption: [Übersicht der eingesetzten KI-Werkzeuge],
) <tab-ki-verzeichnis>
