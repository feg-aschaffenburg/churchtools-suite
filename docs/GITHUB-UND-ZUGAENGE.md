# Zentrale Agenten-Vorgabe: Zugänge, Pfade und Umgebungen

Diese Datei ist die zentrale betriebliche Referenz für KI-Agenten im
ChurchTools-Projekt. Sie ersetzt die frühere Momentaufnahme unter demselben
Dateinamen. Konzept und Entscheidungen: `dev-shared/oikode/KONZEPT.md`
(zentrales Oikode-Gesamtkonzept); die alte Fassung liegt in
[archive/GESAMTKONZEPT-2027.md](archive/GESAMTKONZEPT-2027.md).

**Vertraulich behandeln:** keine Passwörter, Tokens, privaten Schlüssel,
Session-Cookies oder Datenbankzugänge ergänzen. Auch diese Infrastrukturangaben
nicht ungefragt öffentlich veröffentlichen. Keine automatische Veröffentlichung
oder Git-Freigabe durch Aufnahme in dieses Dokument.

## 1. Verbindliche Arbeitsregeln für den Agenten

1. Auftrag und Zielumgebung zuerst klären. Lokale Entwicklung, lokale Demo und
   Live-Server nicht verwechseln. Der Alias `plugin-test` zeigt auf LIVE.
2. Aktuellen Pfad, Git-Status, Branch und Remote vor Änderungen prüfen.
   Fremde lokale Änderungen erhalten. Ein IDE-Workspace kann auf ein anderes
   Projekt zeigen; nicht deshalb dort ChurchTools-Änderungen vornehmen.
3. Keine ungefragten Commits, Pushes, Releases, Deployments, Repo-Transfers,
   DNS-Änderungen, Installationen oder Plugin-Aktivierungen.
4. Datenlöschung, Uninstall, Datenbank-Reset, Überschreiben und produktive
   Synchronisation nur nach konkreter Freigabe. Vor riskanten Änderungen
   Backup und Wiederherstellungsweg prüfen; ein ZIP-Rollback ersetzt kein DB-Backup.
5. ChurchTools/Oikode und Vereinsring bleiben getrennt. Nur die Design-Quelle
   ist gemeinsam geplant; keine gemeinsame Geschäftslogik oder Datenplattform.
6. Migration/Branding/SCSS aus dem Gesamtkonzept frühestens 2027 und nur mit
   separater Freigabe umsetzen. Planung ist kein Deployment-Auftrag.
7. Niemals produktive Nutzer, Events, Zugangsdaten oder Rechtstexte in die
   lokale Demo kopieren. Tests mit synthetischen Daten bzw. freigegebener Testinstanz.
8. Geheimnisse nicht lesen/ausgeben, um Zugänge zu testen. Keine wp-config.php,
   .env, SSH-Private-Keys, DB-Dumps oder vollständigen Options-/Session-Dumps
   in Toolausgaben aufnehmen. Fehlende Rechte oder Authentifizierung eskalieren;
   keine ACLs zurücksetzen und keine Admin-Sessions selbst erzeugen.
9. Vorhandenen SSH-Agent/Keys und gh-Keyring verwenden; keine neuen Passwörter
   oder Tokens im Chat anfordern. HTTP-/AJAX-Antworten vor Weitergabe bereinigen.
10. Verifikation und Grenzen ehrlich dokumentieren: Syntaxcheck ist kein
    Funktionstest; Login-Redirect ist kein erfolgreicher Admin-Smoke-Test.

## 2. Datenqualität und Verifikationsstatus

Bei Erstellung dieser Fassung lokal geprüft: Existenz der unten aufgeführten
Laragon-Verzeichnisse, Hauptrepo-Remote/Branch, package.json-Kommandos und
SSH-Konfiguration. Kein erneuter SSH-Login, GitHub-Authentifizierungstest,
Live-Deployment oder WordPress-Login vorgenommen.

Serverpfade, Host-Zuordnungen und frühere HTTP-/SSH-Ergebnisse stammen aus der
historischen Bestandsaufnahme vom 02.11.2026 und müssen vor Nutzung erneut
geprüft werden. Versionen, Aktivierungen, Authentifizierungen und PR-Zustände
nicht aus alten Chat-Aussagen ableiten.

## 3. Lokale Umgebungen (Windows / Laragon)

Aktuelles Windows-Profil: `C:\Users\nauma`.

| Rolle | URL / Pfad | Hinweise |
|---|---|---|
| WordPress-Entwicklung | `https://dev-churchtools-suite.test/` | Hauptplugin-Entwicklung; keine sichere Test-ChurchTools-Verbindung voraussetzen |
| Dev-Webroot | `C:\laragon\www\dev-churchtools-suite` | Eigene lokale WP-Installation |
| Hauptplugin | `C:\laragon\www\dev-churchtools-suite\wp-content\plugins\churchtools-suite` | Dieses Repository |
| Elementor-Addon | `C:\laragon\www\dev-churchtools-suite\wp-content\plugins\churchtools-suite-elementor` | Separates Repository |
| Posts-Sync-Addon | `C:\laragon\www\dev-churchtools-suite\wp-content\plugins\churchtools-suite-posts-sync` | Separates Repository |
| Presentations-Addon | `C:\laragon\www\dev-churchtools-suite\wp-content\plugins\churchtools-suite-presentations` | Separates Repository |
| Lokale Demo | `https://demo-chrurchtools-suite.test/` | Schreibweise chrurchtools ist tatsächlich Teil von URL/Pfad, nicht korrigieren |
| Demo-Webroot | `C:\laragon\www\demo-chrurchtools-suite` | Separate Datenbank/Installation; keine Kopie der Produktionsdaten |
| Demo-Plugin | `C:\laragon\www\demo-chrurchtools-suite\wp-content\plugins\churchtools-suite-demo` | GitHub-Repo heißt dagegen demos im Plural |
| Demo-Theme | `C:\laragon\www\demo-chrurchtools-suite\wp-content\themes\cts-demo-theme` | Repo-Status separat prüfen; eigenes Repo erst geplant |
| Design-Prototyp | `C:\laragon\www\dev-shared\plugin-design-system` | Experimentelle CSS-Dateien, keine fertige Build-Integration |
| Frühere Theme-Archive | `C:\laragon\www\dev-archive\cts-demo-theme` | Historischer Ablageort außerhalb Webroot; Existenz/Bedarf prüfen |
| ZIP-Ausgabe | `C:\privat` | Bestehende Skripte verwenden diesen Pfad; alte Dateien teilweise ACL-gesperrt |
| ZIP-Archiv | `C:\privat\archiv` | Bestehende Build-Skripte können ältere ZIPs dorthin verschieben |

