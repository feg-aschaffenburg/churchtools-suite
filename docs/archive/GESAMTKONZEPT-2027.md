# Gesamtkonzept 2027 — ChurchTools / Oikode und gemeinsames Design

Betriebliche Agenten-Vorgabe mit Zugängen, lokalen Pfaden, Test-/Live-Umgebungen
und Sicherheitsregeln: [GITHUB-UND-ZUGAENGE.md](GITHUB-UND-ZUGAENGE.md).
Zugangsdaten und aktuelle Betriebsprüfungen nicht in diesem Konzept duplizieren.

## 1. Status und verbindliche Entscheidungen

Dieses Dokument ersetzt PLUGIN-ÖKOSYSTEM-MIGRATION.md, STYLE-KONZEPT.md
und ENTWICKLER-LABEL-CARACODE.md. Es konsolidiert deren Entscheidungen,
Designreferenz und Ideen. Die vorherigen Fassungen bleiben in Git nachvollziehbar.

**Nur Planung und Ideensammlung. Umsetzung frühestens 2027 und erst nach
separater Freigabe.** Keine Registrierungen, Transfers oder Code-Umstellungen
aufgrund dieses Dokuments. Angaben zu vorhandenen Versionen und Infrastruktur
sind historischer Planungsstand, keine aktuelle Verifikation.

