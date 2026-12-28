# SUC-beslisboom

Web-app om shops in de SUC Report (Shop URL Checker) van Beslist te beoordelen. De app
stelt per shop een reviewstatus voor, laat zien waarop dat voorstel is gebaseerd en wat
het doet met de werkvoorraad, de SUC-KPI en Jira. Jij beslist; na akkoord zet de app de
statussen zelf in de SUC Report.

- [Wat je nodig hebt](#wat-je-nodig-hebt)
- [Installeren en starten](#installeren-en-starten)
- [Eerste keer: oefenen](#eerste-keer-oefenen)
- [Een reviewronde in 4 stappen](#een-reviewronde-in-4-stappen)
- [Achtergrond: SUC, de KPI en de statussen](#achtergrond-suc-de-kpi-en-de-statussen)
- [De regels in het kort](#de-regels-in-het-kort)
- [Paginacheck](#paginacheck-leest-dataedis-de-juiste-prijs)
- [Samenwerken en privacy](#samenwerken-en-privacy)
- [Als iets niet werkt](#als-iets-niet-werkt)
- [Onderhoud](#onderhoud)

## Wat je nodig hebt

| Nodig | Waarvoor | Waar je het krijgt |
|---|---|---|
| Windows 10 of 11 met een gewone browser | de app draaien | standaard |
| Een login voor de [SUC Report](https://backendtools.aks.beslist.nl/sucreport), met rechten voor *Bulk status* en *Create Jira ticket* | ophalen en doorvoeren | vraag het aan je leidinggevende of de collega die je de app gaf |
| Toegang tot Jira-project **CMDASH** | tickets bekijken en opvolgen | idem |
| De link naar de **Dataedis-sheet** en schrijfrechten erop | stap 4 | vraag de link aan de collega die je de app gaf (staat bewust niet in deze openbare repository) |

Je hoeft niets te installeren: geen git, Python, Node, database of API-sleutel.

## Installeren en starten

1. Download [`start.bat`](https://github.com/DanielvanWessel/SUC-suc-beslisboom/blob/main/start.bat):
   open de link en klik rechtsboven op het download-icoon (*Download raw file*). Zet het
   bestand bijvoorbeeld op je bureaublad. Je hebt alleen dit bestand nodig.
2. Dubbelklik erop. Waarschuwt Windows (*Uw pc is beveiligd*), klik dan op
   *Meer informatie* → *Toch uitvoeren*.
3. De app opent in je standaardbrowser. Daarnaast verschijnt geminimaliseerd een venster
   **SUC paginacheck**. Laat dat open zolang je de app gebruikt.

Start de app altijd via `start.bat`: bij elke start haalt die de nieuwste versie op. Is
GitHub niet bereikbaar, dan opent de vorige versie. De bestanden staan in
`%LOCALAPPDATA%\suc-beslisboom`.

## Eerste keer: oefenen

Klik in de app onder 1c op **Oefenen met voorbeelddata**. Je krijgt verzonnen shops met
alle soorten voorstellen. Loop ze door, geef akkoord en bekijk stap 3 en 4. Er wordt
niets in de SUC Report opgeslagen zolang je niet op *Doorvoeren* klikt in het SUC-paneel.
Lees ook **Uitleg** in de app.

Doe daarna je eerste echte ronde met **Proef** aangevinkt in het SUC-paneel (zie stap 3).

## Een reviewronde in 4 stappen

Werk een ronde helemaal af, inclusief stap 4, voordat je opnieuw data ophaalt. Nieuwe
data wist de openstaande besluiten en de lijst voor Dataedis.

### 1. Ophalen

1. Toon je bladwijzerbalk (`Ctrl+Shift+B`) en sleep de knop **SUC ophalen** ernaartoe.
   Dit hoeft één keer, en opnieuw als de app meldt dat je bladwijzer verouderd is.
2. Klik in de app op **Open SUC Report**, log zo nodig in, en klik daar op de bladwijzer.
3. Kies in het paneel rechtsonder **Ophalen**. Laat het tabblad open; de gegevens komen
   vanzelf in de app. Komen ze niet, klik dan op *Kopieer data* en plak ze onder 1c.

| Keuze | Wat je krijgt | Duur |
|---|---|---|
| *Nieuwe shops* | alle shops op (not set yet) | ongeveer 2 minuten |
| *Alles + hercontrole* | ook shops waarvan de status mogelijk niet meer klopt | 5 tot 10 minuten |

### 2. Beoordelen

Per shop zie je het voorstel, de regel die het bepaalde, de cijfers en de
prijsafwijkingen met links naar de pagina van de shop.

- **Akkoord** neemt het voorstel over. **Overslaan** laat de shop staan zoals hij is.
- **Details / Controleren** toont de onderbouwing. Daar pas je de status of de note aan.
- Staat er een geel blok **Controle**, open dan eerst de voorbeeldpagina's van de shop,
  doe wat er staat en vink *Ik heb dit gecontroleerd* aan. Pas dan kun je akkoord geven.
- Onder elke shop staan de dagen uit het venster. Klik een dag om de shopdetails in de
  SUC Report op die datum te openen.
- **Akkoord op alle eenvoudige** keurt voorstellen goed waarvoor geen controle nodig is.
- **Kopieer mail** (bij Shop Issue) geeft een concept-mail aan de shop. Versturen doe je zelf.

Twijfel je, kies dan *Overslaan*. De shop komt in een volgende ronde terug. Zet een shop
alleen op een Dataedis-status (en dus uit de KPI) als de fout aantoonbaar bij Dataedis
ligt, niet om de KPI te verbeteren.

### 3. Doorvoeren

1. Vul **Jouw naam** in (komt in de Jira-tickets en de Dataedis-sheet).
2. Klik op **Stuur naar SUC**. Controleer de lijst in het SUC-paneel. Verschijnt hij niet,
   plak dan in het paneel: de opdracht staat ook op je klembord.
3. Wil je eerst zien wat er gebeurt, vink dan **Proef** aan: er wordt niets opgeslagen of
   aangemaakt.
4. Klik op **Doorvoeren**. Per shop controleert het paneel of de status nog is wat de app
   verwacht, en leest het na het opslaan de nieuwe status terug. Kijk de regels met een
   ✗ handmatig na.

**Tickets.** Bevestigde Shop Issues krijgen in dezelfde ronde hun CMDASH-ticket, via de
knop *Create Jira ticket* van SUC: subject *Verkeerde prijzen in de feed*, de voorbeelden
aangevinkt, prioriteit uit het prijspatroon en de concept-mail onderaan de omschrijving.
Een ticket komt er alleen bij een niet-affiliate met minstens 10 gemeten prijzen, fetch
minimaal 30%, prijs op of onder 93% op minstens 2 van de laatste 3 gemeten dagen en
minstens 3 bruikbare voorbeelden. Heeft de shop al een open ticket, of noemt de note al
een CMDASH-nummer, dan komt er geen tweede. **Comments** op een open ticket plaats je
zelf; de tekst staat in stap 3 klaar.

### 4. Dataedis melden

Hier staan de shops die je deze ronde op *Dataedis issue - not yet reported* hebt gezet.

1. Vul de link naar de Dataedis-sheet in (eenmalig).
2. Controleer per shop de categorie, de voorbeeld-URL en de (Engelse) issuetekst.
3. **Kopieer regels** en plak ze in kolom A van de eerste lege regel van de sheet.
4. Klik op **Staat in de sheet**: het SUC-paneel zet de shops op *Dataedis Issue* met
   "gemeld in Dataedis-sheet" achter de note.

## Achtergrond: SUC, de KPI en de statussen

Dataedis opent per shop elke dag ongeveer 100 productpagina's via de Beslist-uitklik en
vergelijkt prijs en voorraad met wat Beslist op dat moment toonde.

- **Fetch**: deel van de pagina's dat geopend en uitgelezen kon worden.
- **Prijs excl. timing**: Price OK ÷ (OK + Price MISMATCH − timing).
- **Timing**: Beslist liep achter, maar de feed is inmiddels gelijk aan de site (gele rij in SUC).
- **Verdacht**: verschil van meer dan een factor 3; meestal leest Dataedis een ander bedrag.

**Officiële KPI (Price + Inventory Match):** opgehaalde producten waarbij prijs én
voorraad kloppen. Affiliates en shops op een van beide Dataedis-statussen tellen niet
mee. De KPI gebruikt de huidige status, dus een statuswijziging verandert de KPI ook
terug in de tijd.

| Status | Betekenis |
|---|---|
| (not set yet) | nog niet beoordeeld: dit is de werkvoorraad |
| OK | prijzen kloppen (of affiliate) |
| Shop Issue | de feed van de shop klopt niet met de site; krijgt een CMDASH-ticket |
| Beslist Issue | de fout zit bij Beslist (bijvoorbeeld zoekindex liep achter) |
| Dataedis issue - not yet reported | Dataedis leest verkeerd uit; nog te melden |
| Dataedis Issue | gemeld bij Dataedis |

## De regels in het kort

| Regel | Voorwaarde (eerste die past, wint) | Voorstel |
|---|---|---|
| N0 | < 3 samples in het venster | wachten |
| N1 | varianten op één URL (note, of ≥ 2 gedeelde URL's in de steekproef) | Dataedis issue - not yet reported |
| N2 | affiliate | OK |
| N3 | fetch < 30% (uitgelezen = OK + MISMATCH + Inventory, gedeeld door alle samples) | Dataedis issue - not yet reported |
| N4 | ≥ 80% Inventory MISMATCH (geen controle) | Dataedis issue - not yet reported |
| N5 | ≥ 50% van de afwijkingen factor > 3 (controle verplicht) | Dataedis issue - not yet reported |
| P1 | paginacheck: de productpagina toont de Beslist-prijs (bij N5 of N7) | Dataedis issue - not yet reported |
| N6 | alle afwijkingen timing en die drukken de prijs onder 93% | Beslist Issue |
| N7 | prijs excl. timing ≤ 93% | Shop Issue (+ CMDASH-ticket als het aanhoudt en er ≥ 3 voorbeelden zijn) |
| N8 | prijs > 93% op ≥ 10 gemeten prijzen | OK |
| N9 | anders (minder dan 10 gemeten prijzen) | wachten: blijft open |

Hercontrole (H1–H13) controleert shops die al een status hebben, bijvoorbeeld een Shop
Issue waarvan de prijzen weer kloppen, of een Dataedis Issue waarbij Dataedis weer goed
uitleest. De volledige lijst staat onder *Uitleg* in de app.

Venster: standaard de laatste 3 volle dagen (vandaag telt nooit mee).

## Paginacheck: leest Dataedis de juiste prijs?

Bij prijsafwijkingen opent de app zelf de productpagina's van de shop en leest de prijs
uit de productdata die de shop in de pagina zet (JSON-LD, meta-tags, microdata en de
variantdata van WooCommerce en Shopify). Die vergelijkt de app met wat Dataedis las en
wat Beslist toonde:

| Pagina toont | Betekenis | Gevolg |
|---|---|---|
| de Beslist-prijs (of de huidige feedprijs) | Dataedis leest verkeerd | **P1/H13**: *Dataedis issue - not yet reported*, geen ticket naar de shop |
| het bedrag dat Dataedis las | de site wijkt af van Beslist | bij een Shop Issue-voorstel vervalt de controle. Bij een verdachte factor (N5) blijft die staan: vaak verkoopt de shop per stuk/doos of staat standaard een andere variant |
| alleen de huidige feedprijs, iets anders, of beide bedragen | prijs is sindsdien veranderd, of staffel/variant | geen oordeel |

- Per shop eerst 3 afwijkingen, bij twijfel tot 6. Een oordeel vraagt minstens 2 pagina's
  en twee derde eensgezind. Anders zie je *paginacheck gemengd* en beslis je zelf.
- De kolom *Pagina nu* in de tabel met prijsafwijkingen laat per product zien wat de app vond.
- Uitleesfouten tellen niet als voorbeeld in een CMDASH-ticket of mail.
- De pagina wordt **nu** opgehaald; de meting van Dataedis kan tot 3 dagen oud zijn.
- Sommige shops blokkeren het automatisch ophalen. Dan is er geen oordeel en kijk je zelf.

Een webpagina mag zelf geen pagina's van andere sites lezen. Daarom start `start.bat` de
hulp `paginacheck.ps1` (PowerShell, zit in Windows). Die luistert alleen op je eigen pc
(`localhost:47815`), accepteert alleen de app (geheime sleutel in `pc-token.js` naast de
app), haalt alleen openbare http(s)-pagina's op (geen intern netwerk) en stopt na 8 uur
of als je het venster sluit. Zonder dat venster werkt de app gewoon, alleen zonder
paginacheck.

## Samenwerken en privacy

- **Besluiten, je naam en de sheetlink staan alleen in jouw browser.** Een collega ziet
  ze niet. Wis je de browsergegevens of wissel je van browser, dan ben je ze kwijt.
- **De gedeelde waarheid is de SUC Report** (status en note) plus Jira. Spreek af wie
  welke ronde doet, anders beoordeel je dubbel. Is een status intussen door een ander
  gewijzigd, dan slaat het paneel die shop over.
- De bladwijzer leest de SUC Report in jouw browser, met jouw inlog. Shopdata gaat alleen
  tussen dat tabblad en de app op je eigen pc heen en weer. De app stuurt niets naar een
  server.
- **Deze repository is openbaar.** Zet er nooit shopdata, echte shopnamen, exports,
  sheetlinks of sleutels in.

## Als iets niet werkt

| Probleem | Oplossing |
|---|---|
| "Kon de app niet ophalen" | controleer je internetverbinding; GitHub (`raw.githubusercontent.com`) moet bereikbaar zijn |
| Bladwijzer slepen lukt niet | klik in de app op *kopieer de code* en plak die in de console van de SUC Report (F12) |
| Bladwijzer zegt dat je eerst de SUC Report moet openen | klik hem op het tabblad `backendtools.aks.beslist.nl/sucreport` |
| Gegevens of opdracht komen niet vanzelf over | open de SUC Report via de knop in de app; anders *Kopieer data* / *Kopieer opdracht* / *Kopieer resultaat* en zelf plakken |
| "Bladwijzer is verouderd" | verwijder de oude bladwijzer en sleep *SUC ophalen* opnieuw |
| Paginacheck "niet actief" | start de app via `start.bat` en laat het venster *SUC paginacheck* open |
| Paginacheck: poort bezet of sleutel geweigerd | sluit alle vensters *SUC paginacheck* en start opnieuw |
| Ophalen of doorvoeren geeft een fout | waarschijnlijk is de opbouw van de SUC Report veranderd; voer de status dan handmatig in en meld het (zie hieronder) |

Fouten en regels die niet kloppen meld je als
[issue op GitHub](https://github.com/DanielvanWessel/SUC-suc-beslisboom/issues)
(zonder shopnamen) of rechtstreeks bij de collega die je de app gaf.

## Onderhoud

- Alles zit in `index.html` (HTML, CSS en JavaScript, geen build-stap), plus
  `paginacheck.ps1` en `start.bat`.
- De drempels staan in `T`, de regels in `ladder()` (nieuw) en `recheck()` (hercontrole).
- De bladwijzercode is de functie `sucCollector()`. Verander je die, verhoog dan
  `BM_VERSION`; gebruikers slepen de bladwijzer dan opnieuw. Verhoog bij elke wijziging
  `APP_VERSION`.
- Wijzigingen naar `main` pushen; `start.bat` haalt ze bij de volgende start op. Dat kan
  alleen met schrijfrechten op de repository. Wil je zelfstandig beheren, vraag die aan de
  eigenaar, of maak een fork en pas `REPO` bovenin `start.bat` aan.
- De app leunt op de opbouw van de SUC Report-pagina (tabel met kop *Num Samples*, de
  tooltip per rij, de Shop details-popup en *Bulk status*).
