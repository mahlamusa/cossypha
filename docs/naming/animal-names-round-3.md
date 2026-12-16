# Naming round 3: African, Amazon and mythology names

This round follows `docs/naming/animal-names-round-2.md`, which found no clean name. The brief this time was a bird or animal from the African savanna or the Amazon, or a name from mythology or science fiction, that can be justified by what the app does: capture the screen, record it, and edit the result.

The method is the same as round 2 (taken from `docs/naming/zoril-due-diligence.md`), with the order changed so the cheap checks that killed round 2's best names run first:
1. Story: does the animal's behaviour or the figure's role connect to capture, recording or editing? Names with no link were dropped, however free they were.
2. Language and culture: omens, slurs, witchcraft and slang.
3. Same-market software: web search, plus a GitHub repository search sorted by most recently updated.
4. Namespaces: npm, crates.io, PyPI, GitHub user, Flathub, Snap, AUR, Debian, Homebrew formula and cask, and RDAP for `.com`, `.app`, `.io` and `.dev`. The bare domains of the shortlist were then fetched live.
5. Trademarks, for the shortlist only: WIPO Global Brand Database (which includes EUIPO and many national registers), USPTO, and IP Australia.

Checks were run on **2026-12-16**. This is a desk screen, not a legal clearance opinion. Before you commit to a name, have a trademark attorney run a full clearance search.

Labels used below:
- **[verified]**: checked directly against a registry, an API or a live page.
- **[search]**: taken from web-search results.
- **[inferred]**: my own judgement or reasoning, not something I verified.

---

## 1. Verdict

No name came through clean, but two came close. **Mousebird** is the cleanest: no trademark anywhere I could search, and its only clash is a mapping-SDK consultancy with the same name. **Cossypha** has the better story, a real African mimic, but its WIPO check didn't run.

| Name | Verdict | Story | One-line reason |
|---|---|---|---|
| **Mousebird** (cleanest) | **AMBER, low** | An African bird named for scurrying along branches like a mouse; it follows the pointer | No mark containing MOUSEBIRD in WIPO, the USPTO (including `mousebird*` and `mousebyrd`) or IP Australia. No screen, video or capture software uses the name. Every package and store name is free. `.app`, `.io`, `.dev`, `getmousebird.com` and `mousebirdapp.com` are free; `mousebird.com` is parked and offered for sale. **Mousebird Consulting** is a mobile-mapping consultancy whose WhirlyGlobe-Maply SDK (845 stars, pushed 2026-12-11, README says no longer actively maintained) is used in weather apps. It holds the `mousebird` GitHub user but no registered mark I could find. Different market, same name. |
| **Cossypha** (best story) | **AMBER, low** (TMview clear, see section 6) | The genus of the African robin-chats. The red-capped robin-chat copies the songs of about 40 other species, and the chorister robin-chat copies dogs, people and car alarms: record and playback | No USPTO or IP Australia mark. No software found. Every package and store name free; `.app`, `.io` and `.dev` free; `cossypha.com` registered but doesn't load. WIPO rendered a blank page; TMview later showed no marks in the EU, Germany or 70+ other offices. A Greek-derived genus name, hard to say ("koss-IF-uh" [inferred]). |
| Oropendola | AMBER | An Amazon bird that weaves long hanging nests: stitching clips together | 22 marks in WIPO, mostly Spain and Latin America, none in class 9. One Costa Rican class 42 mark is a design studio. No US mark, no Australian mark, no software found. It is a common Spanish word, so it won't feel distinctive to Spanish speakers, and it is long. |
| Kasuku | RED for software (see section 6) | Swahili for parrot, a bird that copies and repeats what it hears: record and playback | No class 9 or 42 mark among the 20 of 24 WIPO marks I could read. Those marks show it is a household brand in Kenya and the region (Twiga exercise books, Kasuku safety matches), and a US food mark is live. Every bare domain is registered. A small Electron "household ledger" app called Kasuku was pushed in November 2026. |
| Secretarybird | AMBER, leaning RED | Its crest is said to look like a clerk's quill pens, so a bird that takes notes | **secretarybird** (a GitHub project with a Homebrew tap, December 2026) is "private dictation that runs on your Mac", a desktop recording tool. A tech consultancy runs `secretarybird.io`. The only class 9 mark found, THE SECRETARY BIRD (Software Toolworks), ended in 1995. Long to type. |
| Uirapuru | RED (crowded) | A Brazilian legend: when the musician wren sings, the forest stops to listen | 123 WIPO marks; the first page is all Brazilian. `uirapuru.dev` is a Brazilian custom-software company. |
| Inkwazi | AMBER, not checked further | The Zulu name for the African fish eagle [inferred], which spots fish from far away and snatches them | Every namespace free except `.com` (for sale). A Zambian software firm is called **Nkwazi Technologies** (Nyanja for eagle), one letter away. Trademarks were not checked. |
| Impundulu | RED | The Zulu and Xhosa lightning bird: a flash, like a screenshot | In folklore it is a vampiric familiar sent by a witch to attack enemies. |
| Hamerkop | RED | Builds huge nests | In Xhosa and other folklore a hamerkop calling near a home is an omen of death or bad luck. |
| Honeyguide | AMBER, weak | Leads people to honey: tutorials guide people | An iOS app called HoneyGuide comes from a Shanghai AI and automation company. |
| Chronoscope, Chronovisor | AMBER, weak | A science-fiction device that shows the past: replay | Chronoscope is used by at least two time-tracking apps and a video cueing tool. |
| Anansi, Thoth, Seshat, Muninn, Huginn, Simurgh, Gamayun, Bennu, Sirin, Memex, Scryer, Farseer, Arara, Potoo, Shoebill | RED | Story-keepers, scribes, memory, far-seeing | Ruled out on namespaces alone: taken on npm or PyPI, GitHub and every domain checked [verified]. Huginn is a well-known open-source automation tool [inferred]. Memex is also on Snap and Homebrew [verified]. |
| Screened and dropped for having no capture, record or edit story | — | — | Turaco, klipspringer, gerenuk, aardwolf, caracal, serval, okapi, hyrax, dassie, bateleur, oxpecker, sunbird, kori, vanga, thekwane (the Zulu hamerkop; same folklore), hoatzin, jacamar, motmot, manakin, umbrellabird, tinamou, kinkajou, agouti, coati, arapaima, japu, kuntur, alkonost. Drongo also reads as an insult in Australian slang [inferred]. Caracal is also a Homebrew formula [verified]. |

