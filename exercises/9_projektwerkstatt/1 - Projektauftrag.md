---
title: "Projektwerkstatt Verein / Übung 1: Projektauftrag"
author:
    - Simon Erhardt
date: "11.12.2026"
keywords:
    - SQL
lang: de-CH
---

## Lernziele

- **Z1:** Du formulierst vier bis sechs nummerierte Anforderungen mit prüfbaren Beispielen.
- **Z2:** Du modellierst die Beziehungen, markierst Schlüssel und Kardinalitäten und begründest eine Entscheidung zur Redundanz.
- **Z3:** Du lädst die gültigen Testdaten im Projektschema und belegst fünf gezielte Abweisungen.
- **Z4:** Du erstellst eine gefilterte Einsatzliste und eine Schichtübersicht mit Nullzählung.
- **Z5:** Du vergleichst Abfrage und View und begründest einen Index.
- **Z6:** Du machst deinen Testnachweis für ein anderes Paar nachvollziehbar und benennst eine Verbesserung.

## Relevanz für die Praxis

Das Organisationskomitee (OK) muss schnell erkennen, wer wann eingeteilt ist und wo noch niemand zugesagt hat. Eine Liste, die nur Zuteilungen enthält, kann eine ganz unbesetzte Schicht verschweigen.

## Theoretische Grundlagen

**Anforderungsanalyse → ER-Modell → relationales Modell → SQL.** Beschreibe zuerst eine fachliche Regel mit beobachtbarem Sollverhalten, dann die Beziehungen und ihre Schlüssel. Übersetze die Regeln in Constraints oder in Anforderungen an die Abfrage. Prüfe sie mit einer kleinen, fest vorgegebenen Menge synthetischer Testdaten (Fixture).

## Vorbereitung der Umgebung

Arbeite zu zweit in der bereitgestellten DBeaver-Verbindung: PostgreSQL 17.4, Datenbank `verein`, Benutzer `vereinuser`. Die Lehrperson hat vor L3 für jedes Paar eine separate Kursinstanz vorbereitet und Login sowie Referenz-IDs geprüft. Benutze in L3–L6 dieselbe Instanz. Der Teamcode gibt deinem Schema einen eindeutigen Namen; die separate Instanz trennt die Paare voneinander.

## Aufgabenszenario: Helfereinsätze für Vereinsanlässe

Du unterstützt das OK bei der Planung. Jede Schicht hat einen Bezeichner, einen Beginn und ein Ende am Tag ihres Anlasses; das Ende liegt nach dem Beginn. Jede Schicht gehört zu genau einem bestehenden Anlass. Helferinnen und Helfer sind bereits als Personen erfasst. Eine Person kann mehrere Schichten übernehmen und eine Schicht kann mehrere Personen haben. Dieselbe Person darf in derselben Schicht nur einmal vorkommen. Auch ganz unbesetzte Schichten sind normal.

Das OK will für eine ausgewählte Schicht die Personennummern nachschlagen und pro Anlass alle geplanten Schichten mit der Zahl ihrer Zuteilungen sehen, auch wenn sie null ist. Überlappungen, Kapazitäten, Rollen und Verfügbarkeiten sind nicht Teil des Auftrags.

Erstelle Tabellen, Testdaten, View und Index nur in `projekt_<teamcode>`. Verwende für die Fremdschlüssel die unquotierten Referenzen `public.anlass(anlaid)` und `public.person(persid)`; beide Schlüssel sind UUIDs. Lies aus `public` nur die benötigten Werte. Führe dort keine Schreibbefehle oder direkte DDL aus. Verein-Schema und Seed bleiben unverändert. Verwende ausschliesslich synthetische Daten und zeige in der Einsatzliste keine Namen oder Kontaktdaten.

## Aufgaben

**L1 – Anforderungen.** Nummeriere vier bis sechs Regeln zu Planung, Zuteilung und Auskunft. Formuliere für das Duplikat und die leere Schicht je ein prüfbares Beispiel mit erwartetem Verhalten. Tausche ein Positiv- und ein Negativbeispiel mit einem anderen Paar.

| Nr. | Anforderung in eigenen Worten | Beispiel und erwartetes Verhalten |
|:---|:---|:---|
| A1 | … | … |
| A2 | … | … |
| A3 | … | … |
| A4 | … | … |

**L2 – Modell.** Trenne vorhandene Vereinsdaten von neuen Daten. Zeichne das ER-Modell mit Attributen, Schlüsseln und minimalen und maximalen Kardinalitäten in einer einheitlichen Notation. Prüfe es mit einer unbesetzten Schicht und einer Person mit mehreren Einsätzen. Überführe es ins relationale Modell: Löse n:m auf, bestimme Primär- und Fremdschlüssel, Datentypen und Pflichtfelder. Begründe für ein Attribut, warum du es nur an einer Stelle speicherst.

