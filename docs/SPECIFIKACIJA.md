# Music App: funkcionalna specifikacija

| | |
|---|---|
| **Člani** | Anel Torić |
| **Repozitorij** | https://github.com/aneltoric123/Music-App |
| **Platforma in orodja** | iOS,Swift,SwiftUI,JSON,SwiftData |
| **Različica dokumenta** | 1.3 14.12.2026  |

---

## 1. Uvod

### 1.1 Namen

Aplikacija predvsem rešuje problem slabih in predragih aplikacij za poslušanje muzike.Aplikacija je namenjena uporabnikom,ki radi poslušajo muziko ter še plačajo za Apple Music/Spotify in so zelo nezadovoljni s storitvijo.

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
- Sledenje najljubših pesem in pesnikov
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
|Playlist| Primer seznam pesmi enega uporabnika v nekem vrstnem redu|
|Knjižnica | View oz.del aplikacije ,kjer so shranjeni uporabnikovi playlisti in najljubši pesniki|
|Baza| Vsi pesmi,pesniki in albumi,ki jih aplikacija ima shranjena v JSON datoteki|
|Queue|Vrstni red,ki se predvajajo zdaj in naslednje v vrsti|
|Plan| Naročinska raven/storitev uporabnik(Free,Tier 1,Tier 2,Tier 3),shranjena v modelu User|
|Statistika poslušanja|Zgodovina predvajanja določenega uporabnika:kolikokrat in koliko časa je uporabnik poslušal določeno pesnik in določene pesnike |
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
  Then Playlist se pojavi v uporabnikovi knjižnici in ima 0 pesmi

Scenario: Uporabnik ne vnese imena
  Given prijavljen uporabnik na zaslonu Knjižnica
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
  Given Uporabnik se hoče registrirati
  When Uporabnik vnese dva različna gesla
  Then Račun/Profile se ne ustvari in izpiše,da se gesli ne ujemata
```
### US-03: Prijava s FaceID

**Kot** uporabnik **želim** hitro prijavo z FaceID, **da** ne rabim vsakič vnašati gesla.

**Prioriteta:** Must

```gherkin
Scenario: Uspešno prijava s FaceID
  Given registriran uporabnik z omogočenim FaceID
  When Uporabnik odpre aplikacijo in se hoče prijaviti in aplikacija pregleda ali se ujema
  Then se uporabnik uspešno prijavi v svoj profil in lahko uporablja aplikacijo

Scenario: Neuspešna prijava s FaceID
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
  Then se v manj kot 1 sekundi vrne vse rezultate,ki ustrezajo določenemu nizu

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
  Then pesem/pesmi so odstranjene iz queue

Scenario: Queue prazen
  Given  uporabnik je na zadnji pesmi v queue,naslednje ni
  When  uporabnik odpre "view" za queue
  Then aplikacija izpiše prazen queue in po koncu pesmi ustavi predvajanje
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
Scenario: Spremenimo plan
  Given uporabnik ima plan free
  When uporabnik odpre "view" za plane ter izbere novi plan
  Then uporabnik uspešno spremeni plan ter dobi vse benefite določenega plana

Scenario: Neuspešna sprememba plana
  Given   uporabnik ima plan free
  When  uporabnik odpre "view" za plan, ampak sprememba je neuspešna
  Then uporabnika še vedno na free planu
 ``` 
  ### US-09: Uporaba brez interneta

**Kot** uporabnik **želim** imeti možnost uporabe aplikacije brez interneta **da** lahko zmanjšam porabo mobilnih podatkov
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
  ### US-10: Nadzor predvajanja izven aplikacije

**Kot** uporabnik **želim** imeti možnost predvajanja izven aplikacije  **da** lahko poslušam glasbo v ozadju,medtem ko delam druge stvari
**Prioriteta:** Must

```gherkin
Scenario: Odklenemo telefon in vidimo zaklepaj
  Given predvajanje glasbe v ozadnju in zaklenjen telefon
  When uporabnik tapne "play next"
  Then pesem se začne igrati in lahko jo poslušamo