**Overall**
- **Mousebird** is the cleanest name in three rounds: the only finding is an unregistered same-name consultancy in mapping software. Take it to a trademark attorney, and check the South African register (CIPC), which I couldn't search.
- **Cossypha** is the pick if the story matters more than the ease of saying it. It needs a WIPO check first.
- **Oropendola** is the backup if both fail clearance.
- Mythology and science-fiction names were only screened on namespaces, and only five generic sci-fi terms were tried.
- Brand-name sci-fi devices (Tricorder, Pensieve, Holodeck, Palantír, Cerebro) were not screened. Each is owned by a franchise or a company [inferred].

---

## 2. Why Mousebird fits

- **The bird** [search]: mousebirds (order Coliiformes) are African birds; that they live only in sub-Saharan Africa is from general knowledge [inferred]. Most sources say the name comes from the way they scurry along branches and through the undergrowth like mice. Others point to their soft, fur-like feathers.
- **The app** [inferred]: a screen recorder follows the mouse. The cursor is in every recording, and the app's settings already include "Show Mouse Cursor". The name also says "bird", which keeps the animal theme, and it is a plain English word that is easy to spell and say.
- **Weakness** [inferred]: the link is a pun on "mouse" more than a behaviour like mimicry or capture. Users may assume it's a mouse utility. The tagline has to say what the app does.

---

## 3. Findings

### Mousebird
- **Trademarks**
  - WIPO Global Brand Database, "contains the word" mousebird: no results [verified]. Control: MENURA returned its two German marks in the same session.
  - USPTO wordmark mousebird, `mousebird*` and the near spelling `mousebyrd`: no results [verified]. Control: ZORIN returned 5 marks. A two-word search for "mouse bird" can't be isolated in the USPTO tool (it matched 5,749 marks for MOUSE), so the two-word form was not checked in the US.
  - IP Australia mousebird: 0 results [verified]. Control: lyrebird returned 33.
- **Same market**
  - Web search (extended mode) for Mousebird as an app, software, startup or product: only Mousebird Consulting [search]. Its site describes geospatial display for mobile devices, with clients including Dark Sky and Met Office Weather.
  - GitHub repository search: 7 repos, none a recorder; two mirror WhirlyGlobe-Maply [verified].
  - The GitHub user `mousebird` is Steve Gifford of Mousebird Consulting, created 2011. The org `mousebird-consulting-inc` hosts WhirlyGlobe (845 stars, last pushed 2026-12-11) [verified]. Its README says the toolkit is no longer actively maintained [search].
