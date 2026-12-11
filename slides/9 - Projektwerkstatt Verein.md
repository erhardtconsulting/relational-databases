---
theme: hftm
footer: 'Projektwerkstatt Verein'
style: |
  section.sql-demo pre code { font-size: 1.2em; }
---
<!-- _class: lead -->

<div class="header-box">
  <p class="fachbereich">Informatik</p>
  <h1>Projektwerkstatt Verein</h1>
  <p class="date-author">Dezember 2026 | Autor: Simon Erhardt</p>
</div>

---

# Wo fehlt noch jemand?
<!--
- Zeige die Liste und frage, ob das OK daraus alle offenen Schichten erkennt.
- Decke auf, dass der Abbau geplant ist, aber keine Zuteilung hat. Gib jetzt den Projektauftrag aus.
-->

## Einsatzliste für das Organisationskomitee (OK)

| Schicht | Person |
|:---|:---|
| Aufbau | P1 |
| Aufbau | P2 |
| Empfang | P1 |

**Diskussion:** Kann das OK erkennen, wo noch Hilfe fehlt?

---

# Inhaltsverzeichnis
<!--
- Zwei Einheiten mit je drei Lektionen à 45 Minuten: L1–L3 und L4–L6.
- Die sechs Punkte entsprechen Z1–Z6 im Projektauftrag. Erkläre das Ziel: Ein anderes Paar kann die Ergebnisse nachvollziehen.
-->

1. Anforderungen mit Beispielen prüfen
2. Beziehungen modellieren
3. Tabellen erstellen und Regeln testen
4. Einsatzliste und Schichtübersicht abfragen
5. View und Index einsetzen
6. Ergebnisse im Partnercheck prüfen

---

# Anforderungen prüfbar formulieren
<!--
- L1 (Z1): 10 Min Einstieg mit der Liste, 10 Min Fall und Beispiel, 20 Min Paararbeit, 5 Min Zwischencheck.
- Lass zwei Paare ein Positiv- und ein Negativbeispiel tauschen. Wenn nur Tabellenwünsche genannt werden, frag: Was sieht das OK, woran erkennst du einen Regelverstoss?
-->

## Übung: Regeln für die Schichtplanung

1. Nummeriere vier bis sechs Anforderungen aus dem Projektauftrag.
2. Formuliere je ein Beispiel: doppelte Zuteilung und unbesetzte Schicht.
3. Tauscht die Beispiele: Woran erkennt das andere Paar, ob die Regel eingehalten wird?

---

# Beziehungen und Kardinalitäten
<!--
- L2 (Z2): 8 Min Rückblick, 7 Min Impuls, 23 Min Entwurf, 7 Min Partnercheck.
- Das Beispiel zeigt nur die Leserichtung der Kardinalitäten. Bei einer obligatorisch modellierten Zuteilung lass das Paar eine leere Schicht durchspielen. Gib die Modellhilfe erst, wenn zwei konkrete Beispiele die Unsicherheit nicht klären.
-->

## Beispiel: Titel und Exemplare

![Ein Titel hat 0 bis viele Exemplare. Ein Exemplar gehört zu genau einem Titel.](img/9-title-copies.svg)

**Im Projekt:** Zeichne das ER-Modell und leite die Tabellen ab. Markiere die Schlüssel, löse n:m auf und begründe, warum du ein Attribut nur einmal speicherst.

---

# Tabellen erstellen und Testdaten laden
<!--
- Vor L3 pro Paar eine eigene Instanz aus dem fixierten Kursimage starten: ghcr.io/erhardtconsulting/relational-databases:vereindb-17.4@sha256:8931ec68a8f3534065493a6ab1d974ccf3a3a294db28acbdd25b08817e74cb18 (Werkstatt-Spezifikation Rev. 3, §5.2). Login als vereinuser, vier Referenz-IDs und Prüf-IDs vorab prüfen; dieselbe Instanz für L4–L6 behalten.
- L3 (Z3): 8 Min Einstieg und Verbindung, 22 Min Hauptlauf, 10 Min Fehlerproben, 5 Min Schlusskontrolle/Sicherung/Puffer.
- Checkpoint nach dem Hauptlauf: vier Schichten und vier Zuteilungen. Bei fehlender Tabelle zuerst Schema und DDL-Reihenfolge prüfen. Vor Unterrichtseinsatz L3 gemäss Spezifikation in 45 Min mit einem Paar erproben.
-->

## Hauptlauf

1. Verbinde dich mit der Kursinstanz deines Paars.
2. Erstelle das Projektschema und die Tabellen in Abhängigkeitsreihenfolge.
3. Lade die Fixture und sichere alle Kontrollzeilen.

**Soll:** vier Schichten und vier Zuteilungen.

---

# Constraints mit Fehlerproben prüfen
<!--
- L3, zweiter Teil: Lass jede der fünf Proben einzeln ausführen. Bei falschem Constraint nur den Zielwert variieren. Bei abgebrochener Transaktion ROLLBACK separat in derselben Sitzung ausführen lassen.
- Vergleiche die vollständigen Zeilen vor und nach den Proben. Danach Stand sichern und Rollen am Rechner wechseln.
-->

## Ablauf pro Fehlerprobe

1. Starte eine Transaktion (`BEGIN`).
2. Führe einen ungültigen Versuch aus und vergleiche Soll und Ist.
3. Rolle in derselben Sitzung zurück (`ROLLBACK`).

**Schlusskontrolle:** Sind alle gültigen Zeilen unverändert?

---