| Thema | Festlegung |
|---|---|
| Familie | **Veraltet (Stand 26.11.2026):** Oikode ist jetzt Dachmarke für alle eigenen Plugins inkl. Vereinsring-Bestand; siehe Abschnitt 10 |
| Gemeinsam | Nur Design-Quelle: Tokens, CSS-Komponenten, visuelle Muster |
| Getrennt | PHP, Geschäftslogik, Daten, Updater, JS-Anwendungslogik, Rechte, Releases und Betriebszugänge |
| CSS | ChurchTools `cts-`, Vereinsring `vr-`; kein gemeinsames `pds-` notwendig |
| Lizenz | Bestehende GPLv2-Angaben erhalten; vorhandenes `or later` nicht entfernen |
| GPLv3 | Späterer Prüfpunkt, kein beschlossener Lizenzwechsel |
| Bestandsschutz | Slugs, Textdomains, Optionen, Tabellen, Shortcodes und öffentliche Schnittstellen stabil halten |
| Label | **Aktualisiert:** Oikode ist Dachmarke für alle eigenen Plugins von Kai Naumann (vorher: ChurchTools-Label) |
| GitHub-Ziel | Organisation [Oikode](https://github.com/Oikode) angelegt; CLI-Login naumannkai72 und aktive Owner-Mitgliedschaft per API bestätigt |
| Öffentlicher Auftritt | https://oikode.github.io/ aktiv; separates Repository Oikode/Oikode.github.io, main / Root, HTTPS |
| Domain | oikode.de laut Nutzer registriert; FEG-Webspace web3044. Hauptauftritt inzwischen statisch geplant; WordPress-Demo getrennt. Betriebsstatus siehe Zugangsdatei. |

**Ausrichtung des Projektauftritts (teilweise veraltet, siehe Abschnitt 10):**
Die Oikode-Startseite wird allgemeiner als Einstieg in Idee, Projekte,
Dokumentation und Demo gestaltet. ChurchTools bleibt eine Produktlinie;
VR wird inzwischen ebenfalls unter Oikode geführt (Entscheidung 26.11.2026).
Öffentliche Formulierungen: digitale Bausteine, Erweiterungen und Projekte
statt „Software“.
Aktuelle Architekturentscheidung: Hauptauftritt und öffentliche Dokumentation
statisch, interaktive Demo auf einer getrennten WordPress-Installation mit eigener
Datenbank. Allgemeine Oikode-Seiten bleiben pluginunabhängig; Plugins erhalten
eigene Menüpunkte und Unterseiten. Demo-Link vorerst
https://plugin.feg-aschaffenburg.de/.

Lokaler Dokumentationsstand unter `C:\laragon\www\oikode-pages`: zwischenzeitlich
19 Seiten für die ChurchTools-Familie (Suite + drei Addons) plus allgemeine
Oikode-Seiten, Impressum und Datenschutz; auf oikode.de deployed. Inhalte in
Markdown, zentrale Plugin-/Seitenregistrierung in site.json, gemeinsames
Template. `npm run check` prüft Build und Navigation; `npm run preview`
startet die lokale Vorschau. Alle Entwicklungsarbeit lokal in Laragon.
Siehe Abschnitt 10 für die erweiterte Produktstrategie über ChurchTools
hinaus.

**Oikode als Dachmarke für alle eigenen Plugins (Stand 26.11.2026):** Der Nutzer
definiert Oikode als gemeinsames Label für **alle** seine WordPress-Plugins –
unabhängig von den bisherigen Organisationen (FEG, Vereinsring). Alle werden als
**private Projekte von Kai Naumann unter Oikode** geführt; Namensgebung,
Ownership und Repository-Zuordnung werden entsprechend umgebaut. ChurchTools
und Vereinsring bleiben als fachliche Herkunft erkennbar, sind aber keine
separaten Marken mehr.

Produktfamilien (Planungsstand):

| Familie | Produkte | Herkunft |
|---|---|---|
| ChurchTools | Suite (Core) + Addons (Elementor, Posts Sync, Presentations) | bisher `churchtools-suite*` unter feg-aschaffenburg |
| Forms | Forms-Plugin (vr-forms-next als Basis/Kandidat) | bisher Vereinsring/FEG |
| Newsletter | Newsletter-Plugin | noch zu inventarisieren |
| Veranstaltungsmanager | Veranstaltungs-/Event-Manager | noch zu inventarisieren |

Details und Umsetzungsphasen siehe [Abschnitt 10](#10-oikode-als-dachmarke-für-alle-eigenen-plugins).
Die bisherigen festgelegten Produktgrenzen unter dem alten Oikode-Label
bleiben bis zu ihrer ausdrücklichen Ablösung historisch relevant.

**Domain-Stand (Stand 07.11.2026, Details in GITHUB-UND-ZUGAENGE.md):**
oikode.de zeigt auf den FEG-Webspace web3044; DNS wird über FEG-Nameserver
(ns1–ns4.feg.de) verwaltet, Domainregistrierung bei netcup. Die statische
Oikode-Website (Dokumentation, ChurchTools-Familie, Impressum, Datenschutz)
ist deployed und erreichbar. Eine WordPress-Installation liegt vorbereitet
im privaten Bereich; sie ist nicht öffentlich und wird bei Bedarf als
getrennte Demo weiterverwendet. Keine DNS-/Hosting-Änderungen ohne Freigabe.

**Namensentscheidung:** Der Nutzer hat Oikode als Nachfolger des vorläufigen
Labels CaraCode gewählt. Kunstname aus griechisch *oikos* (Haus, Haushalt)
und Code; Leitidee: Software-Bausteine, die Gemeindearbeit und Systeme verbinden.
Keine wörtliche griechische Übersetzung oder technische Zuverlässigkeitsgarantie.
CaraCode wird wegen der möglichen Verwechslung mit einem bereits vorhandenen
GitHub-Account nicht weiter als Zielname verfolgt.

Am 04.11.2026 per GitHub-API bestätigt: Organisation Oikode,
aktiver CLI-Login naumannkai72 und aktive Mitgliedschaft mit API-Rolle admin
(Owner). Auf ausdrücklichen Nutzerauftrag wurde das separate öffentliche
Repository Oikode/Oikode.github.io angelegt und die statische Startseite
veröffentlicht. Workflow erfolgreich, HTML/CSS über HTTPS mit HTTP 200 geprüft.
Lokaler Checkout: `C:\laragon\www\oikode-pages`. Keine Plugin-Transfers oder
Updater-Änderungen. Die Plugin-Migration bleibt für 2027 geplant.
Bestehende öffentliche Namensnutzung, eigene Domain, rechtliche Website-Angaben
und Markenrechte separat prüfen; Veröffentlichung ist keine rechtliche Freigabe.

Oikode soll als Organisation bestehen, nicht als gemeinsam genutzter Login.
Ein Nachfolger erhält mit eigenem Account die Owner-Rolle. Für Ausfallsicherheit
einen zweiten vertrauenswürdigen Owner und eine geregelte Übergabe von Domain,
Hosting und Release-Zugängen vorsehen; niemals persönliche Passwörter weitergeben.

Die lokale Vorbereitung unter `C:\laragon\www\dev-shared\plugin-design-system`
ist ein CSS-Experiment, kein ausgerolltes oder bereits integriertes Design-System.
Eine reine Prefix-Ersetzung ersetzt keine Komponentenprüfung oder Token-Integration.

## 2. Voraussetzungen: Rechte, Identität, Veröffentlichung

- Vorstandstätigkeit und erklärte Bereitschaft zur Freigabe sind bekannt.
  Vor Veröffentlichung trotzdem Rechte, Beiträge Dritter und gegebenenfalls
  nötige Beschlüsse der Organisationen dokumentieren.
- Author-Anzeigen verändern keine Urheberrechte. Geplante ChurchTools-Angabe:
  `Oikode (Kai Naumann)`; Domain-Links erst nach bestätigter Einrichtung.
- Bestehende Lizenz je Repository und Abhängigkeit inventarisieren. Keine
  automatische Neulizenzierung. Frühere GPLv3-Vorgaben des Importdokuments
  sind durch die Entscheidung zum Beibehalten der GPLv2-Lizenzierung ersetzt.
- GPL-Gewährleistungs-/Haftungshinweise erhalten. Ein AS-IS-Satz ist kein
  vollständiger Haftungsausschluss; zwingendes Recht bleibt unberührt.
  Vor öffentlichem Start juristische Prüfung von Hinweisen, Anbieterangaben,
  Datenschutz und konkreter privater Bereitstellung vorsehen.
- Keine pauschale Zusage, dass kostenlos, privat oder GPL jede Haftung ausschließt.
- Fremdcode, Bilder, Icons, Fonts und Markenverwendung prüfen; keine Secrets
  oder personenbezogenen Echtdaten in öffentlichen Repositories oder Demos.
- WordPress.org ist optional. GPLv3 ist nicht grundsätzlich ausgeschlossen;
  GPL-Kompatibilität und die dann geltenden Richtlinien sind zu prüfen.

## 3. Repositories und Produktumfang

Historischer ChurchTools-Bestand:

| Repository unter feg-aschaffenburg | Historische Version |
|---|---|
| churchtools-suite | 1.3.0.17 |
| churchtools-suite-elementor | 1.0.0.4 |
| churchtools-suite-posts-sync | 0.2.0.4 |
| churchtools-suite-presentations | 0.1.4 |
| churchtools-suite-demos | 1.1.4.3 |

**Veraltet durch Abschnitt 10 (26.11.2026):** Nicht nur ChurchTools-, sondern
alle eigenen Repositories – einschließlich Vereinsring-Bestand – gehen unter
die Oikode-Organisation als private Projekte von Kai Naumann. Die unten
stehenden ChurchTools-Angaben bleiben als Inventargrundlage relevant.
Das Theme `cts-demo-theme` ist ein Kandidat für ein eigenes ChurchTools-Repo.
CT Shirt Manager ist nur eine Idee aus dem Importdokument, kein bestätigtes
neues Produkt. Plugin-Inventar vor Beginn erneut prüfen.

Die gemeinsame Design-Quelle erhält laut bestätigter Planung ein eigenes
Repository unter Oikode. Kein gemeinsames PHP-Core-Repository oder
familienübergreifendes JS-Framework daraus ableiten.

## 4. Hosting und Updatefähigkeit

### Rollen der Dienste

- Landingpage/Dokumentation: statisch, optional statischer Generator aus Markdown.
- WordPress-Demo: getrennte echte WordPress-Installation mit synthetischen Daten,
  ohne Produktivzugänge, produktiven Mailversand oder produktive Sync-Aktionen.
- Downloads: statische ZIPs und bei Bedarf geprüfte Metadaten.
- GitHub Releases: primärer Release-Kanal nach Prüfung des bestehenden Updaters.
- Unabhängiger Download-Fallback: erhalten, bis ein Ersatz nachweislich funktioniert.

GitHub Pages ist eine Option für Landingpage/Doku, nicht für WordPress/PHP.
Eine 404.html ist kein Update-Fallback. Ein Download von GitHub Releases und
GitHub Pages sind auch keine vollständig unabhängigen Ausfallwege.
Pages-Dateigrößen, Nutzungsbedingungen und Hosting-Limits vor Auswahl prüfen.

Privates Hosting-/Registrar-Konto getrennt von Vereinsring-Buchhaltung planen.
Das importierte Paket nennt netcup; Anbieter und Tarif bleiben zu bestätigen.
Bei Pages: Domain zuerst verifizieren, DNS nach aktueller Anbieterdokumentation
setzen, TLS prüfen; bei Aufgabe DNS bereinigen, um Domainübernahmen vorzubeugen.
Der Pages-Repositoryname richtet sich nach dem tatsächlich gewählten Org-Namen.

### Transfer- und Update-Checkliste

1. Bestand sichern: Releases, Assets, Tags, Rechte, Workflows und Update-URLs
   inventarisieren; Testinstallation mit einer alten Plugin-Version vorbereiten.
2. Neue Adressen und Übergangsrelease vorab vorbereiten; keinen Produktivwechsel
   vornehmen, bevor Download- und Metadatenwege getestet sind.
3. Transfer durchführen, nicht durch ein leeres neues Repo oder einen Fork ersetzen.
   Transfer-Voraussetzungen und übernommenen Repository-Inhalt kontrollieren.
4. Alte und neue Web-, API- und Asset-URLs mit tatsächlichen GET-Anfragen und
   Redirect-Verfolgung prüfen. Nicht allein auf einen bestimmten Statuscode bauen.
5. GitHub stellt beim Transfer Weiterleitungen bereit; deren Funktion ist pro
   Updater zu testen, keine Garantie für alle Authentifizierungs-/API-Konstellationen.
6. Alten Repository-Pfad nicht wiederverwenden: dies kann die Weiterleitung aufheben.
7. Repo-Zuordnungen, Updater, Release-Automation, Tokens und lokale Remotes anpassen.
8. Versioniertes Übergangsrelease veröffentlichen. Slug, Plugin-Hauptdatei und
   ZIP-Wurzel beibehalten; Addon-Assets und Versionsauswahl ebenfalls prüfen.
9. Update von alter Version bis zur neuen Version testen: Erkennung, Download,
   Installation, Aktivierung und Folge-Update. Caches/Transients berücksichtigen.
10. Unabhängigen Fallback separat testen. Alte Domain während einer ausdrücklich
    festgelegten Übergangszeit erhalten; Rollback und Datenkompatibilität prüfen.

Ein statisches ZIP allein garantiert noch keine neue Versions-Erkennung.
Prüfen, wie der vorhandene Updater bei Ausfall der GitHub-Metadaten eine neue
Version entdeckt. `latest/download` benötigt exakte Asset-Namen; versionierte
ZIP-Namen nicht durch eine erfundene stabile Download-URL ersetzen.

## 5. Gemeinsames Style-Konzept

### Architektur und Grenzen

ChurchTools ist die visuelle Referenz, nicht automatisch die technische
Bibliothek. Gemeinsame Quelle beim Build in getrennte CSS-Ausgaben überführen:
`cts-` und `vr-`, einschließlich Custom Properties und Keyframe-Namen.
Plugin-spezifische Ergänzungen bleiben im jeweiligen Plugin. Keine CDN-Pflicht,
kein Design-Core-Plugin, keine zentrale Laufzeit-Abhängigkeit.

- Komponenten unter eigenem Wrapper scopen; keine globalen Theme-/Admin-Resets.
- Klassen flach und komponentenbezogen: card, card-header/body/footer,
  button-primary/secondary, badge-success, tabs/sub-tabs.
- Zustände ebenfalls im Komponenten-Scope: active, loading, disabled, aria-busy.
- Admin-Assets nur auf eigenen Screens; Frontend-Assets nach zuverlässig
  getesteter Verwendung. Script- und Style-Handles getrennt betrachten.
- Nur tatsächlich registrierte Script-Abhängigkeiten verwenden.
- Geteilte kleine Basis-CSS statt gesamter Event-View-CSS im Admin.
- Inline-Werte nur für nötige dynamische Daten; sonst Stylesheets.
- Tokens am Family-/Komponenten-Wrapper statt unkontrolliert globalem :root.
- Gleichzeitige Installation unterschiedlicher Family und Style-Versionen testen.

### SCSS als gemeinsame Design-Quelle

Als Planung für 2027 aufgenommen: gemeinsame Styles in SCSS (Sass) pflegen
und beim Build zu normalem CSS kompilieren. Keine Umsetzung oder Installation
von Build-Abhängigkeiten im Rahmen dieser Dokumentationsänderung.

- Gemeinsame Module für Design-Tokens und tatsächlich wiederverwendbare
  Komponenten; moderne Sass-Module mit `@use` und `@forward` vorsehen.
- Getrennte Einstiegspunkte für ChurchTools und Vereinsring sowie Admin und
  Frontend. Komponenten über parametrisierte Mixins mit `cts-` bzw. `vr-`
  ausgeben; kein pauschales Suchen-und-Ersetzen fertiger Stylesheets.
- Prefixe auch bei Custom Properties und Keyframe-Namen berücksichtigen.
  Family-spezifische Komponenten und Branding bleiben separat.
- Sass-Variablen für Build-Konfiguration; CSS-Custom-Properties für zur Laufzeit
  anpassbare Werte wie Kalenderfarben und thembare Komponenten verwenden.
- Verschachtelung flach halten, Spezifität begrenzen und nur benötigte Module
  ausgeben; nicht die gesamte ChurchTools-View-Sammlung in jedes Plugin kopieren.
- Fertige CSS-Dateien in die Plugin-ZIPs aufnehmen. WordPress-Server und
  Endnutzer benötigen weder Sass noch Node.js; Plugins bleiben unabhängig.
- Später Compiler-Version und Build-Abhängigkeiten fixieren, Lockfile pflegen
  und reproduzierbare Builds prüfen. Lokale Entwicklung mit Watch-Modus,
  Release-Ausgaben optional minimiert; Debug-/Source-Map-Strategie festlegen.
- Abnahme: getrennte Prefixe, keine unbeabsichtigten globalen Regeln, visuelle
  Regressionen und gleichzeitiger Betrieb beider Family auch mit verschiedenen
  Design-Versionen. Vorhandene CSS-Prototypen sind nur Ausgangsmaterial.

### Einführung und Pflege des Design-Systems

Die folgenden Vorschläge sind in die Planung 2027 aufgenommen. Sie sind keine
Freigabe zur technischen Umsetzung und erweitern die gemeinsame Basis nicht
um Geschäftslogik oder familienübergreifende PHP-/JS-Bibliotheken.

1. **Komponenten-Katalog:** Eine lokale Vorschauseite für Buttons, Cards,
   Formulare, Tabellen und Navigation planen. Normal-, Hover-, Fokus-, Disabled-,
   Lade-, Fehler- und Leerzustände mit synthetischen Beispieldaten zeigen.
   Der visuelle Katalog soll ohne vollständige Plugin-Installation beurteilbar
   sein; echte WordPress-Integration und Verhalten zusätzlich separat testen.
2. **Komponenten-Matrix:** Vor der SCSS-Extraktion jedes Element als gemeinsam,
   ChurchTools-spezifisch oder VR-spezifisch einordnen. Gemeinsame Kandidaten
   sind beispielsweise Button, Card und Badge; Kalenderlogik und fachliche
   Event-Ansichten bleiben ChurchTools-spezifisch. Bei Listen nur passende
   visuelle Teile teilen, nicht automatisch Datenmodell oder Interaktionslogik.
3. **Design-Version je Plugin:** Verwendete Design-System-Version im Build
   nachvollziehbar festhalten. Styles erst nach Prüfung mit einem eigenen
   Plugin-Release übernehmen, nicht automatisch zur Laufzeit aktualisieren.
   Unterschiedliche enthaltene Design-Versionen müssen gleichzeitig funktionieren.
4. **Kompatibilität für Nutzeranpassungen:** Unterstützte CSS-Klassen und
   Custom Properties als stabile Anpassungsschnittstelle dokumentieren und von
   internen Selektoren unterscheiden. Vor Änderungen vorhandenes Custom-CSS
   prüfen; notwendige Brüche ankündigen und einen Migrationsweg beschreiben.
5. **Pilot statt Vollumbau:** Mit einer kleinen Einstellungsseite aus Cards,
   Formular, Buttons und Ergebnisanzeige beginnen. Unabhängig je eine
   ChurchTools- und VR-Seite testen, einschließlich Tastatur, schmaler Ansicht,
   Theme-/Admin-Verträglichkeit und gemeinsamem Betrieb. Größere Listen und
   Templates erst nach erfolgreicher Abnahme schrittweise übernehmen.

**Priorität:** Komponenten-Matrix und Vorschaukatalog vor dem breiten
SCSS-Umbau planen. Sass unterstützt Wiederverwendung, entscheidet aber nicht,
welche Komponenten fachlich sinnvoll gemeinsam sind.

**Vorerst keine Priorität:** Dark Mode, ein großer Theme-Editor oder ein
universelles Listen-/Formularframework. Erst bei nachgewiesenem Bedarf und
bewährter Basis erneut bewerten; keine vorsorgliche Erweiterung des Umfangs.

### Design-Tokens: ChurchTools-Referenz, keine unveränderliche Vorgabe

| Eigenschaft | Referenzwert |
|---|---|
| Primär / Hover | #2271b1 / #135e96 |
| Text / Sekundärtext | #1d2327 / #646970 |
| Rahmen / Trennlinie | #c3c4c7 / #dcdcde |
| Fläche / helle Fläche | #ffffff / #f6f7f7 |
| ChurchTools-Header | Gradient 135 Grad, #667eea bis #764ba2 |
| Erfolg Hintergrund/Text | #d4edda / #155724 |
| Information Hintergrund/Text | #d1ecf1 / #0c5460 |
| Warnung Hintergrund/Text | #fff3cd / #856404 |
| Fehler Hintergrund/Text | #f8d7da / #721c24 |
| Neutraler Badge Hintergrund/Text | #e2e3e5 / #383d41 |
| Hinweisbox | #f0f0f1, linker Akzent #72aee6 |
| Schrift | System-Stack: -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, sans-serif |
| Admin-Titel / Card-Titel | 20px normal / 14px semibold |
| Admin-Text / Badges | 13px / 12px; Frontend an Lesbarkeit und Theme anpassen |
| Card-Body / Header / Footer | 18px / 14px 18px / 12px 18px |
| Button / Tab / Subtab Padding | 6px 12px / 10px 14px / 10px 16px |
| Abschnitt / Grid-Abstand | 20px / 16–20px |
| Radien | Controls 3px; Cards 0–6px |
| Card-Schatten / Hover | 0 1px 1px rgba(0,0,0,.04) / 0 2px 4px rgba(0,0,0,.08) |
| Bewegung | gezielte Eigenschaften, etwa 150ms; reduced-motion berücksichtigen |

Historische CaraCode-Branding-Idee aus dem Import, für Oikode nicht beschlossen: Smaragd #10B981, Dunkelblau #1E293B,
Flächen #F8FAFC/#FFFFFF. Nicht ungeprüft als Button-Textkombination übernehmen;
Kontrast messen. Logo-Idee: vier gerundete Schnittstellenarme mit dezenter
Kreuzsymbolik. Bilddatei und Nutzungsrechte sind nicht bestätigt; der alte
Verweis auf watermarked_img_3725758013865451581.jpg ist kein verfügbares Asset.
Dieses Branding gilt nicht automatisch für Vereinsring.

### Menüführung

- Pro Funktionsfamilie ein nachvollziehbarer Einstieg. Addons möglichst unter
  dem Hauptplugin statt je ein Top-Level-Menü. Position nicht starr erzwingen.
- Bereiche nach Aufgaben: Übersicht, Daten, Einstellungen, Diagnose.
- Verwandte Einstellungen mit URL-basierten Tabs/Subtabs; aktive Seite sichtbar,
  Deep-Links und Browser-Zurück funktionieren. Kein tab-role ohne passende
  Tastatur- und Interaktionsimplementierung; normale Navigation ist möglich.
- Das bestehende Übersichten-Flyout ist Referenz, kein Pflichtmuster.
  Kein Hover-only-Menü: Tastatur, Fokus, Touch und Mobilansicht sicherstellen.
- Eigene Capabilities pro Plugin/Family; keine gemeinsame VR/Oikode-Rolle.

### Komponenten und Vorlagen

- Header: Titel, Beschreibung, optional Version; Hinweise davor klar sichtbar.
- Cards: Header/Body/Footer. Schatten nicht als Klicksignal für nicht klickbare
  Karten verwenden. Pro Bereich eine erkennbare Hauptaktion.
- Buttons: primär, sekundär, destruktiv; Hover, Focus, Disabled, Loading.
  Echte Buttons/Links, sichtbare Beschriftung, kein reines Farbsignal.
- Badges/Notices: Erfolg, Information, Warnung, Fehler mit Text; Status nicht
  allein durch Farbe vermitteln. Lade-, Fehler- und Leerzustände definieren.
- Formulare: sichtbare Labels, Hilfetexte, feldbezogene Fehlermeldungen,
  erforderliche Felder, Speichern/Abbrechen und Schutz ungespeicherter Änderungen.
- Filterlisten: Suche, Sortierung, aktive Filter, Zurücksetzen, Zähler,
  Pagination und Empty-State. URL-Zustand für Wiederaufruf vorsehen.
- Tabellen: semantische Überschriften und Zeilenaktionen; schmale Ansichten mit
  Scrollbereich oder gezieltem Kartenlayout. WP_List_Table nicht pauschal verwerfen.
- Wizard/Shortcode-Generator: wenige verständliche Schritte, Vorschau,
  Parameterhilfe, Kopieraktion mit Rückmeldung.
- Frontend-Layouts: klassische Liste mit Datumsbadge, Karten-Grid, kompakte
  Liste, Carousel und Countdown nur dort, wo der Inhalt es rechtfertigt.
- Wiederverwendbare visuelle Teile: Bild, Titel, Datum, Ort, Kategorie,
  Meta-Zeile, Status, leere Liste, Pagination, Tooltip, Detaildialog.
  Kalenderfarben über begrenzte Custom Properties; dynamische Werte validieren.
- Modale Dialoge: Tastaturbedienung, Fokusführung/-rückgabe, ESC, zugänglicher
  Name. Carousels ohne erzwungene Bewegung; statische Alternative vorsehen.
- Responsivität anhand des Inhalts; Grid minmax als Muster, keine starre
  Bildschirmannahme. Zoom, schmale Viewports und lange Übersetzungen testen.

### Interaktionen und Qualitätsabnahme

UI-Muster dürfen gleich aussehen; jede Family implementiert ihre eigene Logik.
AJAX mit passender Authentifizierung, Nonce und Capability für geschützte
Aktionen; Nonce allein ist keine Zugriffsberechtigung für öffentliche Endpunkte.
Strukturierte JSON-Antworten liefern; PHP-Warnings serverseitig beheben statt
JSON-Substring-Extraktion als neuen Standard einzuführen. Fehler und
Ergebnisfelder sicher rendern, keine Secrets oder Rohantworten protokollieren.
Während Requests Status und aria-busy anzeigen, Doppelaktionen verhindern,
Buttons auch bei Fehlern wieder aktivieren. Nur bei Bedarf neu laden.

Abnahme: Tastatur, sichtbarer Fokus, semantisches HTML, Statusansagen,
Kontrast nach WCAG 2.2 AA, Reduced Motion, Zoom, Touch-Ziele und
Screenreader-Stichprobe. Keine pauschale Konformitätszusage allein durch Tokens.
Icons möglichst konsistent; dekorative Icons verbergen, Funktionen beschriften.

## 6. Umsetzungsphasen ab 2027

**Veraltet:** Diese ChurchTools-zentrierte Phasenliste wurde durch die
Roadmap in 10.8 ersetzt (mehr Familien, Neubauten statt Transfer-only).
Unten bleibt sie als Historie stehen.

1. Entscheidungen unten beantworten, Rechte/Inventar prüfen, Freigabe einholen.
2. Identität und Infrastruktur einrichten: Accounts, Domain, Doku, WordPress-Demo,
   unabhängiger Downloadbereich und Sicherungs-/Wiederherstellungsplan.
3. ChurchTools-Transfer mit getesteter Update- und Rollback-Kette durchführen.
4. Kleine Design-Komponenten aus realem Bedarf extrahieren, Token-Verwendung
   verifizieren und Pilotseite in beiden Family unabhängig testen.
5. Schrittweise pro Plugin ausrollen; keine globale cts-zu-vr-Ersetzung.
6. Konsolidierungen nur innerhalb einer Family und nach Verhaltenstests prüfen.
   Nicht gleichzeitig Branding, Datenmigration und großes Refactoring releasen.

## 7. Ideen-Backlog und Konsolidierung

Alle folgenden Punkte sind Vorschläge, keine Implementierungsaufträge.
Familyübergreifend gilt ausschließlich die gemeinsame Design-Quelle.
Gemeinsame Standards bedeuten nicht gemeinsame PHP-/JS-Laufzeitbibliotheken.

| Gruppe / IDs | Ideen und Grenzen |
|---|---|
| A1–A3 | Innerhalb ChurchTools mögliche Basis für Updater/Settings/Logging, AJAX-Helper und Plugin-Boilerplate; kein VR/Oikode-Core |
| B1–B4 | WP.org evaluieren; unabhängige Update-Metadaten; Versionsschema/Changelog/Beta-Kanal; getestete WP/PHP/Elementor-Kompatibilitätsmatrix |
| C1–C4 | PHPCS mit schrittweiser Einführung; Browser-Smoke-Tests; WP-CLI-Testharness; PHPStan/Psalm |
| D1–D4 | Getrennte Doku-Hubs; Oikode-Branding; README/Schnellstart/FAQ/Changelog/Contributing/Security-Struktur; Übersetzungen/POT |
| E1–E5 | Mono-/Polyrepo nur innerhalb ChurchTools prüfen; getrenntes Staging; Feature-Flags; datensparsam ohne Telemetrie; Secrets-Verwaltung |
| F1–F3 | Issue/PR-Vorlagen; Wartungsrhythmus; realistische Deprecation-Policy statt unbesehen zwei Major-Releases |
| G1–G5 | Secret-Scanning; Security-Checks plus Review; Checksummen und separat Signaturen prüfen; Datenhaltungs-/Datenschutzdoku; eigene Rollen/Caps |
| H1–H5 | Reproduzierbare Laragon/wp-env-Umgebung; Editor-/Formatierungsregeln; Logging mit Redaktion und Aufbewahrung; bereinigter Systemreport; WP-CLI |
| I1–I4 | Zuverlässiges bedingtes Asset-Laden; Minify/Debug-Ausgaben; Cache-TTL/Invalidierung; Lazy Loading |
| J1–J4 | Bewusste Löschoption bei Uninstall, nicht unbesehen alle Nutzerdaten löschen; Settings-Export ohne Secrets; DB-Upgrades; versionierte Rollback-ZIPs und Datenkompatibilität |
| K1–K4 | Block-Komponenten nur innerhalb Family; Patterns; eigene REST-Namensräume; Block-Theme/FSE-Verträglichkeit |
| L1–L6 | Release-Automation mit begrenzten Credentials; CI-Matrix nach dann unterstützten Versionen; getrenntes Demo-/Downloadmonitoring; Entscheidungsprotokolle; Multisite-Position; Dependency-Updates/Lockfiles |

SHA256-Prüfsummen sind keine kryptografischen Signaturen. Ein automatischer
Nonce-/Capability-Scan ersetzt kein Security-Review. Ein öffentlicher Systemreport
oder Export darf keine Zugangsdaten, Personeninformationen oder internen Pfade leaken.

### M1–M12: Kandidaten statt bereits bewiesener Dubletten

Die frühere Suche nach Funktionsnamen und Dateizahlen ist nur ein Hinweis.
Gleiche Methodennamen, viele Nonce-Prüfungen oder viele Templates beweisen keine
identische Implementierung. Vor Extraktion Aufrufer, Datenvertrag und Verhalten prüfen.

| ID | Kandidat | Sinnvolle Grenze |
|---|---|---|
| M1 | Drei ChurchTools-Updater, historisch 698/253/342 Zeilen | Verhalten/Assets/Auth/Fallback vergleichen; längster Code ist nicht automatisch die beste Basis |
| M2 | Mehrfaches Addon-Repo-Mapping | Kleine ChurchTools-Registry, sofern identische Zuordnung und Lebenszyklen |
| M3 | Wiederkehrende Subtab-Gerüste | Nav-Metadaten und Layout teilen; individuelle Formulare nicht in starres Framework pressen |
| M4 | Wiederkehrende AJAX-Prüfungen | Sicherheitsgrenzen explizit erhalten; unterschiedliche Nonces/Caps nicht vereinheitlichen, nur weil Muster ähnlich sind |
| M5 | Card/Badge/Button/Notice-Markup | Visuelle CSS-Komponenten teilen; PHP-Partials nur innerhalb einer Family und bei echtem Wiederholungsnutzen |
| M6 | Historisch 46 View-/Template-Dateien | Fachlich unterschiedliche Views behalten; zuerst Datum/Meta/Badge als kleine Teile prüfen |
| M7 | Filter/Pagination/Empty-State in Listen | Gleiche Bedienung und CSS; Datenbeschaffung/Spalten fachlich getrennt; vorhandene WP-Werkzeuge evaluieren |
| M8 | Build-/Deploy-Skripte | Nicht ins Style-Repo ziehen; eigenes Betriebsprojekt nur nach separater Entscheidung innerhalb der Family |
| M9 | Debug-/Reparaturskripte | Authentifizierte Diagnose statt öffentlich erreichbarer Ad-hoc-Dateien |
| M10 | Wiederkehrende Doku-Struktur | Redaktionelle Vorlage möglich; kein zusätzlicher Generator ohne Bedarf |
| M11 | Gleichnamige Helper | Erst Semantik prüfen; Repository-delete_all nicht blind abstrahieren |
| M12 | Shortcode-Parsing | WordPress shortcode_atts und bestehende APIs nutzen; neue Abstraktion nur bei bestätigter Wiederholung |

### Inhaltliche Template-/Listenideen

- Einheitliche leere/ladende/fehlerhafte Darstellung für Listen und Karten.
- Gemeinsame visuelle Filterleiste, Meta-Zeile, Badge und Pagination.
- ChurchTools: Event-Liste, Kalender, Dienstübersicht und Berichte können Datum,
  Ort, Kalenderbadge und Detaildarstellung teilen, nicht zwingend die ganze View.
- VR: dieselben Darstellungsmuster unabhängig auf Mitglieder-, Formular- oder
  Vereinslisten anwenden; Datenmodelle nicht mit ChurchTools vermischen.
- Vergleichsansicht mit echten Beispieldaten zur Auswahl passender Templates;
  Varianten nur behalten, wenn sie unterschiedliche Nutzungssituationen bedienen.

## 8. Quick Wins: neu bewertet

Kein pauschales Zeitversprechen und keine risikofreie Automatisierung.

| Kandidat | Bewertung / Voraussetzung |
|---|---|
| Q1 Author-/URI-Metadaten | Klein nach bestätigter Identität und Rechteklärung; kein Lizenzwechsel dabei |
| Q2 Lizenzinventar | Sinnvoll früh; keine Garantie vollständigen Haftungsausschlusses |
| Q3 Requires-Header | Nur auf nachgewiesene Mindestversionen setzen, nicht raten |
| Q4 Secret-Scanning | Sinnvoll, Ergebnisse geschützt behandeln; keine Credentials im Bericht |
| Q5 PHP-Lint-CI | Gute kleine Maßnahme nach Prüfung bestehender CI und PHP-Zielversionen |
| Q6 Issue-/PR-Vorlagen | Geringes Betriebsrisiko, nur nötige Angaben abfragen |
| Q7 Rollback | Kein einfacher ZIP-Alias: Datenmigration und alte Versionen berücksichtigen |
| Q8 Entscheidungsprotokoll | Dieses zentrale Dokument genügt zunächst, keine zusätzliche Dateiflut |
| Q9 Doku/Deprecation | Kleine redaktionelle Schritte, keine unerfüllbaren Wartungszusagen |
| Q10 Dependency-Bot | Nur für vorhandene unterstützte Pakettypen und mit Review; kein Auto-Merge |
| Q11 Betriebsregeln | Zugänge, Freigaben, Backups, Wiederherstellung und Wartung dokumentieren |
| Q12 Systemreport | Eigenes getestetes Feature, kein reiner Doku-Quick-Win |

Keine pauschalen Quick Wins: Core-/Updater-Refactoring, Build-Zentralisierung,
Namespace-Migration, Uninstall-Löschlogik, Asset-Erkennung, vollständige CI-/Deploy-
Pipeline, WP.org-Veröffentlichung und automatisierte Browserabnahme.
PHPCS/PHPStan schrittweise einführen, ohne Sicherheitskontrollen abzuschalten.

## 9. Bestätigte Planungsentscheidungen und verbleibende Prüfpunkte

| ID | Thema | Vom Nutzer bestätigte Planung |
|---|---|---|
| O1 | Identität | Organisation Oikode, CLI-Login naumannkai72 und Owner-Rechte per API bestätigt. Pages-Startseite separat veröffentlicht; eigene Domain und Markenprüfung offen; CaraCode abgelöst. |
| O2 | Design-Quelle | **Veraltet:** Oikode-Design-Quelle für alle Familien; `cts-`/`vr-` bleiben Legacy-Prefixe bestehender Plugins, neue Plugins nutzen `ok-`-Schema (siehe 10.10/10.11) |
| O3 | Hostingrollen | Statische Landingpage/Doku, separate WordPress-Demo, unabhängiger statischer Download-Fallback. Anbieter später wählen. |
| O4 | Startumfang | **Veraltet:**ChurchTools (Suite + 3 Addons) plus Forms, Newsletter, Events als weitere Familien; siehe Abschnitt 10. Shirt Manager bleibt Backlog-Idee. |
| O5 | Rechtliche Voraussetzungen | Marken-/Logo-Rechte, Lizenzinventar, Anbieterangaben, Haftungshinweise und gegebenenfalls formelle Freigaben vor Veröffentlichung prüfen. Keine vollständige Haftungsfreistellung zugesagt. |

Damit sind die hier abgefragten Grundsatzentscheidungen geklärt. Organisation,
persönlicher Login und separates Pages-Repository sind inzwischen auf Nutzerauftrag
eingerichtet. Keine weiteren Infrastrukturmaßnahmen oder Plugin-Transfers ohne
separate Freigabe.

Vor Umsetzung 2027 verbleiben: Rechte an den bisherigen Plugin-Repositories und Domainentscheidung,
Hosting-/Tarifwahl, reales Plugin-/Lizenzinventar, Rechteprüfung, Logo-Original,
aktuelle DNS-/Pages-Vorgaben, unterstützte WP-/PHP-Versionen und konkrete Tests.
Diese Prüfungen sind keine bereits erledigten Freigaben.

## 10. Oikode als Dachmarke für alle eigenen Plugins

**Planungsvorschlag vom 26.11.2026; Umsetzung erst nach Freigabe.** Der Nutzer
definiert Oikode als Dachmarke für **alle** seine WordPress-Plugins, unabhängig
von den bisherigen Organisationen. Alle Projekte laufen als **private Projekte
von Kai Naumann** unter Oikode; Namensgebung, Ownership und Repository-Zuordnung
werden umgebaut. ChurchTools und Vereinsring bleiben als fachliche Herkunft
erkennbar, sind aber keine separaten Marken mehr.

### 10.1 Zielbild

- Oikode ist Dachmarke, Hersteller und Community für **alle** eigenen
  WordPress-Plugins. Jedes Produkt behält eigenen Zweck, Versionierung und
  Supportabgrenzung – aber unter dem gemeinsamen Label.
- Alle Repositories sind private Projekte von Kai Naumann unter der
  Oikode-Organisation; frühere Organisationen (FEG, Vereinsring) sind nur
  noch Herkunft, nicht mehr Owner.
- Hauptseite zeigt die Idee und die Produktfamilien ChurchTools, Forms,
  Newsletter und Veranstaltungsmanager. Jedes Plugin erhält eine eigene
  Dokumentations-/Detailseite. Demos und Downloads werden pro Plugin verknüpft.
- Gemeinsames Visuelles ist erlaubt, gemeinsame Geschäftsdaten und PHP-/JS-Core
  sind es nicht. Prefix-Regel (10.11): **Bestandscode** behält `cts-`/`vr-`,
  **Neubauten** nutzen `ok-<produkt>-*` – kein pauschales Prefix-Rewrite.
- Newsletter-Plugin und Veranstaltungsmanager sind im Produktumfang
  aufgenommen, aber noch nicht inventarisiert: Repo, Slug, Abhängigkeiten
  und Release-Kanal vor jeder Umstellung erfassen.

### 10.2 Struktur der öffentlichen Website

**Pro Projekt:** ChurchTools, Forms, Newsletter, Veranstaltungsmanager –
und je nach Inventar weitere. Pro Projekt eine Hauptseite mit Zweck,
abhängigen Plugins, Releases und Demos. Darunter eigene Dokumentations-
navigation mit Installation, Einrichtung, Konfiguration, Fehlerhilfe,
Updates. Plugins können Framework-/Core- und Addon-Rollen haben; keine
Annahme, alle Projektmodule seien eigenständige Installationen.

**Gemeinsame Website:** Oikode-Start, Konzept, Projektfamilien, Entdecke Plugins,
Demos, Downloads, FAQ und Rechtliches. Eine zugeordnete Seite pro Plugin, keine
unbegrenzte Liste unbemühter Hauptmenüpunkte. Der vorhandene statische
Generator wird um Family-/Projekt-Sammlungen erweitert, statt ChurchTools als
einzigen `families`-Eintrag festzuschreiben; später kann ein moderiertes CMS
diese Struktur übernehmen, falls redaktioneller Aufwand das rechtfertigt.
General/Oikode-Seiten und Werkzeug-Admin nicht öffentlich ausliefern. Jede Pluginseite
muss Family/Typ direkt zeigen, damit ein Abschluss auch ohne Suchlauf erkennbar ist.

**Bereits vorhanden:** oikode.de mit ChurchTools-Statik und FEG-Demo-Verweisen.
`vr-forms-next` ist nach lokalem Hauptdatei-Header **0.2.1** (Korrektur: nicht
0.6.0) und hat `vr-` CSS sowie eigenen GitHub-Updater auf
`Vereinsring-Wasserlos/vr-forms-next`. `vr-forms-v2` ist der produktive Stand
(1.5.0.4). Lokale VR-Plugins unter `C:\laragon\www\vr-wasserlos\wp-content\plugins`:
`av-newsletter` 1.0.23, `dienstplan-verwaltung` 1.1.30.1, `vereinsring-mail`
0.9.5.2, `vr-forms-next` (nur Git-Hülle lokal), `vr-forms-v2` 1.5.0.4.
Repo-/CI-Bestand und „Veranstaltungsmanager"-Zuordnung noch offen.

### 10.3 Namens- und Brand-Entscheidung

**Empfehlung (entschieden vom Nutzer 26.11.2026):** Oikode als Dachmarke; alle
Produkte erhalten Oikode-bezogene Namen und laufen als private Projekte von
Kai Naumann. Vorschlag für die konkrete Namensgebung (endgültige Namen vor
Umbenennung festlegen):

| Bisher | Vorschlag |
|---|---|
| ChurchTools Integration Suite | Oikode ChurchTools Suite (Core) |
| Elementor / Posts Sync / Presentations Addons | Oikode ChurchTools Addons (Elementor, Posts Sync, Presentations) |
| VR Forms Next | Oikode Forms |
| VR System Logs | Oikode System Logs |
| Newsletter-Plugin | Oikode Newsletter |
| Veranstaltungsmanager | Oikode Events |

Konsistentes Labeling in UI, Dokumentation, Author-Metadaten und Support.
**Korrektur (26.11.2026):** Slugs, Hauptdateien, Textdomains, Optionen,
Tabellen und Shortcodes der **Bestandsplugins bleiben unverändert**; für
**Neubauten** gilt das neue Schema `oikode-<produkt>` aus 10.11. Die
Umbenennung betrifft sichtbare Namen, Repository-Namen und Plugin-Header
in einem eigenen Branding-Release.

### 10.4 GitHub-Struktur und Repo-Migration

**Hinweis (26.11.2026):** Die Update-Bruch-Checkliste unten gilt nur für
**Bestandsplugins**, die weiterbetrieben werden. Neue Oikode-Neubauten
(starten mit eigenen Slugs) brauchen keinen Update-Pfad – aber denselben
Repo-/Release-/Updater-Vertrag für ihre eigene Update-Kette.

**Vorgeschlagene Zielstruktur:**

- `Oikode/Oikode.github.io`: gemeinsame statische Website und Dokumentation.
- Ein Repository pro installierbarem Produkt, innerhalb jeder Familie;
  alle privaten Projekte von Kai Naumann unter `Oikode/`. ChurchTools-Suite
  und Addons, Forms (Basis vr-forms-next **oder** vr-forms-v2 – offen,
  siehe 10.9), Newsletter und
  Veranstaltungsmanager erhalten je ein eigenes Repo; gemeinsame Theme-,
  Sync- und Framework-Module erst nach Installationsvertrag aufteilen.
- `Oikode/oikode-design-system` (Arbeitstitel): ausschließlich versionierte `cts-`/`vr-`-CSS- und Token-Ausgaben pro Build-Ausgabe. Kein PHP/JS-Bibliotheks-Reverse.
- `Oikode/oikode-pages` (Arbeitstitel), optional: getrenntes Website-/Generatorrepo,
  falls die Website aus Oikode.github.io herauswachsen soll.
- `Oikode/oikode-docs` (Arbeitstitel) optional: interne Entscheidungprotokolle,
  roadmap drafts und Tests, niemals als Plugin-Installations-ZIP bereitstellen.

**Pflicht:** Inventarisierung **jeder** Quelle vor Transfer. Bisherige
Quellen: ChurchTools-Repos unter `feg-aschaffenburg`, VR-Repos unter
`feg-vereinsring-graphics` (Org `FEGevrnri`). Oikode ist die neue
Zielorganisation; alle Plugins werden dort als private Projekte von
Kai Naumann geführt. Repo-/Plugin-Rechte, Namenskonflikte und Fork-Herkunft
vor jedem Transfer prüfen; Forks nicht als Hauptlinie missinterpretieren.

**Transfer** immer von `owner/repo` mit vollständiger Git-/Release-History,
nicht löschen und neu anlegen. Nach Transfer bestehende URLs per GET/Head
und tatsächlichen Updater testen; Persistenz von GitHub-Redirects nicht voraussetzen.
Als Ziel-Remote, CI/Release-Secrets, Actions-Berechtigungen und
Fork-Einstellungen separat prüfen. Keine Secrets exportieren. Alte Repo-Pfade nach
Transfer nicht wiederverwenden, sonst können Redirects verloren gehen.

**Updater-Vertrag je Plugin:** Slug, Plugin-Hauptdatei, Verzeichnis im ZIP,
Releases-API-Host, Download-/Asset-Regex, Author-/URI-Metadaten und Fallback-URL
inventarisieren. Basisversion (`1.3.0.17` ChurchTools; VR-Stand `0.2.1`/`1.5.0.4`
abhängig von Forms-Entscheidung) ist eine lokale Referenz,
kein Release-Nachweis. Tests: alte→Zwischen→Ziel-Version, Erkennung, Download,
Install, Aktivierung, Migration, Folge-Update, Cache-Neuabruf, Fallback-Ausfall.

**Empfohlene Reihenfolge:** 1) Test-Release auf einem kleinen Plugin, 2) neue URL im
Release-/Download-Metadaten-Channel + Übergangsrelease mit alten Kanälen, 3) Update
von Altversion testen, 4) Repo-Transfer nur mit dokumentierter Rollbackstrategie,
5) danach übrige Produkte. Für jedes Plugin einen paar Wochen stabilen Doppelbetrieb
beider URLs planen. Aktuelle Header nur lesen; keine umbenennung von Slugs/Table-
Options/Shortcodes ohne migrations-/Kompatibilitätsreport. Planungszeitpunkte erst
aus Aufwandsabschätzung, nicht pauschal „2027“ festlegen.

