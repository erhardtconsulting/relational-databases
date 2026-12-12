# Vom Auftrag zum nachprüfbaren SQL

## Regeln festhalten und modellieren

1. **Anforderungen nummerieren.** Schreibe pro Regel auf, woran jemand ihre Einhaltung erkennen kann. Beispiel aus einer Ausleihe: «Ein Exemplar ohne Ausleihe erscheint in der Übersicht mit 0.» Der Test braucht ein solches Exemplar und eine erwartete Ergebniszeile.
2. **ER-Modell zeichnen.** Trenne vorhandene von neuen Daten. Markiere die Schlüssel und frage für beide Richtungen jeder Beziehung: Wie viele Zuordnungen sind mindestens möglich, wie viele höchstens? Prüfe dabei ausdrücklich den Fall «keine».
3. **Ins relationale Modell übersetzen.** Halte Tabellen, Datentypen und Schlüssel fest. Löse n:m mit einer Zuordnungstabelle auf. Frage bei jedem mehrfach vorkommenden Attribut, welche Tabelle die Information führen soll.

## Das Schema mit Beispielen prüfen

- **Hauptlauf:** Erstelle zuerst referenzierte, dann abhängige Tabellen. Lade die gültige Fixture und speichere die vollständigen Kontrollresultate. Qualifiziere die Tabellen mit dem Schema, zu dem sie gehören.
- **Fehlerprobe:** Starte in derselben Sitzung eine Transaktion, führe einen gezielt ungültigen Versuch aus und notiere, welche Regel ihn abweist. Rolle zurück, bevor du den nächsten Versuch startest. Vergleiche am Schluss die vollständigen Zeilen mit dem Stand vor den Proben.
- **Diagnose:** Eine Fehlermeldung ist nur dann ein Beleg, wenn sie zur geprüften Regel passt. Korrigiere zuerst andere Fehler, etwa einen falschen Datentyp oder einen bereits belegten Schlüssel.

## Erst das Ergebnis vorhersagen, dann abfragen

Lege fest, was eine Ergebniszeile bedeutet. In einer Ausleihübersicht kann es eine Zeile pro Exemplar sein. Beginne beim Exemplar, wenn auch Exemplare ohne Ausleihe erscheinen sollen. Ein `LEFT JOIN` behält solche Exemplare und ergänzt auf der Ausleihseite `NULL`.

| Exemplar | Ausleih-ID nach Join | `COUNT(*)` pro Exemplar | `COUNT(AusleihID)` pro Exemplar |
|---|---|---:|---:|
| E1 | 41, 42 (zwei Zeilen) | 2 | 2 |
| E2 | `NULL` (eine Zeile) | 1 | 0 |

Gruppiere nach der Identität des Exemplars. Zähle eine Spalte, die bei einer echten Ausleihe immer gefüllt ist. Prüfe bei fehlenden Zeilen auch den Filter: Eine `WHERE`-Bedingung auf der rechten Join-Seite kann die mit `NULL` ergänzte Zeile aus dem Resultat entfernen.

## Auskunft wiederverwenden und übergeben

1. **View:** Speichere die allgemeine Übersicht. Filtere beim Lesen aus der View und vergleiche bei gleicher Auswahl die Spalten und Werte mit deiner ursprünglichen Abfrage. Die Reihenfolge ist für diesen Vergleich unerheblich.
2. **Index:** Wähle einen konkreten Filter und prüfe, ob ein vorhandener Schlüsselindex den Zugriff schon abdeckt. Zeige Tabelle und Spalte des neuen Index. Ein Index braucht Speicher und wird bei Schreibvorgängen mitgepflegt; die kleine Fixture muss keinen Laufzeitgewinn zeigen.
3. **Übergabe:** Gib einem anderen Paar einen Ausgangsstand, ausführbares SQL und Soll/Ist-Werte. Kann es ein Ergebnis reproduzieren und die Abweisung einer ungültigen Zeile erklären?

:::{seealso} Zum Nachschlagen
[Beziehungen](../6_relations_normalization/2_relationships.md), [DDL und Index](../7_advanced_sql/1_data_definition_language.md), [Joins](../7_advanced_sql/2_table_joins.md), [Gruppierung](../7_advanced_sql/3_aggregation_grouping.md), [Projektschema](../8_user_management/1_users_and_permissions.md) und [View](../8_user_management/2_conclusion.md).
:::