**L3 – DDL und Testdaten.** Fülle den Hauptlauf bis zur L3-Kontrolle aus. Lege die Tabellen in Abhängigkeitsreihenfolge an und lade diese Fixture. Die Aliase sind Testlabels, keine zusätzlichen Stammdaten.

| Alias | Bedeutung | UUID |
|:---|:---|:---|
| A | Turnier | `0082a407-08e1-4c56-bad8-21d4c64e9b73` |
| B | Klaushock | `bd5ba6e6-2978-400c-b3d8-31b6a543e0eb` |
| P1 | Person 1 | `17a3e8a0-f9d1-438a-a894-ebb80642de7c` |
| P2 | Person 2 | `f60e05c6-c297-426f-b359-aedefeff8eaf` |

| Anlass | Schicht | Beginn–Ende | Zuteilungen |
|:---|:---|:---|:---|
| A | Aufbau | 08:00–09:00 | P1, P2 |
| A | Empfang | 09:00–10:00 | P1 |
| A | Abbau | 16:00–17:00 | keine |
| B | Material | 17:00–18:00 | P2 |

### Fünf Fehlerproben

Die Lehrperson bestätigt dir die unbenutzten Prüf-IDs:

- N1 · Anlass: `00000000-0000-4000-8000-000000000001`
- N2 · Person: `00000000-0000-4000-8000-000000000002`
- N3 · Schicht: `00000000-0000-4000-8000-000000000003` bei UUID, sonst eine freie ID deines Schlüsseltyps von der Lehrperson.

Verwende für neue Testzeilen einen freien Primärschlüssel, sofern dein Modell einen separaten verlangt. Alle übrigen Werte müssen gültig sein.

| Probe | Ungültiger Versuch | Erwartete Abweisung |
|:---|:-----------------------------------|:--------------------|
| N1 | Schicht mit unbekanntem Anlass | Fremdschlüssel zum Anlass |
| N2 | Unbekannte Person dem Abbau zuteilen | Fremdschlüssel zur Person |
| N3 | P1 einer unbekannten Schicht zuteilen | Fremdschlüssel zur Schicht |
| N4 | P1 ein zweites Mal dem Aufbau zuteilen | Eindeutigkeit des Paars |
| N5 | Neue Schicht auf A, Beginn und Ende je 10:00 | Zeitregel |

Speichere die vollständigen vier Schicht- und vier Zuteilungszeilen vor den Proben. Führe jede Probe separat im selben DBeaver-Editor und in derselben Sitzung aus: Starte mit `BEGIN`, führe genau den vorgesehenen Versuch aus und notiere die passende Fehlermeldung. Falls DBeaver nach dem Fehler stoppt, führe `ROLLBACK` separat aus. Rolle auch zurück, wenn der Versuch unerwartet gelingt; korrigiere dann den Constraint und wiederhole die Probe. Vergleiche nach den Proben alle gültigen Zeilen mit dem gespeicherten Stand, nicht nur die Anzahl. Sichere den Stand und wechsle für L4 mit deinem Gegenüber die Rolle am Rechner. Es gibt keine Hausaufgabe.

**L4 – Abfragen.** Sage die Ergebniszeilen zuerst von Hand vorher. Vergleiche danach die Werte unabhängig von ihrer Reihenfolge. Erkläre für die Übersicht kurz, warum du diesen Join, diesen Anlassfilter und diese gezählte Spalte gewählt hast.

| Abfrage | Ausgabespalten | Soll |
|:---|:---|:---|
| Einsatzliste, gefiltert nach Schichtschlüssel | Schichtbezeichner, Personennummer | Aufbau: je eine Zeile für P1 und P2; Abbau: keine Zeile |
| Schichtübersicht, gefiltert nach Anlass A | Anlass-ID, Schichtbezeichner, Anzahl Zuteilungen | Genau eine Zeile je Schicht: Aufbau = 2, Empfang = 1, Abbau = 0; keine Zeile von B |

**L5 – View und Index.** Speichere die Übersicht ohne Anlassfilter als View. Sie liefert vier Schichtzeilen, darunter Material = 1 für B. Mit Filter auf A stimmen alle drei Zeilen mit deiner Übersicht überein. Lege einen einfachen Index für einen konkreten Filter an. Zeige im Objektbrowser Tabelle und Spalte. Begründe den möglichen Nutzen und einen Nachteil und prüfe, ob ein Schlüsselindex den Zugriff bereits abdeckt.

