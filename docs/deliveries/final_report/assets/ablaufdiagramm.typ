// ─────────────────────────────────────────────────────────────
//  Ablaufdiagramm des Wettbewerbslaufs (Suchauftrag) im einheitlichen Diagramm-Stil
//  (Claude, 04.12.2026). Quelle: Aufgabenstellung, Abschnitt «Zustandsbasierter Ablauf»,
//  Zustände in dog-core (pren-software, Branch «develop»).
//  Wird in «chapters/loesungskonzept.typ» per #include eingebunden.
// ─────────────────────────────────────────────────────────────
#import "../../../library/diagramme.typ": *

#let bx = 4.0
#let bb = 6.0
#let bh = 0.95
#let dy = 1.3
#let y(i) = i * dy
#let schritt(i, titel, untertitel: none, art: "extern") = block-at(bx, y(i), bb, bh, art: art, titel, untertitel: untertitel)
#let weiter(i) = pfeil-v(bx + bb / 2, y(i) + bh, y(i + 1))

#box(width: 15.4cm, height: 12.5cm, {
  schritt(0, [Start: Roboter im Startfeld startklar], untertitel: [Bereitstellung max. 1 min], art: "rechner")
  weiter(0)
  schritt(1, [Warten auf Befehl], untertitel: [Sprache und Gesten parallel])
  weiter(1)
  schritt(2, [Befehl «Such» oder Taster], untertitel: [im Sitzen/Liegen zuerst aufstehen], art: "sensor")
  weiter(2)
  schritt(3, [Umdrehen zum Suchbereich], untertitel: [Drehung an Ort], art: "aktor")
  weiter(3)
  schritt(4, [Knochen suchen und anfahren], untertitel: [YOLO26n, Lenkkorrektur, Kopfneigung], art: "aktor")
  weiter(4)
  schritt(5, [Fund melden], untertitel: [Fundsignal (found)], art: "aktor")
  weiter(5)
  schritt(6, [Rückkehr ins Startfeld], untertitel: [Rad-Odometrie (returning)], art: "aktor")
  weiter(6)
  schritt(7, [Sitzen mit akustischem Signal], untertitel: [Anforderung 1.13], art: "aktor")
  weiter(7)
  schritt(8, [Ende: bereit für weitere Befehle], art: "rechner")

  // Nebenzweig: übrige Befehle
  block-at(10.6, y(1) - 0.15, 4.8, 1.3, art: "sensor", [Befehle «Sitz», «Platz», «Auf», «Brav», «Hier»],
    untertitel: [ausführen, quittieren, zurück in Bereitschaft])
  pfeil-h(bx + bb, 10.6, y(1) + 0.5, beide: true)

  // Abbruch
  block-at(0, y(4) - 0.15, 3.6, 1.3, art: "extern", gestrichelt: true, [Knochen kurz verloren], untertitel: [bis 6 Bilder überbrückt, Suche fortsetzen])
  pfeil-h(bx, 3.6, y(4) + 0.5, beide: true)
  block-at(0, y(6), 3.6, 1.0, art: "extern", gestrichelt: true, [Zeit > 2 min, Not-Aus], untertitel: [Lauf wird abgebrochen])

  place(dx: 0cm, dy: 12.0cm, legende(("rechner", "Start / Ende"), ("sensor", "Ereignis / Befehl"), ("aktor", "Aktion"), ("extern", "Zustand / Ausnahme")))
})