Scenario: Play brez predvajanja
  Given  aplikacija v ozadju brez predvajanja
  When  na slušalkah pritisne gumb »play«
  Then se predvaja zadnja predvajana pesem; če te ni, se nič ne zgodi
 ``` 
   ### US-11: Priljubljene pesmi in izvajalci

**Kot** uporabnik **želim** imeti  možnosti sledenje svojim najljubšim pesnikov **da** lahko vidim kdaj izdajo novo pesem
**Prioriteta:** Must

```gherkin
Scenario: Označitev priljubljenega pesnika
  Given isčemo pesnika v iskalniku
  When tapnemo na opcije in kliknemo "follow artist"
  Then vsakič ko pesnik objavi novo pesem uporabnik lahko vidi

Scenario: Odstranimo označitev priljubljenega pesnika
  Given  isčemo pesnika v iskalniku
  When tapnemo na opcije in kliknemo "unfollow artist"
  Then uporabnik ne več "followa" pesnika
 ``` 

### Won't (zavestno izpuščeno)

- Wrapped: Letni povzetek poslušanja ni v tej različici;statistika pokriva le dosedanje poslušanje v aplikaciji
- Zaslužek denarja: plana Free in Tier naročnine so samo simulirane znotraj aplikacije;pravega plačilna sistema ni.

---

## 3. Nefunkcionalne zahteve



| Oznaka | Kategorija | Zahteva | Kako preverimo |
|---|---|---|---|
| NFR-01 | Zmogljivost | Nalaganje baze z več kot 12000 pesmi iz lokalne naprave traja manj kot 5 sekund,iskanje deluje v manj kot 1 sekundi | Ročni časovnik na napravi |
| NFR-02 | Varnost | Uporabimo hash za gesla;dostop do aplikacije ščitimo z FaceID,biometrika aplikacije ne shranjuje(upravlja iOS) | Pregled kode in poskus prijave z napačnim obrazom |
| NFR-03 | Dostopnost | vse dotikalne površine so velike vsaj 44 × 44 pt (iOS) | Pregled vseh zaslonov |
| NFR-04 | Združljivost | Aplikacija deluje na iOS 17.0 ali novejšem,samo na Iphone | zagon na simulatorjih iPhone z iOS 17 in iOS 18 |
| NFR-05 | Zanesljivost | Aplikacija lahko deluje brez omrežne povezave,ker so vsi podatki na napravi;po zaprtju se shrani stanje aplikacije | Ročni test v letalskem načinu in prisilno zaprtje aplikacije |

### 3.1 Osebni podatki in dovoljenja


| Podatek ali dovoljenje | Zakaj ga potrebujemo | Kdaj ga zahtevamo | Kje je shranjen |
|---|---|
| Uporabniško ime| Omogoča povezovanje uporabnika z določenimi podatki |Zahtevamo,ko dostopamo do točnih podatkov od uporabnika(playlist,statisika,zgodovina ipd.) | Znotraj aplikacije(Environment Object AuthManager) |
|FaceID|Za prijavo v aplikacija|Da dokažemo ali je to res pravilni uporabnik(Avtentikacija)| Znotraj Aplikacije  (Environment Object AuthManager)|
|Podatki o poslušanju| Za prikaz statisike poslušanja | Vsakič ko uporabnik želi pogledati svojo poslušalno statistiko | Lokalno na napravi,SwiftData|

---

## 4. Uporabniški vmesnik

### 4.1 Tok zaslonov

```mermaid
flowchart LR
    PR[Prijava/Registracija] -->|uspešna prijava| HP[HomePage]
    HP -->|zavihek| I[Iskanje]
    HP -->|zavihek| K[Knjižnica]
    K --> |tap na playlist| PL[Podrobnosti playlista]
    HP -->|zavihek| N[Nastavitve]
    N --> |tap na statistiko| ST[Prikaz statistike]
    N --> |tap na naročnine| NT[Prikaz možnih naročnin]
    N --> |logout| PR[Prijava/Registracija]
    I --> |tap na pesem| MP[Miniplayer Predvajalnik]
    I --> |tap na album| A[Album]
    I --> |tap na artist| ART[Artist]
    MP --> |tap na MP| Q[Queue]
    Q --> |tap na Add Playlist| AddP[Add Playlist Song]
    
 ```

### 4.2 Zasloni

Za vsak zaslon imamo screenshot v docs/img/;opis navaja elemente na zaslonu

### Prijava/Registracija

<img src="img/IMG_1844.jpeg" width="300" alt="Prijava/Registracija">


Uporabnik vnese uporabniško in geslo ter se registrira ali prijavi;ob naslednjih prijavah se prijavi s FaceID **Pokriva:** US-02


#### Knjižnica

<img src="img/IMG_1660.png" width="300" alt="Knjižnica">

Knjižnica uporabnika: seznam playlistov uporabnika,gumb nov playlist,"following artists",iskalnik v knjižnici  ter še zavihki na dnu zaslona.
**Pokriva:**US-04,US-05,US-11

### Homepage

<img src="img/IMG_1664.png" width="300" alt="Homepage">

Uporabnik domača stran,vidi nove pesmi,nove pesmi najljubših artistov,priporočene pesmi ter še ostale stvari **Pokriva:** US-05

### AddSongPlaylist

<img src="img/IMG_1665.png" width="300" alt="AddSongPlaylist">

Uporabnik lahko vidi vse playliste in lahko doda pesem v kateregakoli od njih(lahko tudi več kot 1),ter še lahko ustvari playlist in se bo avtomatsko dodala v playlist **Pokriva:** US-01,US-11

### Poslušalna statistika

<img src="img/IMG_1662.png" width="300" alt="Poslušalna statistika">

Uporabnik ima pregled na svoje najbolj poslušane pesmi/pesnike v določenem časovnem obdobju(1D,7D,30D,ALLTime) **Pokriva:** US-07


### Iskalnik

<img src="img/IMG_1663.png" width="300" alt="Iskalnik">

Uporabnik vnese nek niz in aplikacija mu vrne artiste,albume,pesmi ki ustrezajo na začetku ima tudi svojo iskalno zgodovino **Pokriva:** US-04


### Playlist

<img src="img/IMG_1671.png" width="300" alt="Playlist">

Uporabnik lahko vidi vse podrobnosti o playlistu ime,število pesmi,vrstni red pesmi ter še lahko "shuffle" play in začne predvajati playlist **Pokriva:** US-01,US-05
### Queue


<img src="img/IMG_1668.png" width="300" alt="Queue">

Uporabnik lahko vidi vse podrobnosti o queue trenutni vrstni red pesmi,vse pesmi,lahko jih odstrani,doda v playlist **Pokriva:** US-05,US-06
### Album

<img src="img/IMG_1667.png" width="300" alt="Album">

Uporabnik lahko vidi vse podrobnosti o albumu ime,število pesmi,vrstni red pesmi,pesniki ter še lahko "shuffle" play in začne predvajati album **Pokriva:** US-04

### Artist

<img src="img/IMG_1666.png" width="300" alt="Artist">

Uporabnik lahko vidi vse podrobnosti o artistu ime,število pesmi,featuri,albumi in začne predvajati vse pesmi pesnika **Pokriva:** US-04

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

### 5.2 Vsebniki (C4, raven 2)

Aplikacija nima lastnega strežnika ali zunanjih storitev,zato sistem sestavljata le aplikacije in njena lokalna shramba na napravi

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
    ALBUM ||--o{ SONG: "vsebuje"
    ARTIST ||--o{ ALBUM: "izda"
    ARTIST ||--o{ SONG: "izvaja"
    GENRE ||--o{ SONG: "pripada"
    USER ||--o{ PLAYLIST: "ustvari"
    USER ||--o{ PLAYHISTORY: "posluša"
    SONG ||--o{ PLAYHISTORY: "beleži "
    USER ||--o{ SONG: "blokira pesem"
    USER ||--o{ ARTIST: "blokira"
    USER ||--o{ ARTIST: "followa"
    USER ||--o{ SONGSEARCHHISTORY: "išče"
    USER ||--o{ ARTISTSEARCHHISTORY: "išče"
    USER ||--o{ ALBUMSEARCHHISTORY: "išče"
    USER ||--o{ SEARCHHISTORY: "išče"
    PLAYLIST ||--o{ PLAYLISTSONGS : "vsebuje"
    ALBUM ||--o{ ALBUMSEARCHHISTORY: "beleži"
    SONG ||--o{ SONGSEARCHHISTORY: "beleži"
    ARTIST ||--o{ ARTISTSEARCHHISTORY: "beleži"
```

