# SUC-beslisboom

Web-app die per shop een reviewstatus voorstelt voor de SUC Report (Shop URL Checker).
Jij beslist; na akkoord zet de app de statussen in de SUC Report.

## Installeren

Nodig: Windows 10/11, een login voor de [SUC Report](https://backendtools.aks.beslist.nl/sucreport)
met rechten voor *Bulk status* en *Create Jira ticket*, toegang tot Jira-project **CMDASH**
en de **Dataedis-sheet**.

> **Link naar de Dataedis-sheet:** die staat bewust niet op GitHub. Vraag de link en
> schrijfrechten aan de collega die je de app gaf, en plak de link één keer in de app bij stap 4.

1. Open [`start.bat`](https://github.com/DanielvanWessel/SUC-suc-beslisboom/blob/main/start.bat)
   en klik op *Download raw file*. Alleen dit bestand is nodig.
2. Dubbelklik erop. Bij *Uw pc is beveiligd*: *Meer informatie* → *Toch uitvoeren*.
3. De app opent in je browser. Laat het geminimaliseerde venster **SUC paginacheck** open.

Start altijd via `start.bat`: die haalt de nieuwste versie op.

## Gebruiken

Oefen eerst met **Oefenen met voorbeelddata** (onder 1c). Doe je eerste echte ronde met
**Proef** aangevinkt. Maak een ronde helemaal af voor je opnieuw ophaalt: nieuwe data wist
openstaande besluiten en de lijst voor Dataedis.

### 1. Ophalen

1. Sleep eenmalig de knop **SUC ophalen** naar je bladwijzerbalk (`Ctrl+Shift+B`).
2. Klik op **Open SUC Report**, log in en klik daar op de bladwijzer.
3. Kies rechtsonder **Ophalen**: *Nieuwe shops* (± 2 min) of *Alles + hercontrole*
   (5–10 min). Komen de gegevens niet vanzelf in de app: *Kopieer data* en plak onder 1c.

### 2. Beoordelen

- **Akkoord** neemt het voorstel over, **Overslaan** bij twijfel.
- **Details** toont de onderbouwing; daar pas je status of note aan.
- Geel blok **Controle**: controleer de voorbeeldpagina's en vink het aan.
- **Akkoord op alle eenvoudige** keurt voorstellen zonder controle in één keer goed.
- **Kopieer mail** geeft een concept-mail aan de shop; versturen doe je zelf.

Zet een shop alleen op een Dataedis-status als de fout aantoonbaar bij Dataedis ligt, niet
om de KPI te verbeteren.

### 3. Doorvoeren

1. Vul **Jouw naam** in en klik op **Stuur naar SUC**.
2. Controleer de lijst in het SUC-paneel en klik op **Doorvoeren**. Kijk regels met ✗ na.

Shop Issues die aan de criteria voldoen krijgen automatisch een CMDASH-ticket, tenzij er
al een is. Comments op een open ticket plaats je zelf.

### 4. Dataedis melden

1. Vul eenmalig de sheetlink in en controleer categorie, URL en tekst per shop.
2. **Kopieer regels** en plak in kolom A van de eerste lege regel van de sheet.
3. Klik op **Staat in de sheet**: de shops gaan op *Dataedis Issue*.

## Statussen en KPI

| Status | Betekenis |
|---|---|
| (not set yet) | nog te beoordelen |
| OK | prijzen kloppen (of affiliate) |
| Shop Issue | feed klopt niet met de site |
| Beslist Issue | fout bij Beslist |
| Dataedis issue - not yet reported | Dataedis leest verkeerd, nog melden |
| Dataedis Issue | gemeld bij Dataedis |

De **officiële KPI** telt opgehaalde producten waarbij prijs en voorraad kloppen, zonder
affiliates en Dataedis-statussen. Een statuswijziging werkt ook terug in de tijd.

## Regels

Venster: de laatste 3 volle dagen. De eerste regel die past, wint.

| Regel | Voorwaarde | Voorstel |
|---|---|---|
| N0 | < 3 samples | wachten |
| N1 | varianten op één URL | not yet reported |
| N2 | affiliate | OK |
| N3 | fetch < 30% | not yet reported |
| N4 | ≥ 80% Inventory MISMATCH | not yet reported |
| N5 | ≥ 50% afwijkingen factor > 3 | not yet reported (controle) |
| P1 | paginacheck: pagina toont Beslist-prijs (bij N5/N7) | not yet reported |
| N6 | alleen timing drukt de prijs onder 93% | Beslist Issue |
| N7 | prijs excl. timing ≤ 93% | Shop Issue |
| N8 | prijs > 93% op ≥ 10 prijzen | OK |
| N9 | minder dan 10 prijzen | wachten |

Hercontrole (H1–H13) toetst shops die al een status hebben; zie **Uitleg** in de app.

De **paginacheck** opent bij prijsafwijkingen zelf de productpagina's van de shop (alleen
openbare pagina's) om te zien of Dataedis goed leest. Blokkeert een shop dat, kijk dan zelf.

## Privacy en samenwerken

Besluiten, naam en sheetlink staan alleen in jouw browser; status en note in SUC zijn de
gedeelde waarheid. Spreek af wie welke ronde doet. Deze repository is **openbaar**: zet er
nooit shopdata, shopnamen, sheetlinks of sleutels in.

## Problemen

| Probleem | Oplossing |
|---|---|
| "Kon de app niet ophalen" | controleer of GitHub bereikbaar is |
| Bladwijzer slepen lukt niet | *kopieer de code* en plak in de console (F12) |
| Bladwijzer verouderd | verwijderen en opnieuw slepen |
| Paginacheck niet actief | sluit de paginacheck-vensters en start via `start.bat` |
| Fout bij ophalen of doorvoeren | voer handmatig in en meld een [issue](https://github.com/DanielvanWessel/SUC-suc-beslisboom/issues) |

## Onderhoud

Alles zit in `index.html`; drempels in `T`, regels in `ladder()` en `recheck()`. Verhoog
`APP_VERSION` bij elke wijziging en `BM_VERSION` als `sucCollector()` verandert. Push naar
`main` (schrijfrechten nodig, of fork en pas `REPO` in `start.bat` aan).