### 10.5 Plugin-Integrität

| Aspekt | Entscheidung / Prüfpunkt |
|---|---|
| Plugin-Name | Oikode-Bezeichnung je Produkt (siehe 10.3); sichtbare Namen im Branding-Release ändern, Header-Namen technisch erst nach Prüfung |
| Plugin-Slug | Unverändert halten, dann SEO-/Suche-/Freigabeinventar; kein globales Prefix-Ersetzen |
| Hauptdatei | Pfad und ZIP-Wurzel in Alt- und Neu-Versionen identisch |
| Textdomain | Unverändert, .po/.mo und i18n-Tests erhalten; Übersetzungen nicht verlieren |
| DB-Optionen/Capabilities | Bestands-Keys behalten, Versionierung und Datenmigration versionieren |
| Tabellen | DB-Namen unverändert, Schema-Migrationen mit Backup/DB-Restore-Test |
| Shortcodes/Blocks/REST | Alle registrierten Namen, Attributen, Response-Formaten und block.json-Namen beibehalten |
| AJAX/Nonces | Pro Family und Operation behalten, keine gemeinsame „Oikode-Nonce“ |
| Assets/CSS/JS | Getrennte Prefixe und Familys-Bindings; keine Cross-Family-JS-Core-Abhängigkeit |
| Lizenz | GPL-Lizenz beibehalten; GPLv3 nur mit separater Entscheidung und Kompatibilitätsprüfung |
| Uninstall | Keine pauschale Datenlöschung beim Branding; existente Verfahren separat prüfen |
| Kompatibilität | WP/PHP-Matrix, gleichzeitiger Betrieb aller Produkte, Multisite und Update-Rollback testen |