### Playlist

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| id_playlist | UUID | da | id |
| name | String | da | ime playlist |
| shuffle | Bool | da | shuffle play,ko uporabnik hoče predvajati playlist ali se bo naključno ali v zaporedju predvajal |
| owner | User | da | lastnik playlista |
| entries | [PlaylistSongs] | da | reševanje M:N relacije |

### Genre

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| id_genre | Int | da | id |
| name | String | da | ime žanra |
| songs | [Song] | da | vse pesmi ki pripadajo temu žanru |


### Album

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| id_album | Int | da | id |
| name | String | da | ime albuma |
| artists | [Artist] | da | Pesniki v Albumu |
| songs | [Song] | da | Pesmi v Albumu |

### Artist

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| id | Int | da | id |
| name | String | da | ime pesnika |
| albums | [Album] | da | albumi od pesnika |
| songs | [Song] | da | Pesmi od pesnika |

### Song

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| id_song | Int | da | id |
| title | String | da | ime pesmi |
| filepath | String | da | pot do datoteke |
| genre | Genre | ne | Žanr od pesmi |
| album | Album | ne | Album od pesmi |
| artists | [Artist] | da | pesniki v pesmi |
| primaryArtistId | Int | ne | glavni pesnik pesmi |


### PlayHistory

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| id | UUID | da | id |
| playedAt | Date | da | kdaj je pesem bila predvajana |
| secondsPlayed | Double | da | sekund predvajanja pesmi |
| completed | Bool | da | ali je pesem bila predvajana do konca |
| user | User | da | Uporabnik |
| song | Song | da | Pesem |

