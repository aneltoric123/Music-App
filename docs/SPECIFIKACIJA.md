# Music App: funkcionalna specifikacija

|---|---|
| **Člani** | Anel Torić |
| **Repozitorij** | https://github.com/… |
| **Platforma in orodja** | iOS,Swift,SwiftUI,JSON,SwiftData |
| **Različica dokumenta** | 1.2 13.12.2026  |

---

## 1. Uvod

### 1.1 Namen

Aplikacija predvsem rešuje problem slabih in predragih aplikacij za poslušanje muzike.Aplikacija je namenjena,ki radi poslušajo muziko ter še plačajo za Apple Music/Spotify in so zelo nezadovoljni s storitvijo.

### 1.2 Uporabniki

| Vloga | Opis |
|---|---|
| Uporabnik| Oseba,ki aplikacijo uporablja in hoče uporabljati dobro aplikacijo za poslušanje muzike |
| Admin/Anel | Razvijalec aplikacije,želi imeti čim več uporabnikov |

### 1.3 Obseg

**Aplikacija omogoča:**

- Kreiranje/Registracija Uporabnika
- Login s FaceID
- Ustvarjanje neomejeno število playlistov
- Iskanje pesmi,albumov in pesnikov v iskalniku
- Poslušanje poljubno število pesmi na dan
- Pogled svoje poslušalne statistike
- Spreminjanje svoje naročnine
- Pregled in urejanje queue in playlista
- Povezava z bluetooth
- Neomejeno število skipov
- Sledenje najljubših pesmih in pesnikov
- Možnost kontroliranje queue izven aplikacije
- Možnost uporaba aplikacije brez internetne povezave
- Izbiranje svojega plana


**Izven obsega** (v tej različici aplikacija tega ne dela):

- Wrapped(letni povzetek poslušanja)
- Zaslužek denarja(pravega plačilna sistema ni;plani so samo simulirani)

### 1.4 Slovar pojmov

| Pojem | Pomen v tej aplikaciji |
|---|---|
| Pesem | Skladba v bazi,ki ima naslov,pesnike,album ,trajanje in svojo "cover" sliko |
|Playlist| Primer sezman pesmi enega uporabnika v nekem vrstnem redu|
|Knjižnica | View oz.del aplikacije ,kjer so shranjeni uporabnikovi playlisti in najljubši pesniki|
|Baza| Vsi pesmi,pesniki in albumi,ki jih aplikacija ima shranjena v JSON datoteki|
|Queue|Vrstni red,ki se predvajajo zdaj in naslednje v vrsti|
|Plan| Naročinska raven/storitev uporabnik(Free,Tier 1,Tier 2,Tier 3),shranjena v modelu User|
|Statistika poslušanja|Zgodovina predvajanja določenga uporabnika:kolikokrat in koliko časa je uporabnik poslušal določeno pesnik in določene pesnike
|Zaklepaj|Zaslon zaklenjenega telefona z nadzorom predvajanja|

---

## 2. Funkcionalne zahteve


### US-01:  Ustvarjanje playlistov

**Kot** uporabnik **želim** ustvariti svoje playliste, **da** lahko imam vse svoje najljubše pesmi v enem mestu in jih lahko kadarkoli poslušam zaporedoma.

**Prioriteta:** Must

```gherkin
Scenario: Uspešno ustvarimo playlist
  Given Uporabnik nima playlistov in hoče ustvariti enega
  When Uporabnik tapne "Create New Playlist" vnese Ime in potrdi
  Then Playlist se pojavi v uporabnikovi knjižnici in nima 0 pesmi

Scenario: Uporabnik ne vense imena
  Given privaljen uporabnik na zaslonu Knjižnica
  When Uporabnik tapne "Create new playlist" in ne vnese imena in potrdi
  Then se playlista se ne ustvari in Aplikacije izpiše "Vnesi ime"
```

### US-02: Registracija uporabnika