Änderungen des Plugins werden nur nach Feature-Freeze und separatem Freigabeschritt
freigegeben. Website-/Branding-Umstellung ist nicht gleich Plugin-Refactoring.

### 10.6 Gemeinsamer Stil und Abhängigkeiten

**Gemeinsam:** Logo-Raster, Typografie, Farb-/Abstands-Token, Buttons, Karten,
Formular-/Notice-/Badge-Patterns, responsive Grid und Barrierefreiheit. ChurchTools
bleibt visuelle Referenz; VR behält eigenes Feature-Branding und Icon-Sprache.
Style-Repo liefert pro Family eine deterministische CSS-Datei mit Prefix-Scope
und ggf.-family CSS-Custom-Properties; Theme/Stylesheet-Handles/Inline-Strategie
je Produkt getrennt. SCSS als Build-Quelle nur mit fixer Toolchain, Lockfile und
Zwei-Familien-Ausgabe-Check. Keine CDN-/Design-Core-Abhängigkeit.

**Abhängigkeitskarte (vorläufig, aus Plugins/Docs):**

- Suite → ChurchTools-API, Calendar-/Event-Sync, Gutenberg-Blocks, Shared CSS.
- Elementor-Addon → Suite + Elementor; Route nur für Event-Ansichten.
- Posts-Sync → Suite (Autoload-Datei ergänzt); keine Elementor-Abhängigkeit.
- Presentations → Suite + Compatibility-Check; primär für die Ausgabe auf Bildschirmen.
- VR-Forms-Next → `VRFN_*`-Klassen, eigenes Entry-/Form-Storage, PDF-/Mail-Funktionen;
  kein Nachweis für geteilten PHP-Core oder Update-Dependency auf Suite.