### PlaylistSongs

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| playlistSongs_id | UUID | da | id |
| order | Int | da | vrstni red pesmi v playlistu |
| timeAdded | Date | da | kdaj je bila pesem dodana v playlist |
| playlist | Playlist | da | Playlist |
| song | Song | da | Pesem |

### Album/Artist/Song/SearchHistory

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| id | UUID | da | id |
| date | Date | da | kdaj je bilo iskano |
| album/text/artist/song | Album/String/Artist/Song | da | ali je bila iskana pesem,pesnik,album oz. text |
| user | User | da | Uporabnik |

**Hramba:** Podatki so shranjeni na napravi.Glavni vir podatkov je JSON datoteka.Za dostop pa imamo SwiftData.

### User

| Atribut | Tip | Obvezen | Opis |
|---|---|---|---|
| id | UUID | da | id |
| username | String | da | uporabniško ime |
| password | String | da | hashirano geslo |
| plan | String | da | plan od uporabnika |
| salt | String | da | sol za geslo,bolj varno |
| blockedSongs | [Song] | da | blokirane pesmi |
| blockedArtists | [Artist] | da | blokirani pesniki |
| followedArtists | [Artist] | da | pesniki,ki jih uporabniki sledi(following) |
| playlists | [Playlist] | da | playlist od uporabnika |
| PlayHistory | [PlayHistory] | da | Poslušalna statistika uporabnika |
| albumSearchHistory | [Album] | da | iskalna zgodovina uporabnika za albume |
| songSearchHistory | [Song] | da | iskalna zgodovina uporabnika za pesmi |
| artistSearchHistory | [Artist] | da | iskalna zgodovina uporabnika za pesnike |
---

## 7. Zunanji vmesniki

Aplikacija ne uporablja zunanjih spletnih API-jev,ker so vsi podatki lokalni,zato razdelkov za zunanje API-je ni.Uporablja naslednje API-je naprave



### API-ji naprave

| API | Dovoljenje | Za kaj |
|---|---|---|
| LocalAuthentication | NSFaceIDUsageDescription | Prijava s FaceID(US-03) |
| AVFoundation(AVPlayer,AVAudioSession) | Brez posebnega dovoljenja | Predvajanje zvoka,predvajanje v ozadju,izhod prek bluetooth slušalk(US-05,US-10) |
| MediaPlayer(MPRemoteCommandCenter,MPNowPlayingInfoCenter) | Brez dovoljenja | Nadzor predvajanja na zaklepaju in iz slušalk,prikaz naslova in časa na zaklepaju(US-10) |


**Napake:** ker aplikacija ne komunicira z omrežjem, napak 4xx/5xx ni.Napake API-jev naprave so obdelane v scenarijih zgodb:zavrnjeno ali neuspešno FaceID pri US-03,manjkajoča zvočna datoteka pri US-05
---

## 8. Dinamika

### 8.1 Predvajanje pesmi

Najpomembnejši potek v aplikaciji:uporabnik izbere pesem,aplikacija jo predvaja in beleži poslušanje.Ker aplikacija nima strežnika,je napaka mogoča le,če zvočne datoteke pesmi ni.