Historischer Demo-Aufbau: 30 kuratierte Seiten, Menü, Pretty Permalinks,
blog_public=0, Theme cts-demo-theme. Plugin-Aktivierung und aktuelle Seitenanzahl
sind nicht erneut bestätigt. Demo-Laufzeitfunktionen daher nicht voraussetzen.

Früheres lokales DB-Backup:
`%TEMP%\demo-chrurchtools-suite-before-clone-20261102.sql`.
TEMP ist keine dauerhafte Backup-Ablage; Existenz, Alter und Wiederherstellbarkeit
prüfen. Dump-Inhalt nicht ausgeben oder ins Repository aufnehmen.

## 4. GitHub und lokale Repositories

| Lokaler Plugin-Ordner | GitHub-Repository | Historischer Branch |
|---|---|---|
| churchtools-suite | `feg-aschaffenburg/churchtools-suite` | `devin/pfade-docs-ci` bei Erstellung dieser Fassung lokal bestätigt |
| churchtools-suite-elementor | `feg-aschaffenburg/churchtools-suite-elementor` | master, erneut prüfen |
| churchtools-suite-posts-sync | `feg-aschaffenburg/churchtools-suite-posts-sync` | main, erneut prüfen |
| churchtools-suite-presentations | `feg-aschaffenburg/churchtools-suite-presentations` | main, erneut prüfen |
| churchtools-suite-demo | `feg-aschaffenburg/churchtools-suite-demos` | master, erneut prüfen; historisch privat |

Hauptrepo-Remote bestätigt:
`https://github.com/feg-aschaffenburg/churchtools-suite.git`.

### Per GitHub-API nachgeprüfte Account-Zuordnung

- `FEGAschaffenburg` (ohne Bindestrich) ist der aktuell aktive gh-Account,
  Kontotyp User. Er besitzt das private Repository
  `FEGAschaffenburg/repro-ct-suite`; für dieses wurden Adminrechte bestätigt.
- `feg-aschaffenburg` (mit Bindestrich) ist ein anderes Konto, ebenfalls
  Kontotyp User, keine GitHub-Organisation. Dort liegen Hauptplugin, drei
  Addons und das private Demo-Repository. Der angemeldete Account hat dort
  laut Repository-API Push-/Triage-Rechte, aber keine Admin-/Maintain-Rechte.
  Daraus folgt keine ausreichende Freigabe/Berechtigung für einen Transfer.
- Die sechs oben genannten bzw. hier ergänzten Repositories sind unter der
  aktuellen Authentifizierung sichtbar. Weitere private Repositories anderer
  Accounts sind damit weder geprüft noch ausgeschlossen.
- `repro-ct-suite` enthält tatsächlich Plugin-Code (Hauptdatei
  repro-ct-suite.php, Plugin Name ChurchTools Suite, Header-Version 1.0.0.10,
  Textdomain repro-ct-suite), Debug-/Reparaturskripte und historische Releases.
  Es ist laut API kein Fork. Aus Name und älterer Version allein darf weder
  vollständige Abstammung noch eine Lösch-/Archivierungsfreigabe abgeleitet werden.
  Nicht mit dem aktuellen lokalen Hauptrepo oder dessen Update-Slug verwechseln.
- Persönlicher Account `naumannkai72`: nach Nutzer-Anmeldung am 04.11.2026
  als aktiver CLI-Account per API bestätigt. Oikode-Mitgliedschaft ist active,
  API-Rolle admin (Organisation-Owner). 2FA wurde im Nutzer-Screenshot angezeigt.
  Für FEG-Aufgaben Rechte unter diesem neuen Login erneut prüfen: frühere
  Berechtigungen von FEGAschaffenburg gelten nicht automatisch für naumannkai72.
- Namensentscheidung: Oikode ersetzt das vorläufige CaraCode-Label.
  Am 04.11.2026 per API bestätigt: https://github.com/Oikode,
  Kontotyp Organization. Bei der ersten Prüfung 0 öffentliche Repositories;
  inzwischen wurde Oikode.github.io angelegt. Der frühere HTTP-404-Check ist
  überholt; private Repositories sind damit nicht ausgeschlossen.
  Keine Domain oder Markenfreigabe voraussetzen. Der Name bezieht sich auf
  oikos (Haus/Haushalt) und Code; ChurchTools bleibt von VR getrennt.
- Die öffentlichen Suchtreffer kai-naumann und konatcap sind nicht als
  Accounts des Nutzers bestätigt und dürfen nicht als Deploymentziel dienen.
- Öffentliche Repository-Suche findet außerdem sw-wordpress/churchtools-suite
  und t0bn1k/churchtools-suite (Fork). Keine Eigentumszuordnung zum Nutzer
  und keine inhaltliche Gleichsetzung mit diesem Projekt vorgenommen.

### Bereits erfolgter Umzug und zukünftige Verweise

Am 04.11.2026 per gh/API geprüft: Anfragen an die alten Pfade
`FEGAschaffenburg/churchtools-suite`, `churchtools-suite-elementor`,
`churchtools-suite-posts-sync`, `churchtools-suite-presentations` und
`churchtools-suite-demos` liefern jeweils das entsprechende Repository unter
`feg-aschaffenburg` als kanonisches Ziel. Die alten Pfade werden also weiterhin
aufgelöst; gh folgt Weiterleitungen. Datum und konkrete Transferaktion sind
hierdurch nicht belegt, der Nutzer bestätigt einen früheren Umzug.