- VR-System-Logs → Separate Logs/Tools-Modul; hängt von Forms-Lifecycle ab,
  ist aber eine getrennte Plugin-Komponente. Installations-/Asset-Vertrag zu klären.
- Gemeinsame Assets: CSS-Komponenten, Token, Icons optional per Review; kein PHP-
  Runtime, kein gemeinsamer AJAX-/DB-/Optionenlayer, kein Family-Mix in Shortcodes.

**Wiederverwendbarkeit nur nach Audit:** Settings-/AJAX-Helper innerhalb einer
Family erst nach Semantik-/Nonce-/Capability-Vergleich extrahieren. Public
Interfaces (Optionen, Tabellen, Shortcodes, Cron-Hooks, REST-Routen) erhalten
Versionierung und Deprecation-Fenster. Leichte PHP-Party-Extraktion pro Family
erst wenn drei Produkte denselben Vertrag teilen; sonst Templates/Doku teilen.

### 10.7 Betriebliche Trennung

- Alle Oikode-Projekte sind private Projekte von Kai Naumann; Oikode-Owner +
  mindestens ein dokumentierter Fallback-Owner. Getrennte Freigabe-/Access-
  Matrix pro Repository, Domain, FEG-Hosting und CI-Tokens. FEG/Vereinsring
  bleiben nur als Quellorganisationen für Transfers, nicht als Owner.