**Kot** uporabnik **želim** ustvariti svoj profil, **da** lahko imam dostop do svojih playlistov,poslušalne statistike,plan ter še svoje najljubše pesmi.

**Prioriteta:** Must

```gherkin
Scenario: Uspešno ustvarimo profil
  Given Prvi zagon aplikacije in ni registriranega uporabnika
  When Uporabnik vnese svoje uporabniško ime ter dvakrat vnese geslo in tapne "Register"
  Then se račun shrani in uporabnik se prijavi v aplikacijo

Scenario: Uporabnik ne vnese enakih gesel
  Given Uporabik se hoče registrirati
  When Uporabnik vnese dva različna gesla
  Then Uporabnik se ne ustvari in izpiše,da se gesli ne ujemata
```
### US-03: Prijava s FaceID

**Kot** uporabnik **želim** hitro prijavo z FaceID, **da** ne rabim vsakič vnašati gesla.

**Prioriteta:** Must

```gherkin
Scenario: Uspešno prijava s FaceID
  Given registriran uporabnik z omogočenim FaceID
  When Uporabnik odpre aplikacijo in se hoče prijaviti in aplikacija pregleda ali se ujema
  Then se uporabnik uspešno prijavi v svoj profil in lahko uporablja aplikacijo

Scenario: Neuspšena prijava s FaceID
  Given registriran uporabnik z omogočenim FaceID
  When Uporabnik gleda stran oz. je telefon odmaknjen od obraza in aplikacije ne prepozna Obraza
  Then Prijava ni uspešna,dokler ne pokaže svoj obraz
```
### US-04: Iskanje pesmi,pesnikov in albumov

**Kot** uporabnik **želim** imeti možnost iskanja pesmi,pesnikov in albumov **da** lahko imam enostaven dostop do najljubših pesmi in lahko takoj poslušam
**Prioriteta:** Must

```gherkin
Scenario: Zadetki za search
  Given uporabnik odpre "view" za iskalnik
  When uporabnik v iskalno polje vpiše nek niz,ki ima dolžino vsaj 3
  Then se v manj kot 0.1 sekundi vrne vse rezultate,ki ustrezajo določenemu nizu

Scenario: Nobenih zadetkov za search
  Given  uporabnik odpre "view" za iskalnik
  When uporabnik v iskalno polje vpiše nek niz,ki ima dolžino vsaj 3
  Then aplikacija pregleda čez vse možnosti in ne najde nobenih ujemanj in izpiše "No Results"
```
### US-05: Predvajanje pesmi

**Kot** uporabnik **želim** imeti možnost poslušanje oz.predvajanje pesmi, **da** lahko poslušam svojo najljubšo glasbo
**Prioriteta:** Must

```gherkin
Scenario: Predvajanje pesmi iz iskalnika
  Given uporabnik odpre "view" za iskalnik in vnese niz
  When uporabnik tapne na pesem v iskalniku
  Then pesem se začne igrati in lahko jo poslušamo

Scenario: Pesem nima datoteke
  Given  uporabnik odpre "view" za iskalnik in vnese niz
  When  uporabnik tapne na pesem v iskalniku
  Then pesem se ne more igrati ker nima veljavne datoteke in samodejno gre na naslednjo pesem v queue
 ``` 
### US-06: Urejanje Queue

**Kot** uporabnik **želim** imeti možnost urejanja queue **da** lahko optimiziran svojo poslušalno izkušnjo
**Prioriteta:** Should

```gherkin
Scenario: Odstranitev pesmi iz queue
  Given uporabnik odpre "view" za queue in vidi pesmi v queue
  When uporabnik "tap hold" na pesem v queue in jo odstrani(lahko tudi več naenkrat)
  Then pesem se začne igrati in lahko jo poslušamo

Scenario: Queue prazen
  Given  uporabnik je na zadnji pesmi v queue,naslednje ni
  When  uporabnik odpre "view" za queue
  Then uporabnik ne more nič storiti
 ``` 
 ### US-07: Poslušalna statistika