Auch die Release-Abfrage über den alten Hauptrepo-Pfad liefert v1.3.0.17 und
Asset-Links unter feg-aschaffenburg. Das ist noch kein Download-/Installationstest.

Für den geplanten weiteren Umzug nach Oikode:
- Beide historischen Eigentümer-Pfade und deren Releases-/Asset-URLs in die
  Update-Testmatrix aufnehmen, nicht nur den derzeitigen Eigentümer.
- Alte Pfade auf beiden Accounts nicht erneut belegen. Kein vermeintliches
  Hinweis-Repository mit demselben Namen erstellen: das könnte Redirects brechen.
- Auf einem bereits weitergeleiteten alten Repo-Pfad kann kein unabhängiges
  README gepflegt werden; es ist dasselbe übertragene Repository.
- Im übertragenen Repository README, Projekt-/Supportlinks und Release-Hinweis
  auf den bestätigten neuen Standort aktualisieren; Updater separat prüfen.
- Optional öffentlich sichtbaren Profilhinweis auf dem alten Account ergänzen,
  sofern der Nutzer das möchte; private Repositories sind kein öffentlicher Wegweiser.
- repro-ct-suite ist ein getrenntes, weiterhin vorhandenes privates Repository.
  Dort kann später ein Migrations-/Nachfolgerhinweis stehen. Seine Hauptdatei,
  Textdomain und Updater unterscheiden sich: keine blinde Umleitung seiner
  Updates auf churchtools-suite ohne eigene Kompatibilitäts-/Migrationsprüfung.
- Die Organisation Oikode ist angelegt, die Plugin-Repositories dort aber
  noch nicht bestätigt. Organisationsprofil darf als solches verlinkt werden;
  keine erfundenen Plugin-/Download-Ziele als gültige Bezugsquelle veröffentlichen.
  Kein GitHub-Schreibzugriff im Rahmen dieser Bestandsprüfung erfolgt.

Vor GitHub-Aufgaben erneut `gh auth status` nutzen, niemals `gh auth token` ausgeben.
GitHub-Operationen über gh ausführen. Keine Secrets aus git-credential/keyring lesen.

PR #13: `https://github.com/feg-aschaffenburg/churchtools-suite/pull/13`.
Aktuellen Merge-/CI-Status mit gh prüfen, nicht als offen oder gemergt voraussetzen.
Ein früherer Branch `devin/aufraeumen` ist ebenfalls nur historische Referenz.

Oikode-Org existiert; neue Plugin-Remotes, Domain und Hosting sind noch nicht bestätigt.
Keine Transfer-/Redirect-Tests gegen erfundene Zieladressen durchführen.

### Oikode Pages — separater öffentlicher Auftritt

- Per Nutzer-Screenshot bestätigt: naumannkai72 ist Owner der Organisation
  Oikode; 2FA ist als aktiviert angezeigt. Das ist kein CLI-Login-Nachweis.
- Separater Git-Checkout: `C:\laragon\www\oikode-pages` mit index.html und styles.css.
  Kein Unterordner des WordPress-Plugins, kein WordPress und kein SCSS-Build.
- Öffentliches Repository angelegt: https://github.com/Oikode/Oikode.github.io.
  origin: `https://github.com/Oikode/Oikode.github.io.git`, Branch main.
- Erster Commit 58ef5e2 auf main veröffentlicht. Nach Nutzerwahl Commit-Autor
  Oikode mit GitHub-Noreply-Adresse von naumannkai72, nur für diesen Commit
  gesetzt. Globale Git-Identität bleibt unverändert (historisch FEGAschaffenburg).
- Pages automatisch aktiviert: main, Root (/), build_type legacy, HTTPS enforced.
  Aktive Adresse: `https://oikode.github.io/`. Erster Workflow 41896502189
  erfolgreich; Startseite und styles.css am 04.11.2026 per HTTPS mit HTTP 200
  und erwartetem Inhalt geprüft. Kein vollständiger visueller Accessibility-Test.
- Enthält ausschließlich öffentliche Projekt-/Profilverweise, keine internen
  Zugangsdokumente. Bestehende Plugin-Links bleiben unter feg-aschaffenburg.
  Keine eigene Domain, kein CNAME und keine Plugin-Repo-Transfers eingerichtet.
- Neuer lokaler Entwurf: allgemeiner Projektauftritt mit Idee, Projektübersicht,
  Dokumentation und getrenntem Demo-Verweis. Demo-Link vorerst
  https://plugin.feg-aschaffenburg.de/. Lokale index.html gegenüber Commit
  58ef5e2 überarbeitet; diese Überarbeitung noch nicht veröffentlicht.
  Sprachvorgabe des Nutzers: im öffentlichen Oikode-Auftritt nicht von
  „Software“ sprechen; stattdessen digitale Bausteine, Erweiterungen und Projekte.
- Aktuelle Architektur: Hauptseite und Dokumentation statisch, WordPress nur als
  getrennte Demo. Öffentliche Dokumentation lokal in diesem Checkout vorbereitet:
  16 Seiten für vier Plugins, content/ als explizite öffentliche Markdown-Auswahl,
  site.json als erweiterbare Plugin-/Menüregistrierung, templates/page.html als
  gemeinsames Layout. Keine internen Plugin-Docs automatisch importieren.
- `npm run check` baut und testet; `npm run preview` liefert ausschließlich `_site/`
  unter http://127.0.0.1:8093/ aus. Node >=22 nur lokal erforderlich.
  Ausgabe enthält Entwurfshinweis und noindex. Noch nicht veröffentlicht.
  Neue Dokumentationswebsite NICHT durch Upload des gesamten Repositories
  veröffentlichen; später nur geprüfte Dateien aus `_site/` bereitstellen.
  Bisheriger Pages-Workflow nutzt Root, nicht `_site/`; Deployment vor Veröffentlichung
  gesondert entscheiden. Bestehende Root-index.html bleibt vorheriger Landingentwurf.