- **Namespaces** [verified]
  - Free: npm, crates.io, PyPI, Flathub, Snap, AUR, Debian, Homebrew formula and cask.
  - Free: `mousebird.app`, `mousebird.io`, `mousebird.dev`, `getmousebird.com`, `mousebirdapp.com`, and GitHub users `getmousebird`, `mousebirdapp`, `mousebird-app`.
  - Taken: `mousebird.com` (a parked page that says the domain may be for sale), GitHub user `mousebird`.

### Oropendola
- **Trademarks** [verified]
  - WIPO: 22 marks, in Costa Rica, Spain, Mexico and Peru, for furniture, clothing, wine, food, lodging, an orchestra and a baby product. None in class 9. One class 42 mark is a Costa Rican design-and-crafts studio.
  - USPTO: no results. IP Australia: 0.
- **Same market**: no software found by web search [search]. GitHub has 4 repos, one a 2018 CLI preprocessor [verified].
- **Namespaces** [verified]: every package and store name is free; `.app`, `.io`, `.dev`, `getoropendola.com` and `oropendolaapp.com` are free. `oropendola.com` is registered but doesn't load. GitHub user `oropendola` is taken.

### Kasuku
- **Trademarks** [verified]
  - WIPO: 24 marks, mostly Kenya, also Malawi, Zambia, Uganda, India, Canada and the UK, for exercise books, matches, food, soap and clothing. No class 9 or 42.
  - WIPO page text listed 20 of the 24 results; the other 4 were not read.
  - USPTO: KASUKU, Reg. 6937288, live, classes 29, 30 and 31 [verified]. The owner is probably Shashi Foods, which holds the matching Canadian mark [inferred].
  - IP Australia: one result, owner OC Office Comforts, removed [verified]; the wordmark itself was not legible in my capture.
- **Same market**: GitHub has 78 repos; one is an Electron household-ledger app (November 2026) [verified]. No recorder found [search].
- **Namespaces** [verified]: all package and store names free; `.com`, `.app`, `.io` and `.dev` all registered (none loaded); `getkasuku.com` and `kasukuapp.com` free; GitHub user `kasuku` taken.
- **Language** [inferred]: "parrot" can also mean someone who repeats without understanding.

### Secretarybird
- **Same market** [verified]: `jacobcbeaudin/secretarybird`, "Private dictation that runs on your Mac", has its own Homebrew tap and was pushed on 2026-12-05. `secretarybird.io` is "Secretary Bird Tech Consulting".
- **Trademarks** [verified]: WIPO "secretarybird" found one expired Sri Lankan tea mark. "secretary bird" includes THE SECRETARY BIRD, class 9, US, ended 1995, and a live UK class 33 mark. USPTO shows the same dead class 9 mark. IP Australia has one old class 16 mark.
- **Name origin** [search]: the quill-pen story is the popular one; some sources think the name is a corruption of Arabic *saqr-et-tair* ("hunter bird").

### Cossypha
- **Story** [search]: Duke researchers describe the red-capped robin-chat as Africa's master of vocal imitation, copying the songs and duets of dozens of species. The chorister robin-chat also copies dogs, people and car alarms.
- **Trademarks** [verified]: USPTO no results; IP Australia 0. WIPO did not render (blank page twice), so not checked.
- **Same market**: no software found [search]; one GitHub repo, a bird-ringing study [verified].
- **Namespaces** [verified]: all package and store names free, including the Homebrew cask; `.app`, `.io`, `.dev` free; `cossypha.com` registered but doesn't load.

### Uirapuru, Inkwazi, Impundulu, Hamerkop
- **Uirapuru** [verified]: 123 WIPO marks; the first page of results is all Brazilian. `uirapuru.dev` is "Uirapuru Dev - Desenvolvimento de Software sob Medida". `uirapuru.com` is parked.
- **Inkwazi** [search]: Nkwazi Technologies, a Zambian custom-software firm. `inkwazi.com` says it is for sale [verified].
- **Impundulu** and **Hamerkop** [search]: see the folklore notes in the verdict table.

---

## 4. Not checked

- **South Africa (CIPC)**, **Kenya (KIPI)** and **Brazil (INPI)** directly. WIPO includes some of their records, but coverage is incomplete.
- **WIPO for Cossypha and Inkwazi**, and **"mouse bird" as two words** in WIPO and the USPTO (the USPTO tool matched every MOUSE mark).
- **Whether Mousebird Consulting** uses or claims the name as an unregistered mark for software, which a lawyer should weigh.
- **The goods behind the Kenyan Kasuku marks** beyond the class numbers.
- **App stores** (Apple, Google Play, Microsoft Store) for Mousebird, by name.

---

## 5. If Mousebird is chosen