**Kot** uporabnik **želim** imeti možnost pogleda svoje poslušalne statistike  **da** lahko vidim katere pesem/pesnike največ poslušam v določenem časovnem obdobju
**Prioriteta:** Must

```gherkin
Scenario: Uporabnik pogleda svojo statistiko
  Given uporabnik posluša pesmi
  When uporabnik tapne na "View Stats" view
  Then uporabnik lahko vidi svojo poslušalno zgodovino

Scenario:  Uporabnik pogleda svojo statistiko,ampak še ni poslušal nobene pesmi
  Given uporabnik takoj po ustvarjanju profila
  When uporabnik tapne na "View Stats" view
  Then uporabnik ne vidi nič
 ``` 
  ### US-08: Sprememba planov

**Kot** uporabnik **želim** imeti možnost sprememba svojega naročinskega plana **da** lahko izberem katere funkcionalnosti hočem imeti
**Prioriteta:** Must

```gherkin
Scenario: Spreminimo plan
  Given uporabnik ima plan free
  When uporabnik opdre "view" za plane ter izbere novi plan
  Then uporabnik uspšeno spremeni plan ter dobi vse benefite določenga plana

Scenario: Neuspešna sprememba plana
  Given   uporabnik ima plan free
  When  uporabnik odpre "view" za plan, ampak sprememba je neuspešna
  Then uporabnika še vedna na free planu
 ``` 
  ### US-09: Uporaba brez interneta

**Kot** uporabnik **želim** imeti možnost uporabe aplikacije brez internet **da** lahko zmanjšam porabo mobilnih podatkov
**Prioriteta:** Could

```gherkin
Scenario: Imamo Tier 3 plan in izklopimo wifi
  Given uporabnik ima odprto aplikacijo in ima tier 3 plan
  When uporabnik ugasne wifi/mobilne podatke
  Then aplikacije deluje normalno in nemoteno

Scenario: Imamo free plan in izklopimo wifi
  Given  uporabnik ima odprto aplikacijo in ima free plan
  When  uporabnik ugasne wifi/mobilne podatke
  Then aplikacije ne more nadaljevati brez internetne povezave
 ``` 
  ### US-010: Nadzor predvajanja izven aplikacije

**Kot** uporabnik **želim** imeti možnost predvajanja izven aplikacije  **da** lahko poslušam glasbo v ozadju,medtem ko delam druge stvari
**Prioriteta:** Must

```gherkin
Scenario: Odkelenmo telefon in vidimo zaklepaj
  Given predvajanje glasbe v ozadnju in zaklenjen telefon
  When uporabnik tapne "play next" in se začen igrati naslednja pesem
  Then pesem se začne igrati in lahko jo poslušamo

Scenario: Play brez predvajanja
  Given  aplikacija v ozadju brez predvajanja
  When  na slušalkah pritisne gumb »play«
  Then se predvaja zadnja predvajana pesem; če te ni, se nič ne 
 ``` 
   ### US-011: Priljubljene pesmi in izvajalci

**Kot** uporabnik **želim** imeti  urejanja queue **da** lahko optimiziran svojo poslušalno izkušnjo
**Prioriteta:** Must

```gherkin
Scenario: Označitev priljubljenega pesnika
  Given isčemo pesnika v iskalniku
  When tapnemo na opcije in kliknemo "follow artist"
  Then vsakič ko pesnik objavi novo pesem uporabnik lahko vidi

Scenario: Queue prazen
  Given  isčemo pesnika v iskalniku
  When tapnemo na opcije in kliknemo "unfollow artist"
  Then uporabnik ne več "followa" pesnika
 ``` 

### Won't (zavestno izpuščeno)

- Wrapped: Letni povzetek poslušanja ni v tej različici;statisika pokriva le dosedanje poslušanje v aplikaciji
- Zaslužek denarja: plana Free in Tier naročnine so samo simulirane znotraj aplikacije;pravega plačilna sistema ni.

---

## 3. Nefunkcionalne zahteve