- oikode.de liegt auf FEG-Webspace. DNS-/HTTPS-Betriebsstatus separat prüfen;
  keine DNS-/CNAME-Änderung ohne gesonderte Freigabe.
- CLI naumannkai72 und aktive Oikode-Owner-Mitgliedschaft per API bestätigt.
  Frühere fehlende Berechtigungen betrafen den alten Login FEGAschaffenburg;
  dessen Org-Scopes wurden dafür nicht erweitert.
- Lokal geprüft: HTML/CSS per HTTP 200, interne Anker, ein h1, Sprache de,
  keine eingebundenen Scripts/Iframes/Formulare und ausgeglichene CSS-Klammern.
  Das ersetzt keine vollständige HTML-/CSS-/Accessibility- oder Browserabnahme.
- Vorschau bei Bedarf aus diesem Verzeichnis starten:
  `php -S 127.0.0.1:8092 -t "C:/laragon/www/oikode-pages"`.
  Nur Loopback binden; dieser Entwicklungsserver ist kein Produktivhosting.
- Vor Veröffentlichung rechtlich erforderliche Anbieter-/Datenschutzangaben
  klären; keine Privatadresse oder Muster-Impressum erfinden. Die Startseite
  allein ist keine geprüfte Erfüllung gesetzlicher Informationspflichten.
- Nach korrektem Login: Zielrepo auf bereits vorhandene Inhalte prüfen, erst
  dann anlegen/initialisieren, ausgewählte Website-Dateien veröffentlichen und
  Pages für main/Root aktivieren. Keine internen Plugin-Docs mit hochladen.
  Authentifizierung, Git-Identität und Veröffentlichung separat verifizieren.

## 5. SSH und Live-Umgebungen

Konfigurationsdatei: `C:\Users\nauma\.ssh\config`.
Ergänzende historische Übersicht: `C:\Users\nauma\.ssh\SSH-UEBERSICHT.md`.
Diese zentrale Datei ist der Einstieg; die SSH-Konfiguration ist maßgeblich
für den tatsächlichen Verbindungsaufbau. Keine privaten Schlüssel öffnen.

| Alias | Ziel laut lokaler SSH-Konfiguration | Rolle |
|---|---|---|
| `plugin-test` / `plugin.feg-aschaffenburg.de` | `web73.feg.de`, Port `22073`, User `aschaffesshplugin2` | LIVE: Plugin-Demo und Download-Fallback, historisch web2980 |
| `feg-aschaffenburg.de` | `web73.feg.de`, Port `22073`, User `aschaffessh_fegab` | Anderer produktiver Webspace, historisch web2738; nicht ChurchTools-Deploy-Ziel |
| `oikode` / `oikode.de` | `web73.feg.de`, Port `22073`, User `aschaffesshoikode` | Neuer Oikode-Webspace, SSH am 05.11.2026 erfolgreich geprüft; Systembenutzer web3044 |

Verwendete Schlüsselpfade (nur Referenzen, keine Inhalte):
- Plugin-Host: `C:\Users\nauma\.ssh\id_rsa_plugin_feg_aschaffenburg`.
- FEG-Host: `C:\Users\nauma\.ssh\id_rsa_feg_aschaffenburg`;
  lokale Config enthält zusätzlich den Plugin-Key als weitere IdentityFile.
- Oikode: `C:\Users\nauma\.ssh\id_rsa_oikode` (RSA-4096, vom Nutzer erzeugt).
  Zuvor erzeugter ED25519-Schlüssel bleibt erhalten, wird nicht verwendet.

Oikode: authentifizierter, rein lesender Verbindungstest erfolgreich:
`ssh -o BatchMode=yes -o ConnectTimeout=15 -o StrictHostKeyChecking=yes oikode "whoami && pwd"`.
Ausgabe: `web3044`, Home
`/var/www/clients/client436/web3044/home/aschaffesshoikode`.
Webroot am 05.11.2026 geprüft: `web/` im SSH-Home ist ein Symlink auf
`/var/www/clients/client436/web3044/web`. Nur Hoster-Dateien vorhanden:
standard_index.html, favicon.ico, robots.txt, stats/. Nicht verändert.
PHP-CLI 8.5.12 mit mysqli, WP-CLI 2.12.0 vorhanden; Web-PHP separat prüfen.
Domain oikode.de laut Nutzer registriert, DNS/HTTP/HTTPS damit nicht geprüft.
SSH nutzt den Servernamen und ist unabhängig von der neuen Domainauflösung.

WordPress-Vorbereitung (05.11.2026, noch keine fertige Installation):
- WordPress 7.1.4, de_DE laut offizieller Versions-API heruntergeladen.
- Geprüfter Bestand außerhalb des öffentlichen Webroots:
  `/var/www/clients/client436/web3044/private/oikode-wordpress`.
- ZIP aus https://downloads.wordpress.org/release/de_DE/wordpress-7.1.4.zip
  mit unzip entpackt; `wp core verify-checksums --path=... --version=7.1.4 --locale=de_DE`
  erfolgreich. Nutzer hat wp-config.php inzwischen lokal per SSH erstellt.
  Datei mit Modus 600, Besitzer web3044; Inhalt nicht ausgelesen.
  `wp db check` erfolgreich; Datenbank vor Ersteinrichtung leer geprüft.
  WordPress inzwischen im privaten Verzeichnis installiert, URL https://oikode.de,
  Titel Oikode. Administrator oikode_admin, E-Mail plugin@feg-aschaffenburg.de.
  Automatisch erzeugtes Admin-Passwort ausschließlich in
  `/var/www/clients/client436/web3044/private/oikode-erstzugang.txt` (Modus 600),
  Inhalt nicht ins Gespräch oder Dokument übernommen. --skip-email verwendet.
  blog_public=0 (Suchmaschinenhinweis, kein Zugriffsschutz), Zeitzone Europe/Berlin.
  `wp core is-installed` und Administratorrolle erfolgreich geprüft.
  Noch nicht ins öffentliche Webroot verschoben.