- Reverse-DNS identifier: `app.mousebird.*` if `mousebird.app` is registered, or `com.getmousebird.app`.
- The rename still has to cover the Print Screen helper, package scripts and README, which use `linux-capture`, as round 2 noted.
- Register the domains and package names before announcing, and file a trademark in class 9 where you sell.

---

## 6. Further checks on the top four

Run the same day, on the two leads (Mousebird, Cossypha) and the two backups (Oropendola, Kasuku).

### Summary

| Check | Mousebird | Cossypha | Oropendola | Kasuku |
|---|---|---|---|---|
| TMview (EU, Germany and 70+ offices) [verified] | None, as one word or two | None | 28 marks, none in class 9; class 42 only the Costa Rican design studio | Class 42 **KASUKU LEARNING HUB**, filed in Uganda on 2026-11-11 by EduMerc Enterprise. No Latin-script KASUKU in class 9 |
| USPTO near names [verified] | `mousebird*`, `mousebyrd`: none. 474 live marks contain MOUSE, 297 in class 9 and related classes. Closest: **MOUSEFLOW** (website session recording; live US class 42, Reg. 5553948 and others) [search] | `cossypha`: none | none | Live food mark only |
| Extra domains [verified] | `.org`, `.co`, `.ai` free. `.net` registered 2026-02-21. `.com` registered 2010, expires 2027-10-08. `.co.za` registered | All free except `.com` (registered 2020). `.co.za` held by Dirty Prawn Lures (fishing lures) | `.app`, `.io`, `.dev` and `.co.za` free; `.com`, `.net`, `.org`, `.co`, `.ai` all registered | All eight checked TLDs registered, five of them since September 2025. `.co.za` free |
| App stores and package managers [verified] | No app named Mousebird in iOS or Mac App Store, Chocolatey, winget, Scoop or F-Droid | None | None | **Kasuku Tanzania - Buy & Sell** (iOS). None elsewhere |
| Social handles [verified] | Bluesky `mousebird` taken (empty, 0 posts). YouTube "MouseBird" is a Korean gaming channel. Mastodon.social free | Bluesky taken (a personal account, 4 posts). YouTube "Cossypha" channel exists. Mastodon.social free | Bluesky taken (0 posts). YouTube channel exists. Mastodon.social free | Bluesky taken (0 posts). YouTube channel exists. Mastodon.social free |
| Hacker News [verified] | 6 stories, all about WhirlyGlobe-Maply (2013–2018) | None | None | None |
| UK Companies House [verified] | MOUSEBIRD PROPERTY & INVESTMENTS LIMITED | None | None | KASUKU LTD (two), KASUKU HOUSE KITCHEN LTD, KASUKU (U.K.) LIMITED |
| Language | No slang found [inferred] | Greek *kossyphos*, "blackbird" [search]. Probably said "KOSS-ih-fuh"; the "syph" spelling may suggest syphilis to some English readers [inferred] | No slang or insult use in Spanish [search] | No slang sense recorded [search] |

### Mousebird Consulting
- The last code commit to WhirlyGlobe was on 2022-05-05; the most recent commit, on 2025-11-14, only updated the README [verified]. The "last pushed 2026-12-11" figure in section 3 reflects repository activity, not new releases.
- Its apps page lists client apps by their own names. I found no product sold under the name Mousebird [verified on the page; inferred for the business overall].
- It holds no registered mark that I found, and it works in a different market (mobile maps). A lawyer should still weigh its 15 years of use of the name for software consulting.

### What changed
- **Mousebird** stays the cleanest. The new risk is a crowded "Mouse-" field in the US, with MOUSEFLOW in session recording as the nearest neighbour. A crowded field usually means each mark is protected narrowly, which helps a newcomer register but also limits how far Mousebird itself could be protected [inferred]. A lawyer should look at MOUSEFLOW specifically.
- **Cossypha** is now clear in TMview, so the WIPO gap is closed for the EU and Germany. Its weaknesses are pronunciation and spelling, not conflicts.
- **Oropendola** is unchanged: crowded with non-software marks, and only three new domains free.
- **Kasuku** moves to **RED for software**. There is a fresh class 42 filing in Uganda, a Tanzanian app, and every domain has been bought up.

### Still not checked
- **WIPO Global Brand Database**: it showed a blank page again. TMview covered the same EU and German registers.
- **South Africa (CIPC)**: needs an e-services login.
- **X and Instagram handles**: both need a login to check.
- **Search crowding**: not measured. The bird-guide pages are likely to dominate results for all four names [inferred].
- **Full goods and services of the MOUSEFLOW registrations**: I read only third-party summaries.
