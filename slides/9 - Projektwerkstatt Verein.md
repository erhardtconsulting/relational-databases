---
theme: hftm
footer: 'Projektwerkstatt Verein'
---
<!-- _class: lead -->

<div class="header-box">
  <p class="fachbereich">Informatik</p>
  <h1>Projektwerkstatt Verein</h1>
  <p class="date-author">Dezember 2026 | Autor: Simon Erhardt</p>
</div>

---

# Einheit 1 · Wo fehlt noch jemand?
<!-- Zeige die Liste und frage, ob das OK daraus alle offenen Schichten erkennt. Decke auf, dass der Abbau geplant ist, aber keine Zuteilung hat. Gib jetzt den Projektauftrag aus. -->

| Schicht | Person |
|:---|:---|
| Aufbau | P1 |
| Aufbau | P2 |
| Empfang | P1 |

**Was kann das OK aus dieser Liste nicht erkennen?**

L1 Auftrag → L2 Modell → L3 DDL und Testdaten · je 45 min

---

# L1 · Mach die Regeln prüfbar (Z1)
<!-- 10 Min Einstieg mit der Liste, 10 Min Fall und Beispiel, 20 Min Paararbeit, 5 Min Zwischencheck. Lass zwei Paare ein Positiv- und ein Negativbeispiel tauschen. Wenn nur Tabellenwünsche genannt werden, frag: Was sieht das OK, woran erkennst du einen Regelverstoss? -->

- Lies den Fall: Was ist erlaubt, was nicht?
- Nummeriere vier bis sechs Anforderungen.
- Gib für Duplikat und leere Schicht je ein prüfbares Beispiel.
- Tausche Beispiele mit einem anderen Paar.

---

# L2 · Prüfe beide Richtungen (Z2)
<!-- 8 Min Rückblick, 7 Min Impuls, 23 Min Entwurf, 7 Min Partnercheck. Das Beispiel zeigt nur die Leserichtung der Kardinalitäten. Bei einer obligatorisch modellierten Zuteilung lass das Paar eine leere Schicht durchspielen. Gib die Modellhilfe erst, wenn zwei konkrete Beispiele die Unsicherheit nicht klären. -->

| Beispiel Bibliothek | Minimum | Maximum |
|:---|:---:|:---:|
| Exemplare pro Titel | 0 | viele |
| Titel pro Exemplar | 1 | 1 |

**Bei dir:** ER-Skizze → relationales Modell

Schlüssel markieren · n:m auflösen · einmalige Speicherung begründen

---

# L3 · Hauptlauf und fünf Fehlerproben (Z3)
<!-- Vor L3 pro Paar die eigene PostgreSQL-17.4-Kursinstanz, Login als vereinuser, vier Referenz-IDs und Prüf-IDs vorbereiten; dieselbe Instanz für L4–L6 behalten. 8 Min Einstieg und Verbindung, 22 Min Hauptlauf, 10 Min Fehlerproben, 5 Min Schlusskontrolle/Sicherung/Puffer. Checkpoint nach dem Hauptlauf: vier Schichten und vier Zuteilungen. Bei fehlender Tabelle zuerst Schema und DDL-Reihenfolge prüfen; bei falschem Constraint nur den Zielwert variieren. Bei abgebrochener Transaktion ROLLBACK separat in derselben Sitzung ausführen lassen. Vergleich der vollständigen Zeilen vor/nach den Proben einfordern. Vor Unterrichtseinsatz L3 gemäss Spezifikation in 45 Min mit einem Paar erproben. -->

- Verbinde dich mit der vorbereiteten Instanz deines Paars.
- Hauptlauf: Projektschema → Tabellen → Fixture → Kontrolle.
- Pro Fehlerprobe: `BEGIN` → ein Versuch → Soll/Ist → `ROLLBACK`.
- Vergleiche die gültigen Zeilen vor und nach den Proben.

**Danach:** Stand sichern und Rollen am Rechner wechseln.

---

# Einheit 2 · Was soll das OK sehen?
<!-- Arbeite mit denselben Instanzen weiter. Frage zuerst nach der Antwort für Abbau in beiden Auskünften. Lass die Lernenden erklären, warum «keine Zeile» und «eine Zeile mit 0» beide richtig sein können. Es gab keine Hausaufgabe. -->