- Erster WP-CLI-Download hatte abgeschnittene lange Dateinamen; diesen Bestand
  nicht verwenden: `private/oikode-wordpress-wpcli-incomplete` relativ zum SSH-Home.
  Original-ZIP: `private/wordpress-7.1.4-de_DE.zip`; entleerter Zwischenordner
  `private/oikode-wordpress-zip` bleibt vorhanden. Keine Altdateien gelöscht.
- Datenbank laut Screenshot: db.feg.de, Name/Benutzer aschaffesqloikode.
  Verbindung inzwischen erfolgreich geprüft. Passwort ausschließlich lokal bzw.
  über sicheren Eingabeweg verwenden, nicht im Chat, in Dokumenten oder
  Kommandoargumenten speichern. Noch offen: Admin-Konto und Ersteinrichtung.
- Frühere lokale HTTP-/HTTPS-Prüfung meldete ENOTFOUND. Neuere DNS-Abfrage
  über 1.1.1.1: autoritative Nameserver bei netcup (firstns.cc, secondns.at,
  thirdns.de, fourthns.systems, fifthns.com jeweils mit Präfix netcup),
  A-Eintrag 46.38.243.234, kein AAAA-Eintrag. Screenshot bestätigt Website auf
  web73.feg.de, IP-Feld * (Wildcard-Bindung, keine DNS-Adresse).
  web73.feg.de per Resolver 1.1.1.1 auf 88.198.217.60 aufgelöst.
  HTTP-Test mit --resolve auf diese IP liefert 302 zu https://oikode.de/;
  HTTPS-Test mit Zertifikatsprüfung scheitert an falschem Zertifikatsnamen.
  Vor Freischaltung Domain-Zertifikat einrichten und erneut prüfen.
  Screenshot zeigt Web-PHP-FPM 7.4; vor Veröffentlichung unterstützte PHP-Version
  (bevorzugt 8.4, sofern angeboten) auswählen und Web-Laufzeit prüfen.
  DNS daher vorerst bei netcup bearbeiten; keine zusätzliche FEG-Zone nötig,
  solange die Nameserver nicht bewusst umgestellt werden. MX/TXT nicht ändern.
- Sicherheitsblocker: WP-CLI config create mit --prompt=dbpass hat das Passwort
  in der Nutzer-Terminalausgabe samt rekonstruiertem Befehl angezeigt. Passwort
  dadurch im Chat offengelegt; Rotation im Hosting-Panel und sichere Aktualisierung
  der wp-config.php vor Fortsetzung erforderlich. Wert hier nicht dokumentieren.
  --prompt allein garantiert bei WP-CLI keine geheimnisfreie Ausgabe;
  für weitere Passworteingaben zuerst einen Weg ohne Echo/Argument-Logging wählen.
- HTTPS-Zertifikat noch nicht überprüft; Zertifikatsprüfung nicht umgehen.
- Erst nach Datenbank-/Admin-Einrichtung und Domain-/HTTPS-Prüfung öffentlich
  bereitstellen. Unkonfigurierten Installer nicht öffentlich freischalten.
  Hoster-Dateien nicht ohne gesonderte Freigabe überschreiben oder löschen.

Historischer ED25519-Hostfingerprint für `[web73.feg.de]:22073`:
`SHA256:JGUgLtkh/X0vtHMocH1c3CPEgA3btX5jwgu4cI1zY4E`.
Bei Abweichung stoppen und unabhängig bestätigen; known_hosts nicht löschen
und Hostkey-Prüfung nicht deaktivieren. Die aktuelle Config verwendet
accept-new; für Agenten-Verifikation StrictHostKeyChecking=yes bevorzugen.

### Plugin-Live-Server (historische Pfade, vor Änderung bestätigen)

- Öffentliche Site: `https://plugin.feg-aschaffenburg.de/`.
- Home: `/var/www/clients/client436/web2980/home/aschaffesshplugin2`.
- WordPress-Webroot: `/var/www/clients/client436/web2980/home/aschaffesshplugin2/web`.
- Relativ zum SSH-Home: `web/`.
- Hauptplugin: `web/wp-content/plugins/churchtools-suite`.
- Demo-Plugin: `web/wp-content/plugins/churchtools-suite-demo`.
- Demo-Theme: `web/wp-content/themes/cts-demo-theme`.
- Statischer Fallback: `web/download/`.

Lesende Verifikation bei beauftragter Serverprüfung:
`ssh -o BatchMode=yes -o StrictHostKeyChecking=yes plugin-test "pwd"`.
Erst danach konkrete Zielpfade lesend prüfen. Keine automatische Schreibprobe.
Der direkte SSH-Port 22 der Web-Domain ist kein dokumentierter Deploymentweg.

WordPress-Admin-Zugangsdaten für die Live-Site sind hier nicht hinterlegt.
Vorhandener SSH-Zugang bedeutet weder WP-Admin-Login noch Freigabe zu Änderungen.

Der zusätzliche SSH-Alias `vereinsring-netcup` gehört zum separaten
Vereinsring-Projekt. Seine Betriebsdetails sind bewusst nicht Teil dieser
ChurchTools-Vorgabe. Nicht für ChurchTools-Deployments verwenden.
Das frühere Profil `C:\Users\KasseFeg\.ssh` ist keine reguläre Arbeitsquelle;
keine erneuten Schlüsselkopien oder Berechtigungsänderungen ohne Auftrag.

## 6. Sichere Tests und Abnahme

### Vor jeder Änderung