```mermaid
sequenceDiagram
    actor U as Uporabnik
    participant V as Zaslon Iskalnik
    participant P as PlayerManager
    participant A as AVPlayer
    participant D as SwiftData
    U->>V: tap na pesem
    V->>P: predvajaj(pesem)
    alt zvočna datoteka obstaja
        P->>A: naloži in zaženi predvajanje
        A-->>P: predvajanje teče
        P->>P: posodobi MPNowPlayingInfoCenter (naslov, izvajalec, čas)
        P->>D: shrani PlayHistory(pesem, predvajanoOb)
        P-->>U: prikaže predvajalnik z naslovom in trajanjem
    else datoteka manjka
        P-->>U: sporočilo »Pesmi ni mogoče predvajati« in preskok na naslednjo pesem
    end
```

### 8.2 Prijava s FaceID

Drugi potek:prijava uporabnika z biometriko,z vejo za neuspešno prepoznavanje

```mermaid
sequenceDiagram
    actor U as Uporabnik
    participant A as AuthManager
    participant LA as LocalAuthentication
    U->>A: odpri aplikacijo
    A->>LA: evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics)
    alt uspešno prepoznavanje obraza
        LA-->>A: uspeh
        A-->>U: prikaže zaslon HomePage
    else neuspešno prepoznavanje ali zavrnitev
        LA-->>A: napaka
        A-->>U: zahteva,dokler ni pravilen obraz
    end
```

### 8.3 Stanja:predvajalnik

Objekt s stanji je predvajalnik(AudioPlayerManager)

```mermaid
stateDiagram-v2
    [*] --> Zastavljen
    Zastavljen --> Predvaja : play
    Predvaja --> Pavza : pause ali prekinitev (klic, druga aplikacija)
    Pavza --> Predvaja : play
    Predvaja --> Zastavljen : konec queue ali stop
    Pavza --> Zastavljen : stop
```

### 8.4 Algoritem:statistika najbolj poslušanih pesmi

Vhod: seznam dogodkov poslušanja iz SwiftData: songId(UUID),predvajanoOb(Date),sekunde(Int),completed(Bool),pa relationship med User in Song

Izhod: seznam  vseh pesmi z naslovom(String) in številom predvajanj(Int)

Pravilo: dogodke združi po songId,preštej dogodke vsake skupine,razvrsti skupine padajoče po številu predvajanj in vzemi vse po vrstnem redu.Pesem zabeležimo v bazo le če jih je uporabnik poslušal vsaj za 30 sekund.

Robni primeri:prazen seznam dogodkov pomeni prazen rezultat in izpis "No data.Start listening to music!".

Primer: dogodki v bazi pesem A*3,pesem B*1,pesem C*1.Rezultat:A(3 -predvajanja),B(1),C(1)


---

## 9. Sledljivost


| Zgodba | Prioriteta | Zasloni | Preverjanje | Stanje |
|---|---|---|---|---|
| US-01 | Must | Podrobnosti playlista,Add Song playlist,Knjižnica | ročni test po scenarijih | narejeno |
| US-02 | Must | Prijava/Registracija | ročni test po scenarijih | narejeno |
| US-03 | Must | Prijava/Registracija,profil | ročni test po scenarijih| narejeno |
| US-04 | Must | Iskalnik,Knjižnica |ročni test po scenarijih | narejeno |
| US-05 | Must | Predvajalnik |ročni test po scenarijih | narejeno |
| US-06 | Should | Queue,Predvajalnik,Podrobnost playlista | ročni test po scenarijih | narejeno |
| US-07 | Must | Statistika | ročni test po scenarijih |narejeno |
| US-08 | Must | Profil/Nastavitve in plan | ročni test po scenarijih | narejeno |
| US-09 | Could | Predvajalnik | ročni test po scenarijih | narejeno |
| US-10 | Must | Predvajalnik,Queue | ročni test po scenarijih | narejeno |
| US-11 | Must | Playlist,Knjižnica,Predvajalnik | ročni test po scenarijih | narejeno |



---

## 10. Zgodovina sprememb

| Različica | Datum | Spremembe |
|---|---|---|
| 1.0 | 11.12.2026 | Prva različica |
| 1.1 | 12.12.2026 | Druga različica |
| 1.2 | 13.12.2026 | Tretja različica |
| 1.3 | 14.12.2026 | Končna različica |

---