| Frage | Auskunft |
|:---|:---|
| Wer ist bei dieser Schicht eingeteilt? | Einsatzliste |
| Welche Schichten hat dieser Anlass? | Schichtübersicht mit Anzahl |

L4 Abfragen → L5 View und Index → L6 Übergabe · je 45 min

---

# L4 · Warum ergibt null Treffer nicht null Zeilen? (Z4)
<!-- 8 Min Wiedereinstieg/Puffer, 7 Min Vorhersage, 23 Min Abfragen, 7 Min Abgleich. Die Tabelle nutzt Bibliotheksdaten. Beim Projekt erst nachdem Paare ihre Sollwerte gezeichnet haben den Join-Hinweis geben. Fehlt Abbau, die erhaltende Seite und den Filter prüfen; ist die Anzahl 1, die Platzhalterzeile zählen lassen. Material aus B deckt einen fehlenden Anlassfilter auf. -->

| Exemplar | Ausleih-ID nach `LEFT JOIN` | Zeilen | Echte Treffer |
|:---|:---|---:|---:|
| E1 | 41, 42 (zwei Zeilen) | 2 | 2 |
| E2 | `NULL` (eine Zeile) | 1 | 0 |

**Dein Zug:** Zeichne die Sollwerte. Erkläre Join, Filter und gezählte Spalte.

---

# L5 · Dieselbe Auskunft als View (Z5)
<!-- L5: 8 Min Rückblick/Demo über beide Folien, 23 Min Umsetzung, 10 Min Resultat- und Indexcheck, 4 Min Puffer. Beide Syntaxbeispiele laufen in derselben Sitzung: zuerst diese temporäre View, dann die temporäre Tabelle der nächsten Folie. Bei unterschiedlichen Resultaten zuerst den Filter vergleichen. Ist nur A in der View, den Unterschied zwischen allgemeiner View und gefilterter Abfrage zeigen. -->

```sql
CREATE TEMP VIEW DemoAusleihe AS
SELECT 'E1' AS Exemplar, 2 AS Anzahl;

SELECT Exemplar, Anzahl FROM DemoAusleihe;
```

Resultat: **E1 | 2**

Im Projekt: View ohne Vorfilter speichern, beim Lesen filtern.

---

# L5 · Welcher Filter passt zum Index? (Z5)
<!-- Das Beispiel dient nur der Syntax; es weist keinen Geschwindigkeitsgewinn nach. Lass das Paar im Objektbrowser Tabelle und Spalte zeigen und erst bei einem redundanten Index auf die vorhandenen Schlüsselindizes hinweisen. Mögliche Nachteile: zusätzlicher Speicher sowie mehr Aufwand beim Schreiben. -->

```sql
CREATE TEMP TABLE DemoExemplar (Exemplar TEXT, Titel TEXT);
CREATE INDEX DemoExemplarTitel ON DemoExemplar (Titel);

SELECT Exemplar FROM DemoExemplar WHERE Titel = 'Atlas';
```

Die Demotabelle ist leer: **0 Zeilen**.

Im Projekt: Zeige die Tabellenspalte und begründe Nutzen und Aufwand.

---

# L6 · Kann ein anderes Paar deinen Stand prüfen? (Z6)
<!-- 5 Min Vorbereitung, 16 Min gegenseitiger Check, 10 Min Korrektur/Abgabe, 14 Min Rückblick/Feedback. Nutze den Feedbackbogen für Peer-Check und Stichprobe. Fehlt ein reproduzierbarer Nachweis, lass das Paar Ausgangszustand, Test und Sollwert präzisieren. Für die individuelle Schlussreflexion maximal zwei Minuten einplanen. -->

1. Tausche Abgabe und Soll/Ist-Nachweis.
2. Erkläre eine Regel vom Auftrag bis zum Test.
3. Korrigiere oder dokumentiere einen Befund.
4. Notiere einzeln einen Stolperstein und einen nächsten Schritt.

**Ausblick:** Welche Liste in deinem Alltag verschweigt Fälle mit null Treffern?