Im richtigen Repository `git status --short`, `git branch --show-current`,
`git remote -v` prüfen. Fehlende Tools/Permissions melden, keine Security-
Kontrollen umgehen. Shell-Syntax beachten: Bash und PowerShell nicht mischen.
Windows-Pfade mit Leerzeichen quoten; PHP-Strings mit Backslashes können
Escape-Sequenzen erzeugen. Keine sensiblen Konfigurationsdateien zum Debuggen dumpen.

### Lokale Verifikation

- PHP: `php -l <geänderte-Datei.php>`; bei breiter Änderung alle betroffenen
  PHP-Dateien mit passender Projekt-/CI-Prüfung abdecken.
- JavaScript: `node --check assets/js/churchtools-suite-admin.js`.
- Inline-JS: erzeugte Ausgabe mit korrekt ausgewerteten/ersetzten PHP-Ausdrücken
  prüfen; PHP-Lint allein erkennt JavaScript-Syntaxfehler nicht.
- Admin: autorisierte Browsersitzung verwenden. Network/Console prüfen:
  `churchtools-suite-admin.js` muss tatsächlich geladen und initialisiert sein.
- API-Test: `admin.php?page=churchtools-suite&tab=settings&subtab=api`,
  Button `cts-test-connection`, Action `cts_test_connection`.
- Kalender: `admin.php?page=churchtools-suite&tab=settings&subtab=calendars`,
  Button `cts-sync-calendars-btn`, Action `cts_sync_calendars`.
- Diese Aktionen können externe ChurchTools-Zugänge benutzen bzw. Daten ändern.
  Vor dem Klicken sichere Testinstanz und Freigabe bestätigen, keine produktive
  Verbindung allein aufgrund einer lokalen URL als ungefährlich ansehen.
- AJAX-Nonce/Capability prüfen; keine Requests mit erfundenen oder offengelegten
  Sessions senden. Sanitierte Fehlermeldung statt kompletter API-Antwort teilen.
- HTTP 302 zum Login bestätigt nur Erreichbarkeit/Authentifizierungspflicht,
  nicht funktionierende Admin-Buttons. HTTP 200 einer Datei beweist kein Enqueue.
- JQMIGRATE-Info und Extension-Fehler nicht mit Plugin-Syntaxfehlern gleichsetzen.

WP-CLI war bei früherer Prüfung nicht im PATH. Nicht als installiert voraussetzen.
Kein eigener temporärer Webroot-Diagnoseendpunkt mit Admin-Rechten.
Eine sichere Test-ChurchTools-Instanz und deren Credentials sind nicht dokumentiert.

## 7. Zentraler Werkzeugkasten, Builds und Deployment

### Bevorzugter Einstieg für Agenten

Zentrale Steuerung: `scripts/cts-tools.ps1` im Hauptplugin-Repository.
Kein weiteres Tool-Verzeichnis auf einem privaten Laufwerk erforderlich.
Der Einstieg zentralisiert Plugin-Zuordnung, Inventar, Syntaxprüfungen und
Build-Aufrufe. Er ersetzt nicht blind unterschiedliche Legacy-Implementierungen.
Die bisherigen Dateipfade bleiben erhalten, damit bestehende Aufrufer und
separat ausgecheckte Addon-Repositories nicht brechen. Nicht parallel weitere
Kopien derselben Werkzeuge anlegen.

Alle folgenden Aufrufe aus dem Hauptplugin-Root, in PowerShell:

```powershell
npm run tools:inventory
npm run tools:syntax

.\scripts\cts-tools.ps1 -Task Inventory -DemoRoot "C:\laragon\www\demo-chrurchtools-suite\wp-content\plugins\churchtools-suite-demo"
.\scripts\cts-tools.ps1 -Task Syntax -Plugin elementor
.\scripts\cts-tools.ps1 -Task Syntax -Plugin posts-sync
.\scripts\cts-tools.ps1 -Task Syntax -Plugin presentations
.\scripts\cts-tools.ps1 -Task Syntax -Plugin demo -DemoRoot "C:\laragon\www\demo-chrurchtools-suite\wp-content\plugins\churchtools-suite-demo"
.\scripts\cts-tools.ps1 -Task ReleaseCheck
```

- Ohne Parameter läuft ausschließlich Inventory, ohne Netzwerkzugriffe.
- main und die drei Addons werden relativ zum Hauptrepo aufgelöst, nicht anhand
  des aktuellen Shell-Verzeichnisses. Die Demo liegt in einer anderen WP-Site:
  ihren Plugin-Pfad explizit per DemoRoot angeben; keinen vermeintlichen
  Geschwisterordner oder eine Live-Quelle als Ersatz verwenden.
- Syntax parst PowerShell-Dateien und prüft PHP mit php -l sowie JavaScript mit
  node --check. Git-, node_modules-, vendor-, dist- und Reparse-Verzeichnisse
  werden ausgelassen. Es wird kein PHP ausgeführt und keine WordPress-Sitzung
  erzeugt. Das ist kein Browser-/Integrationstest und keine Inline-JS-Prüfung.
- Syntax stoppt mit Fehlercode bei einem Fehler; fehlende Tools sind kein
  erfolgreicher Test. Benötigt lokal PHP/Node im PATH, installiert nichts nach.
- ReleaseCheck ruft den bestehenden check-release.ps1 in einem separaten
  PowerShell-Prozess auf und reicht dessen Fehlerstatus weiter. Dieser prüft
  Hauptplugin und drei Addons, nicht die Demo. Optional ZipDir für existierende
  ZIP-Verzeichnisse. Warnungen und Fehler des alten Checkers unterscheiden.

### Lokale Builds: Vorschau vor Schreibzugriff

```powershell
.\scripts\cts-tools.ps1 -Task Build -Plugin main -Version <Header-Version> -WhatIf
```