- ChurchTools-Demo/FEG-Bestand bleibt Übergangslösung, bis eigene getrennte Demo
  pro Family lauffähig ist; keine produktiven User-/Eventdaten.
- Oikode-Domain/Hosting: SSL, DNS, Backups, Errorlogs und Updates getrennt von
  Vereinsring-Main-Webauftritt planen. Im Plugin-Update-Channel keine FEG-Paths.
- VR hat Personendaten (Formular-/Log-Inhalte): DSGVO-/AVV-Prüfung, Datenschutz-
  text pro Family, Datenexport/-löschung und Support-Laufzeit-Datenhaltung klären.
- Support-Matrix je Plugin: Vorraussetzungen, bekannte Konflikte, Update-Historie,
  Security-Policy, Support-Kontakt info@oikode.de (bereits hinterlegt).

### 10.8 Umsetzungs-Roadmap

| Phase | Arbeitspaket | Abnahme |
|---|---|---|
| P0 | Vollständiges Plugin-/Repo-/Rechte-Inventar, Namens- und Lizenzprüfung, Oikode-Konto/Owner-Plan | Signierte Prüfliste, keine offenen Plugin-/Repo-Konflikte |
| P1 | Website-Rahmen: Family + Projekt-/Plugin-Seiten im `oikode-pages`-Generator, Nav/Plugin-Seiten erweitert, alte ChurchTools-Route per Redirect | Alle Plugins erreichbar, Links/Anker/Exports getestet |
| P2 | Design-Source: Tokens, `cts-`/`vr-` Outputs, PilotCards/Buttons/Forms | Visuelle Regressionen + getrennter Betrieb |
| P3 | Pilot-Transfer: VR Forms Next oder kleinster ChurchTools-Plugin | Alt→Neu-Update, Fallback, Rollback, CI/Secrets/Release-Assets |
| P4 | Restliche Plugins nacheinander, je eigenem Freigabe-Fenster | Pro Plugin: Update-/Downgrade-/Kompatibilitätsmatrix grün |
| P5 | Website-Go-Live + FEG-Demo-Übergang | DNS/SSL/Backups/Rechtegrenzen dokumentiert, Support-Matrix live |