| Oznaka | Kategorija | Zahteva | Kako preverimo |
|---|---|---|---|
| NFR-01 | Zmogljivost | Nalaganje baze z več kot 12000 pesmi iz lokalne naprave traja manj kot 5 sekund,iskanje deluje v manj kot 1 sekundi | Ročni časnovnik na napravi |
| NFR-02 | Varnost | Uporabimo hash za gesla;dostop do apliakcije sčitimo z FaceID,biometrika aplikacije ne shranjuje(upravlja iOS) | Pregled kode in poskus prijava z napačnim obrazom |
| NFR-03 | Dostopnost | vse dotikalne površine so velike vsaj 44 × 44 pt (iOS) | Pregled vseh zaslonov |
| NFR-04 | Združljivost | Aplikacija deluja na iOS 17.0 ali novejšem,samo na Iphone | zagon na simulatorjih iPhone z iOS 17 in iOS 18 |
| NFR-05 | Zanesljivost | Aplikacija lahko deluje brez omrežne povezave,ker so vsi podatki na napravi;po zaprtju se shrani stanje aplikacije | Ročni test v letalskem načinu in prisilni zaprtje aplikacije |

### 3.1 Osebni podatki in dovoljenja


| Podatek ali dovoljenje | Zakaj ga potrebujemo | Kdaj ga zahtevamo | Kje je shranjen |
|---|---|
| Uporabniško ime| Omogoča povezovanje uporabnika z določenimi podatki |Zahtevamo,ko dostopamo do točnih podatkov od uporabnika(playlist,statisika,zgodovina ipd.) | Znotraj aplikacije(Environment Object AuthManager) |
|FaceID|Za prijavo v aplikacija|Da dokažemo ali je to res praivlni uporabnik(Avtentikacija)| Znotraj Aplikacije  (Environment Object AuthManager)|
|Podatki o poslušanju| Za prikaz statisike poslušanja | Vsakiš ko uporabnik želi pogledati svojo poslušalno statistiko | Loklano na napravi,SwiftData|

---

## 4. Uporabniški vmesnik

### 4.1 Tok zaslonov

```mermaid
flowchart LR
    PR[Prijava/Registracija] -->|uspešna prijava| HP[HomePage]
    HP -->|zavihek| I[Iskanje]
    HP -->|zavihek| K[Knjižnica]
    K --> |tap na playlist| PL[Podrobnosti playlista]
    HP -->|zavihek| N[Nastavite]
    N --> |tap na statistiko| ST[Prikaz statistike]
    N --> |tap na naročnine| NT[Prikaz možnih naročnin]
    N --> |logout| PR[Prijava/Registracija]
    I --> [tap na pesem] MP[Miniplayer Predvajalnik]
    I --> [tap na album] A[Album]
    I --> [tap na artist] ART[Artist]
    MP --> [tap na MP] Q[Queue]
    Q --> [tap na Add Playlist] AddP[Add Playlist Song]
    
 ```

### 4.2 Zasloni

Za vsak imamo screenshot v docs/img/;opis navaja elementu na zaslonu

#### Prijava/Registracija

![Prijava/Registracija](img/IMG_1844.jpeg)`› # TODO ADD SCREENSHOT

Uporabnik vnese uporabniško in geslo ter se registrira ali prijavi;ob naslednjih prijavah se prijavi s FaceID **Pokriva:** US-02


#### Knjižnica

![Knjižnica](img/IMG_1660.png)`›

Knjižnica uporabnika: seznam playlistov uporabnika,gumb nov playlist,"following artists",iskalnik v knjižnici  ter še zavihki na dnu zaslona.
**Pokriva:**US-04,US-05,US-11

### Homepage
![Homepage](img/IMG_1664.png)`›

Uporabnik domača stran,vidi nove pesmi,nove pesmi najljubših artistov,priporočene pesmi ter še ostale stvari **Pokriva:** US-05

### AddSongPlaylist
![AddSongPlaylist](img/IMG_1665.png)`›

