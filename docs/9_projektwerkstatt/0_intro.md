# Projektwerkstatt Verein

Das Organisationskomitee eines Vereinsanlasses muss wissen, wer wann eingeteilt ist und wo noch niemand zugesagt hat. Eine Liste, die nur Zusagen enthält, beantwortet die zweite Frage nicht. In dieser Werkstatt erweiterst du die Verein-Datenbank so, dass die Auskunft auch bei noch offenen Schichten stimmt. Den vollständigen Fall und die Testdaten findest du im [Projektauftrag](https://relational-databases.erhardt.consulting/extras/#/exercises/9_projektwerkstatt).

```{mermaid}
flowchart LR
    A[Auftrag und Regeln] --> B[ER-Modell]
    B --> C[Relationales Modell]
    C --> D[SQL und Testdaten]
    D --> E[Auskunft und Übergabe]
    E -. Rückmeldung .-> A
```

:::{important} Lernziele
- **Z1:** Du formulierst vier bis sechs nummerierte Anforderungen, darunter eine Integritätsregel und eine Regel für leere Schichten, je mit einem prüfbaren Beispiel.
- **Z2:** Du zeichnest ein ER-Modell mit Schlüsseln und minimalen und maximalen Kardinalitäten und begründest für ein Attribut, warum du es nur einmal speicherst.
- **Z3:** Du führst die DDL im eigenen Projektschema aus, lädst gültige Daten und weist die gezielte Abweisung ungültiger Daten nach.
- **Z4:** Du lieferst eine gefilterte Einsatzliste und eine Schichtübersicht mit Nullzählung und erklärst Join, Filter und gezählte Spalte.
- **Z5:** Du vergleichst Übersicht und View und begründest einen einfachen Index für eine konkrete Abfrage.
- **Z6:** Du machst deinen Testnachweis für ein anderes Paar nachvollziehbar, erklärst eine Regel bis zum Test und nennst eine Verbesserung.
:::

## Zwei Einheiten à 135 Minuten

| Einheit | Lektion | Ergebnis nach 45 Minuten |
|---|---|---|
| 1 | L1 · Auftrag (Z1) | Regeln und Beispiele lassen sich prüfen. |
| 1 | L2 · Modell (Z2) | Die Skizze und das relationale Modell zeigen die Schlüssel und Kardinalitäten. |
| 1 | L3 · DDL und Testdaten (Z3) | Der Hauptlauf gelingt; fünf Fehlerproben und der gültige Stand sind dokumentiert. |
| 2 | L4 · Abfragen (Z4) | Einsatzliste und Übersicht erfüllen die Sollwerte. |
| 2 | L5 · View und Index (Z5) | Die View stimmt mit der Übersicht überein; der Index ist begründet. |
| 2 | L6 · Übergabe (Z6) | Ein anderes Paar hat den Stand nachvollzogen; du hast einen nächsten Schritt. |

Du arbeitest zu zweit. Nach L3 sicherst du den Stand und wechselst mit deinem Gegenüber die Rolle am Rechner. In L4 arbeitest du mit derselben Kursinstanz weiter. Es gibt keine Hausaufgabe.