# Einsatzliste und Schichtübersicht
<!--
- Einstieg in Einheit 2 (L4–L6). Arbeite mit denselben Instanzen weiter. Es gab keine Hausaufgabe.
- Frage zuerst nach der Antwort für Abbau in beiden Auskünften. Lass die Lernenden erklären, warum «keine Zeile» und «eine Zeile mit 0» beide richtig sein können.
-->

| Auskunft | Frage des OK |
|:---|:---|
| Einsatzliste | Wer ist für diese Schicht eingeteilt? |
| Schichtübersicht | Welche Schichten hat dieser Anlass und wie viele Personen sind jeweils eingeteilt? |

**Diskussion:** Was soll jede Abfrage für den unbesetzten Abbau liefern?

---

# Treffer zählen mit LEFT JOIN
<!--
- L4 (Z4): 8 Min Wiedereinstieg/Puffer, 7 Min Vorhersage, 23 Min Abfragen, 7 Min Abgleich.
- Die Grafik nutzt Bibliotheksdaten. Verfolge E2: Der LEFT JOIN erhält das Exemplar, ergänzt NULL, und COUNT(AusleihID) zählt diesen Platzhalter nicht. COUNT(*) würde die Platzhalterzeile mitzählen (1 statt 0). Beim Projekt erst nach der Ergebnisvorhersage den Join-Hinweis geben. Fehlt Abbau, die erhaltende Seite und den Filter prüfen. Material aus B deckt einen fehlenden Anlassfilter auf.
-->

## Beispiel: Ausleihen pro Exemplar

![LEFT JOIN: E1 passt zu den Ausleihen 41 und 42; E2 bleibt mit NULL erhalten. COUNT(AusleihID) pro Exemplar ergibt E1: 2 und E2: 0.](img/9-left-join-count.svg)

**Im Projekt:** Zeichne zuerst die erwarteten Zeilen. Erkläre danach Join, Filter und gezählte Spalte.

---

# Abfragen als View wiederverwenden
<!--
- L5 (Z5): 8 Min Rückblick/Demo über beide Folien, 23 Min Umsetzung, 10 Min Resultat- und Indexcheck, 4 Min Puffer.
- Beide Syntaxbeispiele laufen in derselben Sitzung: zuerst diese temporäre View, dann die temporäre Tabelle der nächsten Folie. Bei unterschiedlichen Resultaten zuerst den Filter vergleichen. Ist nur A in der View, den Unterschied zwischen allgemeiner View und gefilterter Abfrage zeigen.
-->
<!-- _class: sql-demo -->

## Beispiel: Ausleihübersicht

```sql
CREATE TEMP VIEW DemoAusleihe AS
SELECT 'E1' AS Exemplar, 2 AS Anzahl;

SELECT Exemplar, Anzahl FROM DemoAusleihe;
```

Resultat: **E1 | 2**

**Im Projekt:** Speichere die Übersicht ohne Anlassfilter. Filtere beim Lesen und vergleiche die Ergebnisse.

---

# Index für einen Filter wählen
<!--
- Das Beispiel dient nur der Syntax; es weist keinen Geschwindigkeitsgewinn nach.
- Lass das Paar im Objektbrowser Tabelle und Spalte zeigen und erst bei einem redundanten Index auf die vorhandenen Schlüsselindizes hinweisen. Mögliche Nachteile: zusätzlicher Speicher sowie mehr Aufwand beim Schreiben.
-->
<!-- _class: sql-demo -->

## Beispiel: Exemplare nach Titel filtern

```sql
CREATE TEMP TABLE DemoExemplar (Exemplar TEXT, Titel TEXT);
CREATE INDEX DemoExemplarTitel ON DemoExemplar (Titel);

SELECT Exemplar FROM DemoExemplar WHERE Titel = 'Atlas';
```

Die Demotabelle ist leer: **0 Zeilen**.

**Im Projekt:** Zeige die indizierte Tabellenspalte und begründe den möglichen Nutzen und einen Nachteil.

---

# Projektübergabe im Partnercheck
<!--
- L6 (Z6): 5 Min Vorbereitung, 16 Min gegenseitiger Check, 10 Min Korrektur/Abgabe, 14 Min Rückblick/Feedback.
- Nutze den Feedbackbogen für Peer-Check und Stichprobe. Fehlt ein reproduzierbarer Nachweis, lass das Paar Ausgangszustand, Test und Sollwert präzisieren.
-->

1. Tauscht Modell, Skript und Soll/Ist-Nachweis mit einem anderen Paar.
2. Erklärt eine Regel vom Auftrag bis zum Test. Kann das andere Paar den Nachweis nachvollziehen?
3. Korrigiert oder dokumentiert einen Befund.

---

# Zusammenfassung
<!--
- Greife zum Abschluss die Einstiegsliste wieder auf: Was würdest du dem OK heute zusätzlich zeigen?
- Plane für die individuelle Schlussreflexion maximal zwei Minuten ein. Lass jede Person einen Stolperstein und einen nächsten Schritt notieren.
-->

- **Modellieren:** Leite Tabellen und Schlüssel aus den Regeln ab.
- **Testen:** Prüfe gültige Daten und gezielte Regelverstösse.
- **Abfragen:** Entscheide bewusst, ob Fälle ohne Treffer sichtbar sein sollen.
- **Übergeben:** Halte Skript und Soll/Ist so fest, dass andere sie prüfen können.

**Ausblick:** Welche Liste in deinem Alltag verschweigt Fälle mit null Treffern?