Uporabnik lahko vidi vse playliste in lahko doda pesem v kateregakoli od njih(lahko tudi več kot 1),ter še lahko ustvari playlist in se bom avtomatsko dodala v playlist **Pokriva:** US-01,US-011,

#### Poslušalna statistika

![Poslušalna statistika](img/IMG_1662.png)`›

Uporabnik ima pregled na svoje najbolj poslušane pesmi/pesnike v določenem časovnem obdobju(1D,7D,30D,ALLTime) **Pokriva:** US-07


#### Iskalnik

![Iskalnik](img/IMG_1663.png)`›

Uporabnik vnese nek niz in aplikacija mu vrne artiste,albume,pesmi ki ustrezajo na začetku ima tudi svojo iskalno zgodovino **Pokriva:** US-04


#### Playlist

![Playlist](img/IMG_1671.png)`›

Uporabnik lahko vidi vse podrobnosti o playlist ime,število pesmi,vrstni red pesmi ter še lahko "shuffle" play in začne predvajati playlist **Pokriva:** US-01,US-05
#### Queue

![Queue](img/IMG_1668.png)`›

Uporabnik lahko vidi vse podrobnosti o queue trenutni vrstni red pesmi,vse pesmi,lahko jih odstrani,doda v playlist **Pokriva:** US-05,US-06
#### Album

![Album](img/IMG_1667.png)`›

Uporabnik lahko vidi vse podrobnosti o albumu ime,število pesmi,vrstni red pesmi,pesniki ter še lahko "shuffle" play in začne predvajati album **Pokriva:** US-04

### Artist
![Artist](img/IMG_1666.png)`›

Uporabnik lahko vidi vse podrobnosti o artistu ime,število pesmi,featuri,albumiv in začne predvajati vse pesmi pesnika **Pokriva:** US-04

---

## 5. Arhitektura

### 5.1 Kontekst (C4, raven 1)

Aplikacija je samostojen sistem brez strežnika:vsi podatki so na napravi.Zunanjega sta le API-ja naprave za biometrično prijavo (LocalAuthentication) in za predvajanje ter nadzor zvoka(AVFoundation,MediaPlayer)
```mermaid
flowchart TB
    U([Uporabnik]) -->|posluša muziko, ureja playliste| APP[Music App<br/>mobilna aplikacija iOS]
    APP -->|prijava z obrazom| LA[LocalAuthentication<br/>FaceID]
    APP -->|predvajanje zvoka| AV[AVFoundation<br/>AVPlayer, AVAudioSession]
    APP -->|nadzor na zaklepaju in iz slušalk| MP[MediaPlayer<br/>MPRemoteCommandCenter]


```

### 5.2 Vsebniki (C4, raven 2) (če velja)

Aplikacija nima lastnega strežnika ali zunanjih storitev,zatom sistem sestavljata le aplikacije in njena lokalna shramba na napravi

```mermaid
flowchart LR
    APP[Music App<br/>SwiftUI] --> LDB[(SwiftData<br/>lokalna baza na napravi)]
    APP --> JSON[(JSON datoteka<br/>baza, več kot 12.000 pesmi)]
```

### 5.3 Plasti aplikacije

Kodo delimo na 3 plasti.Zaslone pišemo v SwiftUI.Stanje zaslonov vodijo razred @Observable,ki jih zasloni prejmejo kot @EnvironmentObject:AuthManager(registracija,plan,uporabnika,faceID),AudioPlayerManager(predvajanje pesmi,queue,playlist,beleženje ter vse ostalo potrebno za delovanje predvajanje pesmi).Podatkovna plast je SwiftData:ModelContainer z modeli iz razdelka 6;pesmi preberemo ob prvem zagonu iz JSON datoteke,ter jih naložimo iz lokalne naprave v aplikacijo(datoteke pesmi).