`<Header-Version>` vor Ausführung durch die tatsächlich geprüfte Nummer ersetzen.
WhatIf prüft Pfad/Version und zeigt den geplanten Aufruf, startet aber keinen
Builder. Für einen ausdrücklich freigegebenen Build statt WhatIf
`-AllowLocalWrites` verwenden; `-Confirm` kann zusätzlich bestätigen lassen.
Ohne Freigabeschalter verweigert Build die Ausführung. Der Schalter ersetzt
keine Nutzerfreigabe für das Verschieben/Entfernen bereits vorhandener Dateien.

- Versionsparameter muss dem Plugin-Header entsprechen. Das ersetzt nicht
  den späteren Abgleich mit Konstante, Git-Tag und ZIP-Inhalt.
- main, elementor, posts-sync und presentations verwenden zentral die
  create-wp-zip.ps1-Implementierung des Hauptrepos; die alternative Elementor-
  Kopie wird über diesen Einstieg nicht verwendet.
- demo verwendet nach expliziter Pfadangabe ihren bisherigen eigenen Builder:
  andere Ausschlussregeln; noch keine vereinheitlichte Paketlogik.
- Builder können C:\privat beschreiben, ZIPs archivieren und bestehende
  feste TEMP-Buildordner löschen. Keine parallelen Builds: bestehende Builder
  teilen sich teilweise einen temporären ZIP-Namen.
- Keine beliebigen Zusatzargumente, kein Release-/Deploy-Unterbefehl und kein
  automatisches SSH, gh, Commit oder Push im zentralen Einstieg.

### Werkzeug-Inventar und Nebenwirkungen

| Werkzeug | Ort / Aufrufer | Zweck und Einstufung |
|---|---|---|
| cts-tools.ps1 | Hauptrepo/scripts; npm tools, tools:inventory, tools:syntax | Zentraler sicherer Einstieg; Standard nur Inventar |
| check-release.ps1 | Hauptrepo/scripts; zentraler ReleaseCheck, npm release:check | Lesende Versions-/Git-/Tag-/optionale ZIP-Prüfung; vier Plugins |
| create-wp-zip.ps1 | Hauptrepo/scripts; zentraler Build, build-wp-zips, auto-create-releases | Gemeinsamer Builder für Hauptplugin/drei Addons; lokale Schreib-/Archiv-/Löschoperationen |
| build-wp-zips.ps1 | Hauptrepo/scripts; npm zip:build/zip:release | Baut vier ZIPs; -Release startet zusätzlich Veröffentlichungslogik |
| auto-create-releases.ps1 | Hauptrepo/scripts; release-and-deploy-github | Baut ZIPs und veröffentlicht über gh; kein lesendes Hilfstool |
| release-and-deploy-github.ps1 | Hauptrepo/scripts; npm release:github | Kann git add -A, Commit, Push und Release ausführen; kein allgemeiner Diagnoseschritt |
| init-git-repo.ps1 | Hauptrepo/scripts; npm git:init, optional Release-Skript | Kann klonen, Repo/Remote anlegen, alles stagen und committen |
| wp-env-setup.ps1 | Hauptrepo/scripts | Kann npm installieren, Docker/wp-env stoppen/starten und alte Logdatei entfernen; Laragon-unabhängige Umgebung |
| deploy-scp.ps1 | Hauptrepo/scripts | LIVE und destruktiv: löscht zuerst remote Dateien, lädt anschließend hoch und setzt Rechte |
| create-wp-zip.ps1 | Elementor-Repo/scripts | Alternative Legacy-Paketierung, über zentralen Build nicht benutzt; vorerst aus Kompatibilitätsgründen erhalten |
| deploy-scp.ps1 | Elementor-Repo/scripts | LIVE und destruktiv; nicht durch den zentralen Einstieg aufrufbar |
| create-wp-zip.ps1 | Demo-Repo/scripts | Demo-spezifische Paketierung; zentrale Steuerung verlangt DemoRoot |
| deploy-scp.ps1 | Demo-Repo/scripts | LIVE und destruktiv; nicht durch den zentralen Einstieg aufrufbar |

In den geprüften Posts-Sync-/Presentations-Checkouts wurden keine eigenen
scripts-Verzeichnisse inventarisiert; sie werden aus dem Hauptrepo gebaut.
Im lokalen Demo-Theme wurden keine ps1/sh/bat/cmd/py-Werkzeuge gefunden.
Historische PHP-Reparaturdateien/Archive sind keine freigegebenen Werkzeuge.
Keine Ad-hoc-Admin-Skripte in Webroots zurückkopieren. Private TEMP-Debugskripte
und Admin-Cookie-Experimente aus alten Sitzungen nicht als Toolbestand übernehmen.

**Wichtige Grenze der Zentralisierung:** Physisches Verschieben aller Skripte,
Entfernen der Legacy-Kopien oder Vereinheitlichen ihrer Ausschlussregeln erfolgt
nicht ungeprüft. Alte Skripte nutzen PSScriptRoot und gegenseitige Aufrufe; eine
Verschiebung ohne Anpassung würde Quellpfade, npm-Aufrufe und Releases brechen.
Der zentrale Einstieg ist künftig die erste Anlaufstelle. Die unterschiedliche
Release-/Deploymentlogik ist inventarisiert, aber nicht als sicherer Ein-Klick-
Produktivprozess freigegeben. Insbesondere verwendet auto-create-releases ein
festes GitHub-Ziel; ein Parameter im übergeordneten Skript garantiert nicht,
dass alle Unteraufrufe dieses Ziel übernehmen.

### Verifikation bei Einführung des zentralen Einstiegs

- Inventory mit allen fünf Checkouts und npm tools:inventory erfolgreich.
- Syntax: Hauptplugin 84 PHP / 3 JS / 9 PowerShell, Elementor 4 / 1 / 2,
  Posts-Sync 7 / 2 / 0, Presentations 4 / 1 / 0, Demo 42 / 2 / 2 bestanden.
  Dateizahlen gelten nur für diese Prüfung und können später abweichen.
- ReleaseCheck: 0 Fehler, 5 Warnungen (lokale Änderungen und fehlende lokale
  Tags). Keine Aussage über vorhandene entfernte GitHub-Tags, kein Fetch erfolgt.
