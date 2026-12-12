# ADR 0001: Einheitlicher lokaler Name für das Container-Manifest

- **Status:** Angenommen
- **Datum:** 2026-12-12

## Kontext

Der wiederverwendbare Container-Workflow erstellt das Multi-Arch-Manifest unter `erhardtconsulting/relational-databases:<tag>`. Die Aktion `redhat-actions/push-to-registry` verwendet lokal `localhost/relational-databases:<tag>`. Podman 5.7 löst diese Namen nicht mehr als denselben Image-Eintrag auf; der Push auf Ubuntu 26.04 scheitert deshalb mit `image not known`.

## Entscheidung

Das lokale Manifest wird unter `localhost/relational-databases:<tag>` erstellt. Auch die GHCR-Tags werden von diesem lokalen Namen abgeleitet. Damit stimmen Manifest-Quelle und der von der Push-Aktion verwendete lokale Name exakt überein.

## Betrachtete Alternativen

- Den Runner auf Ubuntu 24.04 zurücksetzen: vermeidet die betroffene Podman-Version, würde aber den bereits behobenen Ubuntu-26.04-Build-Fehler umgehen statt den Namenskonflikt zu beheben.
- Die Push-Aktion durch einen eigenen Push-Befehl ersetzen: unnötiger Workflow-Umbau, da die vorhandene Aktion weiterverwendet werden kann.

## Konsequenzen

Der Push-Pfad bleibt auf Ubuntu 26.04 und verwendet weiterhin die bestehende GHCR-Login- und Push-Aktion. Das PR-Image-Build-Verhalten ändert sich nicht; der Main-Push erhält nun eine explizite, passende lokale Manifest-Referenz.