```mermaid
flowchart LR
    UI[SwiftUI zasloni] --> VM[Managerji / stanje<br/>AuthManager, AudioPlayerManager]
    VM --> R[SwiftData ModelContainer]
    R --> L[(SwiftData shramba<br/>na napravi)]
    VM --> J[JSON bralnik<br/>knjižnice]
```

---

## 6. Podatkovni model


```mermaid
erDiagram
    ENTITETA_A ||--o{ ENTITETA_B : "‹povezava›"
    ENTITETA_A {
        string id PK
        string ime
    }
    ENTITETA_B {
        string id PK
        string entitetaAId FK
    }
```

### User

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| ‹id› | ‹string› | da | ‹…› |
| ‹id› | ‹string› | da | ‹…› |
| ‹id› | ‹string› | da | ‹…› |
| ‹id› | ‹string› | da | ‹…› |

**Hramba:** samo na napravi

### Playlist

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| ‹id› | ‹string› | da | ‹…› |


### Genre

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| ‹id› | ‹string› | da | ‹…› |


### Album

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| ‹id› | ‹string› | da | ‹…› |



---

## 7. Zunanji vmesniki (če velja)

Aplikacija ne uporablja zunanjih spletnih API-jev,ker so vsi podatki lokalni,zato razdelkov za zunanje API-je ni.Uporablja naslednje API-je naprave



### API-ji naprave

| API | Dovoljenje | Za kaj |
|---|---|---|
| LocalAuthentication | NSFaceDUsageDescription | Prijava s FaceID(US-03) |
| AVFoundation(AvPlayer,AVAudioSession) | Brez posebnega dovoljenja | Predvajanje zvoka,predvajanje v ozadju,izhod prek bluetooth slušalk(US-05,US-10) |
| MediaPlayer(MPRemoteCommandCenter,MPNowPlayingInfoCenter) | Brez dovoljenja | Nadzor predvajanja na zaklepaju in in slušalk,prikaz naslova in časa na zaklepaju(US-10) |


**Napake:** ker aplikacija ne komunicira z omrežje napak 4xx/5xx ni.Napake API-jev naprave so obdelane v scenarijih zgodb:zavrnjeno ali neuspešno FaceID pri US-03,manjkajoča zvočna datoteka pri US-05
---

## 8. Dinamika

### 8.1 ‹Ime poteka›

‹Sekvenčni diagram za najpomembnejši potek v aplikaciji. Če aplikacija uporablja oddaljene podatke, narišite vsaj dva, npr. oddajo podatkov in prijavo uporabnika. Kjer je napaka mogoča (ni povezave, strežnik vrne napako), jo diagram pokaže.›

```mermaid
sequenceDiagram
    actor U as ‹Vloga›
    participant A as Aplikacija
    participant S as ‹Strežnik›
    U->>A: ‹dejanje›
    A->>S: ‹zahteva›
    alt uspeh
        S-->>A: ‹odgovor›
        A-->>U: ‹kaj vidi uporabnik›
    else napaka
        S-->>A: ‹napaka›
        A-->>U: ‹sporočilo o napaki›
    end
```

---

## 9. Sledljivost

‹Tabelo posodabljajte med razvojem. Na zagovoru po njej pregledamo, kaj deluje. Zgodba je »narejena« šele, ko so njeni scenariji preverjeni.›

| Zgodba | Prioriteta | Zasloni | Preverjanje | Stanje |
|---|---|---|---|---|
| US-01 | ‹Must› | ‹…› | ‹ročni test po scenarijih / avtomatski test / demonstracija na zagovoru› | ‹načrtovano / v delu / narejeno› |

---

## 10. Zgodovina sprememb

| Različica | Datum | Spremembe |
|---|---|---|
| 1.0 | 1.9.2026 | Prva različica |
| 1.1 | 10.12.2026| Druga različica |
| 1.2 | 10.12.2026| Tretja različica |
| 1.3 | 10.12.2026| Četrta različica |
| 1.4 | 14.12.2026 | Peta različica |
| 1.5 | 15.12.2026 | Končna različica

---