**Stop-Bedingungen:** fehlender Rechte-Nachweis, Updater-Update-Test fehlgeschlagen,
Lizenz-/Datenkonflikt, Cross-Family-Asset-Leak oder unklare DB-Migration.
Kein gleichzeitiges Branding + DB-Migration + CI-Umbau pro Plugin.

### 10.9 Offene Entscheidungen vor Umsetzung

Entschieden (26.11.2026): Oikode als Dachmarke für alle eigenen Plugins;
alle Projekte private Projekte von Kai Naumann; Oikode-bezogene Produktnamen
(Vorschlag in 10.3); FEG/Vereinsring nur noch als Quellorganisationen.

Entschieden (26.11.2026, Nutzer): **Kein Update-Pfad-Zwang.** Statt die
alten Plugins per Auto-Update umzubauen, werden die neuen Oikode-Plugins
mit eigenen Slugs an die aktuellen Nutzer kommuniziert und manuell
umgestiegen. **Datenmigration bleibt Pflicht:** Jeder Oikode-Nachfolger
braucht einen dokumentierten, getesteten Migrationspfad für die
Bestandsdaten der alten Plugins – sonst ist der Umstieg in der Praxis
ausgeschlossen. Alte Plugins bleiben für eine dokumentierte
Übergangszeit verfügbar.

Entschieden (26.11.2026, Nutzer): **Oikode-Website ist nicht live-kritisch**
und wird lokal in Laragon (`C:\laragon\www\oikode-pages`) komplett neu
aufgebaut – als Multi-Familien-Struktur (ChurchTools, Forms, Newsletter,
Events) für spätere WordPress-Umsetzung; siehe 10.2 und 10.11. Alle
Entwicklungsarbeit zuerst lokal, Deploy an oikode.de nur auf Wunsch.

Offen:

1. Konkrete finale Produktnamen aus dem Vorschlag in 10.3 bestätigen
   (z. B. „Oikode Forms“ vs. Beibehaltung von „VR Forms Next“ als Subtitle).
2. Forms-Basis entscheiden: `vr-forms-next` (0.2.1, Neuentwicklung) vs.
   `vr-forms-v2` (1.5.0.4, produktiv) – oder next als Nachfolger mit
   Migrationspfad aus v2. Newsletter (`av-newsletter`), Dienstplan
   (`dienstplan-verwaltung`) und Mail (`vereinsring-mail`) sind in
   `C:\laragon\www\vr-wasserlos\wp-content\plugins` inventarisiert;
   Repos, Slugs, Abhängigkeiten und Release-Kanäle fehlen noch.
   „Veranstaltungsmanager"-Zuordnung zu `dienstplan-verwaltung` klären.
3. Oikode.github.io bleibt Host der Dokumentation oder zieht Generator auf
   `oikode-pages`-Repo um? Existierende GitHub-Pages-Automatik prüfen.
4. Gemeinsame Design-Versionierung: Family-spezifische Releases vs. Monorepo-Release?
5. Oikode-Support/Laufzeit: Version-Supportfenster, Security-Kontakt und SLAs definieren.
6. Initiales Branding: nur Website + README/Plugin-Header oder auch Admin-UI-Titel?
7. Ob und wie FEG/Vereinsring als „Powered-by“- oder Quellenhinweis in den
   Plugins bleiben (z. B. „ursprünglich entwickelt für FEG Aschaffenburg“).

**Keine dieser Entscheidungen wurde durch die Standortprüfung bereits getroffen.**

### 10.10 Bestandsaufnahme Namensgebung, Design und Plugin-Interop (26.11.2026)

Geprüfte Fakten:

| Bereich | Befund |
|---|---|
| ChurchTools Suite | Plugin-Name „ChurchTools Integration Suite“, Author „FEG Aschaffenburg“, Textdomain `churchtools-suite`, GPL v2+, Updater/Repos unter `feg-aschaffenburg` |
| vr-forms-next | Version **0.2.1** (nicht 0.6.0), Textdomain `vr-forms-next`, Klassen `VRFN_*`, Updater → `github.com/Vereinsring-Wasserlos/vr-forms-next`, Update URI auf diesen Owner |
| Design-Prototyp | `dev-shared/plugin-design-system`: `tokens.css` mit `--vr-*`-Tokens und lila Header-Gradient `#667eea→#764ba2` – noch VR-Optik, nicht Oikode; kein `cts-`-Output vorhanden |
| Oikode-Website | oikode.de: FEG-Navy `#1f4e79`, statisch, ChurchTools-Familie live |

**Einheitliche Namensregel (Vorschlag):**

- Sichtbar: `Oikode <Produkt>` – z. B. „Oikode Forms“, „Oikode Newsletter“,
  „Oikode Events“, „Oikode ChurchTools Suite“.
- Technisch stabil **für Bestandsplugins**: Slug, Hauptdatei, Textdomain,
  Optionen, Tabellen, Shortcodes unverändert (`churchtools-suite`,
  `vr-forms-next` usw.). **Neubauten** bekommen eigene Slugs
  `oikode-<produkt>` nach 10.11.
- Prefixe produktbezogen und eingefroren: `cts-` ChurchTools, `vr-` Forms/
  VR-Bestand – nur in Alt-Code. **Korrektur (26.11.2026):** Die Kandidaten
  `okn-/oke-/okf-` sind durch das 10.11-Standard-Schema `ok-<produkt>-*`
  ersetzt (`ok-forms-`, `ok-newsletter-`, `ok-events-` etc.).
- Author-Metadaten: schrittweise `Kai Naumann / Oikode` statt `FEG Aschaffenburg`;
  Quell-Hinweis („ursprünglich für FEG/Vereinsring entwickelt“) optional in README.

**Einheitliches Design:**

- `plugin-design-system` zu `Oikode Design System` weiterentwickeln: Tokens
  zuerst auf Oikode-Farbschema (`#1f4e79` Navy-Familie, neutrales Paper) umstellen;
  lila VR-Gradient nur als Legacy-Variante oder entfernen.
- Pro Familie deterministischer Build: `cts-*.css`, `vr-*.css`, später
  `okn-*.css` usw. – jede mit eigenem Scope, keine Cross-Imports.