**L6 – Übergabe.** Gib pro Paar ein kurzes Blatt mit Anforderungen, ER-Skizze und Begründungen ab, dazu ein ausführbares Hauptskript und einen knappen Soll/Ist-Nachweis. Halte die fünf Fehlerproben separat ausführbar. Prüfe mit dem Feedbackbogen die Abgabe eines anderen Paars. Erkläre den Weg einer Regel vom Auftrag bis zum Test und korrigiere oder dokumentiere einen Befund.

## Hinweise zur Bearbeitung

1. **Modell und DDL:** Prüfe die Kardinalitäten in beide Richtungen. Bei einem DDL-Fehler lies zuerst die Fehlermeldung und prüfe Datentyp, Referenzziel und Reihenfolge. Falls die Zeitregel schwierig ist: Der Anlass liefert das Datum; Beginn und Ende kannst du als Uhrzeiten desselben Tages betrachten.
2. **Fehlerproben:** Ändere pro Versuch nur den Wert, der die gewünschte Regel verletzt. Vergleiche den gemeldeten Constraint mit deinem Soll. Ist die Transaktion nach einem Fehler abgebrochen, rolle zuerst zurück, bevor du den nächsten Versuch startest.
3. **Übersicht:** Fehlt Abbau, prüfe, von welcher Seite du den Join aufbaust und ob ein Filter die Zeile ohne Treffer entfernt. Steht dort 1 statt 0, untersuche die mit `NULL` aufgefüllte Join-Zeile: Welche Spalte zählt nur echte Zuteilungen?

### Skriptgerüst: Hauptlauf

Ersetze `projekt_teamcode` durch deinen Schemanamen. Qualifiziere deine Projekttabellen und die View in allen Blöcken mit diesem Schema. Führe den Hauptlauf auf dem vorbereiteten Stand ohne vorhandenes Projektschema aus; markiere beim Weiterarbeiten nur die neuen Abschnitte.

```sql
-- L3: Projektschema und abhängige Tabellen mit Constraints.
CREATE SCHEMA projekt_teamcode;
-- TODO: Tabellen in Abhängigkeitsreihenfolge erstellen.
-- TODO: Gültige Fixture laden.
-- TODO: Vollständige Schicht- und Zuteilungszeilen kontrollieren.

-- L4: Einsatzliste und Schichtübersicht.
-- TODO: Abfragen ergänzen und mit den Sollwerten vergleichen.

-- L5: View und Index.
-- TODO: View erstellen; unfiltriert und für Anlass A prüfen.
-- TODO: Index erstellen; Tabelle, Spalte und Zweck notieren.
```

### Skriptgerüst: separate Testblöcke

Markiere beim Ausführen nie alle Blöcke zusammen. Ergänze in jedem Block genau einen ungültigen Schreibversuch. Die Kontrollabfragen aus L3 führst du nach den Proben erneut aus.

```sql
-- N1: Unbekannter Anlass.
BEGIN;
-- TODO: Ungültigen Versuch einsetzen.
-- Soll: Fremdschlüssel zum Anlass. Ist: ...
ROLLBACK;
```

```sql
-- N2: Unbekannte Person.
BEGIN;
-- TODO: Ungültigen Versuch einsetzen.
-- Soll: Fremdschlüssel zur Person. Ist: ...
ROLLBACK;
```

```sql
-- N3: Unbekannte Schicht.
BEGIN;
-- TODO: Ungültigen Versuch einsetzen.
-- Soll: Fremdschlüssel zur Schicht. Ist: ...
ROLLBACK;
```

```sql
-- N4: Doppelte Kombination Person/Schicht.
BEGIN;
-- TODO: Ungültigen Versuch einsetzen.
-- Soll: Eindeutigkeit des Paars verletzt. Ist: ...
ROLLBACK;
```

```sql
-- N5: Ende gleich Beginn.
BEGIN;
-- TODO: Ungültigen Versuch einsetzen.
-- Soll: Zeitregel verletzt. Ist: ...
ROLLBACK;
```

## Herausforderungen und Erweiterungen

Wenn Zeit bleibt: Was muss deine Übersicht zeigen, wenn zwei Schichten desselben Anlasses denselben Bezeichner tragen? Erkläre, wie du sie in der Gruppierung auseinanderhältst.

## Reflexion

Notiere einzeln in höchstens zwei Minuten: Wo bist du ins Stocken geraten? Welchen konkreten Schritt würdest du beim nächsten Datenbankprojekt früher machen?