- Build-WhatIf geprüft. Fehlende Schreibfreigabe, Versionsabweichung und fehlender
  Demo-Pfad wurden erwartungsgemäß zurückgewiesen, ohne Builder zu starten.
- UTF-8-BOM für release-and-deploy-github.ps1 und wp-env-setup.ps1 ergänzt,
  nachdem Windows PowerShell 5.1 Parsefehler gemeldet hatte. Keine Änderung an
  deren Release-/Setup-Verhalten; nur Syntax geprüft, nicht ausgeführt.
- Keine echten ZIP-Builds, Publikationen, Remote-Löschungen, Deployments oder
  WordPress-Integrationstests im Rahmen dieser Zentralisierung ausgeführt.

### Bisherige Kommandos (Kompatibilität, keine Ausführungsfreigabe)

In package.json bestätigte Kommandos (vor Ausführung Skripte lesen):

| Kommando | Verhalten / Risiko |
|---|---|
| `npm run zip:build` | Ruft scripts/build-wp-zips.ps1 auf; baut auch Addons, arbeitet mit Geschwisterordnern und C:\privat; kann alte ZIPs archivieren |
| `npm run release:check` | Ruft scripts/check-release.ps1 auf; Prüfumfang/Parameter vorab prüfen |
| `npm run zip:release` | Build mit -Release; kann Git-/GitHub-Seiteneffekte auslösen, kein bloßer Test |
| `npm run release:github` | scripts/release-and-deploy-github.ps1 mit -AutoVersion -InitRepo; nur explizit beauftragt |

Einzelbuild historisch:
`powershell -NoProfile -ExecutionPolicy Bypass -File scripts/create-wp-zip.ps1 -Plugin main -Version <verifizierte-Version>`.
Ausführung erst nach Prüfung von Ausgabe-/Temp-Pfaden und vorhandenen Dateien.
Windows PowerShell 5.1 und UTF-8-Encoding beachten; frühere Build-Probleme
betrafen BOM und gesperrte Alt-ZIPs. Keine fremden ZIPs löschen oder ACLs ändern.

Release-Abnahme: Plugin-Header/Konstante/Tag/ZIP-Version abgleichen,
ZIP-Wurzel und enthaltenen Fix prüfen, saubere und absichtlich ausgewählte
Dateien committen; nicht unbesehen git add -A verwenden. Tests vor Release.
Keine bestehenden Tags/Assets überschreiben oder Release-Hooks umgehen.

Updater-Referenzen:
- includes/class-churchtools-suite-auto-updater.php.
- includes/class-churchtools-suite-update-checker.php.
- GitHub-Releases des Hauptrepos, teils Addon-Assets dort und separate
  Installations-/Updatepfade zu den Addon-Repos. Pro Bedienweg prüfen;
  nicht annehmen, ein einziges Release decke automatisch alle Wege ab.
- Historischer Fallback: `https://plugin.feg-aschaffenburg.de/download`.
  Versionierte ZIPs plus `churchtools-suite.zip`; Metadaten-Erkennung separat testen.
- Historisch zuletzt im Gespräch veröffentlicht: Hauptplugin v1.3.0.17.
  Aktuellen Release- und Asset-Stand ausschließlich live mit gh bestätigen.

`deploy-scp.ps1` hat historisch `plugin-test` und
`web/wp-content/plugins/churchtools-suite` als Ziel verwendet: LIVE.
SCP-Uploads nach `web/download/` und Überschreiben von `churchtools-suite.zip`
sind ebenfalls produktive Schreiboperationen, kein Test. Nur nach konkretem
Auftrag, Zielprüfung und Sicherung. Nach Veröffentlichung Download-Inhalt,
Größe/Checksumme und Update aus einer alten Testinstallation prüfen.

## 8. Bekannte historische Fallstricke und offene Punkte

- Fehlende JS-Dependency: Admin-Script hing von nicht als Script registriertem
  churchtools-suite-public ab. WordPress gab das Admin-Script nicht aus.
- Kalender-Inline-JS hatte zusätzlich eine fehlende catch-Klammer. Beide
  Fehler getrennt betrachten; keine pauschalen Funktionszusagen aus Syntaxchecks.
- Demo-Repo-Historie wurde früher zusammengeführt; alte Anweisungen zum
  unrelated-histories-Merge oder Löschen eines Clone-Rests nicht wiederholen.
- Alte Webroot-Backups und Reparaturskripte wurden früher bereinigt. Nicht aus
  früheren Listen auf heutige Existenz schließen oder erneut blind löschen.
- Ein historischer DB-Dump plugin-feg-db-dump.sql auf web2738 war eine offene
  Aufbewahrungsfrage. Weder aktuellen Bestand noch Löschfreigabe annehmen.
- Oikode-Org wurde vom Nutzer angelegt und per API bestätigt. Demo-Theme-Repo,
  Oikode-Domain, SCSS-Build und zentrale Design-Auslieferung bleiben geplant;
  diese Dokumentation richtet keine Infrastruktur ein.
- Alte Z:-Pfade sind obsolet. Keine nicht verifizierten UNC-/VR-Pfade als
  ChurchTools-Ziel einsetzen.

## 9. Übergabe an den nächsten Agenten

Dem Agenten diese Datei zusammen mit dem konkreten Auftrag übergeben.
Sie ist eine Projektvorgabe, keine automatisch geladene Agentenkonfiguration.

Vor Arbeitsbeginn kurz festhalten: Zielumgebung, verifiziertes Repository,
Branch/Arbeitsbaum, geplante Seiteneffekte, Tests und nötige Freigaben.
Bei Abschluss: geänderte Dateien, ausgeführte Tests, verbleibende Unsicherheit
sowie Status von Commit/Push/Release/Deployment ausdrücklich nennen.
Neue Erkenntnisse hier aktualisieren, ohne Secrets oder ungeprüfte historische
Aussagen als aktuelle Fakten zu übernehmen.