- Visuell gleich: Tokens, Buttons, Karten, Formulare, Tabellen, Raster,
  Accessibility-States. Inhaltlich eigenständig: Icons, Begriffe, Beispiele.

**GitHub-Auftritt:**

- Org `Oikode`, pro Produkt ein Repo, alle privat – außer ausdrücklich
  öffentlichen Repositories (z. B. `Oikode.github.io`).
- Entscheidung offen: Plugin-Repos privat vs. public. Privat bedeutet:
  Updater brauchen Token oder Releases müssen über separaten Download-
  Fallback laufen; aktuell zeigen Updater auf öffentliche Repos.
- README-Standard pro Repo: Produktname, Oikode-Label, kurze Beschreibung,
  Installationshinweis, Lizenz, Link zur Oikode-Doku.

**Ziel: Plugins unterstützen sich gegenseitig (Interop):**

Prinzip: **optionale Integration, keine harten Abhängigkeiten**. Jedes Plugin
funktioniert allein; Integrationen schalten sich per `class_exists()`/
`function_exists()`-Checks oder eigenem „Bridge“-Modul frei.

Vorgeschlagene Integrationspunkte (nach Inventar verfeinern):

| Quelle | Ziel | Integration |
|---|---|---|
| Forms (Oikode Forms) | Newsletter | Eintragsübernahme als Abonnentenquelle (Double-Opt-in!) |
| Forms | ChurchTools Suite | Personen-/Teilnehmerbezug zu Events (optional, nur mit Consent) |
| Events/Veranstaltungsmanager | ChurchTools Suite | Termine als Events ausgeben oder umgekehrt |
| Events | Forms | Anmeldungen/Slot-Buchungen als Formularaktion |
| Newsletter | Alle | Shared „Empfänger“-Quelle, Einwilligungs-Status zentral |

Regeln: Jede Integration ist ein **eigenes, testbares Modul** im consuming
Plugin; Public-Interfaces (Shortcodes, Optionen, REST, Cron) bleiben
versioniert; keine Shared-Tables zwischen Produkten; Einwilligungs- und
Löschkonzepte produktübergreifend dokumentieren (DSGVO!).

### 10.11 Vereinbarte Basisstruktur (Stand 26.11.2026)

Vom Nutzer beauftragt: **erst Struktur, dann Umsetzung.** Zwei Konventionen
sind jetzt verbindlich für alle neuen Oikode-Projekte.

#### A) Einheitliche Plugin-Struktur (Oikode Plugin Standard)

Jedes Oikode-Plugin folgt demselben Dateiaufbau und demselben Namensschema:

```text
oikode-<produkt>/
├── <slug>.php                  # Hauptdatei: Header, Konstanten, Bootstrap
├── uninstall.php               # Dokumentierte Datenaufbewahrung
├── readme.txt                  # WP.org-Format (falls WP.org geplant)
├── assets/
│   ├── css/                    # ok-<produkt>-admin.css, ok-<produkt>-public.css
│   ├── js/                     # nur bei Bedarf, mit eigener Handle-Registrierung
│   └── img/
├── includes/
│   ├── class-ok<produkt>-loader.php        # Hook-Registrierung (eine Datei)
│   ├── class-ok<produkt>-activator.php     # activation_hook
│   ├── class-ok<produkt>-deactivator.php   # deactivation_hook
│   ├── class-ok<produkt>-updater.php       # eigener GitHub-Releases-Updater
│   ├── class-ok<produkt>-migrator.php      # Alt→Neu-Migrationspfad
│   └── integrations/                     # optionale Brücken zu anderen Oikode-Plugins
├── admin/
│   ├── class-ok<produkt>-admin.php
│   └── views/                            # PHP-Templates, keine Logik
├── public/
│   └── class-ok<produkt>-frontend.php     # Frontend-Ausgabe
├── languages/                            # .po/.mo, Textdomain = Slug
└── docs/                                 # optional: nur interne/technische Doku
```

**Namenskonventionen:**

| Element | Konvention | Beispiel (Forms) |
|---|---|---|
| Slug / Ordner | `oikode-<produkt>` | `oikode-forms` |
| Hauptdatei | `<slug>.php` | `oikode-forms.php` |
| Textdomain | = Slug | `oikode-forms` |
| Konstanten | `OK<PRODUKT>_VERSION/_FILE/_DIR/_URL` | `OKFORMS_VERSION` |
| PHP-Klassen | `OK<Produkt>_…` | `OKForms_Loader` |
| Funktionen/Präfix | `ok_<produkt>_…` | `ok_forms_register()` |
| CSS/JS | `ok-<produkt>-…` | `ok-forms-admin.css` |
| DB-Optionen | `ok_<produkt>_…` | `ok_forms_settings` |
| DB-Tabellen | `{$wpdb->prefix}ok_<produkt>_…` | `wp_ok_forms_entries` |
| Hooks | `oikode_<produkt>_…` | `oikode_forms_submitted` |
| Update URI | eigenes GitHub-Release-Repo | `github.com/Oikode/oikode-forms` |

**Regeln:**

- Kein gemeinsamer PHP-/JS-Core zwischen Produkten; geteilte Bausteine nur
  als optionales Integrationsmodul mit `class_exists()`-Guard.
- Assets nur auf eigenen Admin-/Frontend-Screens laden; Handles immer
  registrieren, nie hart einbinden.
- `uninstall.php` dokumentiert explizit, welche Daten bleiben und welche
  gelöscht werden – Standard: **nichts löschen** außer Cache/Transients,
  außer der Nutzer verlangt es in den Einstellungen.
- Jeder Migrationspfad liegt in `includes/class-ok<produkt>-migrator.php`
  und ist über die Admin-Oberfläche aufrufbar (kein WP-CLI-Zwang).
- Lizenz: GPL v2 or later (Bestand) – GPLv3 nur mit separater Entscheidung.
- `readme.txt` und `changelog`-Disziplin ab Tag 1, auch wenn noch kein
  WP.org-Release geplant ist.

#### B) Website-Architektur: Multi-WordPress-Struktur

Die Oikode-Website wird **von Anfang an als Multi-Site-Architektur**
designt, auch wenn die aktuelle Umsetzung statisch bleibt. Ziel: später
kann jede Produktfamilie eine eigene WordPress-Installation oder ein
Multisite-Subsite bekommen, ohne Informationsarchitektur neu zu denken.

**Informationsarchitektur (verbindlich):**

```text
oikode.de (Hauptseite / Network-Start)
├── /idee/                 Konzept, Manifest, Kontakt
├── /impressum/ /datenschutz/   Rechtliches (zentrale Geltung)
├── /newsletter/           Produktfamilie Newsletter
│   ├── /newsletter/           Projektübersicht
│   └── /newsletter/docs/…     Doku pro Plugin
├── /forms/                Produktfamilie Forms
│   ├── /forms/oikode-forms/   Plugin-Detailseite
│   └── /forms/docs/…          Dokumentation
├── /events/               Produktfamilie Events/Veranstaltungen
├── /churchtools/          Produktfamilie ChurchTools
│   ├── /churchtools/          Projektübersicht
│   ├── /churchtools/suite/    Suite-Doku (heute live)
│   └── /churchtools/addons/…  Addon-Doku
├── /demos/                Demo-Übersicht (pro Familie verlinkt)
└── /downloads/            Zentrale Download-Übersicht
```

**Prinzipien:**

- **Eine Route pro Plugin**, stabil und family-qualifiziert
  (`/<familie>/<produkt>/`) – keine „Waisen-Seiten" ohne Familienkontext.
- **Family-Hub** je Produktfamilie mit Projektbeschreibung, Plugin-Liste,
  Demos und Downloads; **Plugin-Seiten** mit eigener Doku-Navigation.
- **Rechtliches zentral** auf der Hauptseite; Family-Seiten verlinken darauf,
  statt eigene Impressum-Kopien zu pflegen.
- **Demos und Downloads pro Plugin** verlinkt, nie eingebettet; technischer
  Demo-Betrieb bleibt auf separater WordPress-Installation.
- **Statische Umsetzung jetzt** spiegelt exakt diese Struktur wider
  (`site.json`-Registry: `families` → `plugins` → `pages`); ein späterer
  Umzug auf WordPress-Multisite oder getrennte Installationen ändert nur
  die Technik, nicht die URLs.

**Offene Technik-Entscheidung (später, nicht blockierend):**

- Option A: WordPress-Multisite auf oikode.de, eine Family = ein Subsite
  (pfadbasiert, `/churchtools/` etc.) – gemeinsames Theme, getrennte
  Inhaltsbereiche.
- Option B: getrennte WordPress-Installationen pro Familie auf
  Subdomains (`forms.oikode.de`) – mehr Isolation, mehr Betrieb.
- Empfehlung: **erst statisch lassen**, Struktur so bauen, dass beide
  Optionen ohne IA-Änderung möglich sind. Entscheidung nach Content-Umfang.
