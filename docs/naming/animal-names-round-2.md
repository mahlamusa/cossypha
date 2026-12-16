# Naming round 2: animal names

This is the post-launch naming round that `.specs/001-windows-support.md` plans under "Final brand". It follows the method in `docs/naming/zoril-due-diligence.md` and stays away from the "Zor-" cluster.

The brief was an animal name that can be justified by what the app does: capture the screen, record it, and edit the result. Linux-specific names were excluded because a Windows version is planned.

Checks were run on **2026-12-16**. This is a desk screen, not a legal clearance opinion. Before you commit to a name, have a trademark attorney run a full clearance search.

Labels used below:
- **[verified]**: checked directly against a registry, an API or a live page.
- **[search]**: taken from web-search results.
- **[inferred]**: my own judgement or reasoning, not something I verified.

---

## 1. Verdict

No candidate came through clean. The best two each carry one serious risk that a lawyer has to rule on.

| Name | Verdict | Story | One-line reason |
|---|---|---|---|
| **Archerfish** (best of round) | **AMBER** | Spots its target from under the water, corrects for refraction, and knocks it down with one precise shot: aim, shoot, capture | No live mark in the EU (the only EU registration expired in 2020) or Australia. In class 9, BAE Systems holds it in the US and UK for underwater mine-disposal equipment including cameras, and a Shenzhen trading company holds it in Malaysia, the Philippines and Singapore (goods not checked). No same-market software except one 10-star screenshot script. Every package name is free, and so are `getarcherfish.com` and `archerfishapp.com`. The story covers capture only. |
| **Menura** | **RED in Germany and the EU, AMBER elsewhere** | The genus of the lyrebird, which copies any sound it hears and plays it back | Strongest story for a recorder. But **MENURA is a registered German trademark in class 9** (No. 302022227446, 2022), held by Menura Audio UG, and a Berlin company called Menura Media does dubbing, voice-over and subtitling. menura.app is a live language-learning app with audio, and a planned project called Menura covers stream recording and video cutting. |
| **Bowerbird** | AMBER, leaning RED | Collects objects, copies sounds, and arranges what it collects for display: capture, record, edit | Best overall story, worst market. A cross-platform desktop **image organiser called Bowerbird** appeared on Show HN in November 2026, and **BOWERBIRD PHOTOGRAPHY** is a live US mark in class 41 covering photo editing. |
| Muishond | AMBER | The South African name for the striped polecat (one of the Zoril doc's alternatives) | No US mark and no software found. It keeps the smell joke the Zoril doc warned about, and most users outside South Africa can't pronounce it. WIPO was not checked. |
| Polecast / Stripecast | AMBER, weak fit | Polecat or stripes, plus "cast" (Zoril doc alternatives) | No US marks, every namespace free, no software found. But "-cast" reads as a podcast or streaming app, and this app doesn't stream. WIPO was not checked. |
| Ictonyx | AMBER, weak | The striped polecat's genus (Zoril doc alternative) | No US mark and no software found. PyPI and .com are taken. Most people won't be able to spell or say it. |
| Toxotes | AMBER, weak | The archerfish's genus | Only US mark is TOXOTES MAKE EVERY DROP WORK (class 11, plumbing). Namespaces mostly free. It's harder to say than Archerfish and starts with "toxic". |
| Lyrebird | RED | Best possible story | **Lyrebird** is a packaged Linux voice changer: archived in December 2023 but still in Debian, and its repo documents Arch and Fedora packages. Lyrebird AI was bought by **Descript**, which makes a screen recorder and video editor, in 2019. Lyrebird stays out of the product and mascot names even if Menura is chosen. |
| Tarsier | RED | Eyes larger than its brain | **reworkd/tarsier** (about 1.8k stars) turns page screenshots into text for AI agents, and **bytedance/tarsier** is a video-language model family. |
| Galago | RED | Huge eyes, leaps onto prey | **Galago Pro** is a System76 laptop sold to Linux users. |
| Magpie, Cuttlefish, Kestrel, Dragonfly, Mantis, Shrike, Serval, Suricate, Caracal, Potoo | RED or weak | various | Taken on npm, PyPI, GitHub and every domain I checked [verified]. Several also clash with well-known products [inferred]: Magpie (a Windows window-scaling tool), Kestrel (the .NET web server), Cuttlefish (Android's virtual device) and Suricata (a network security tool). Potoo's story doesn't connect to capture. |

**Overall**
- **Archerfish** is the strongest candidate, if a lawyer confirms that the BAE class 9 registrations (mine-disposal equipment) and the Shenzhen registrations (goods unknown) don't block screen-capture software.
- **Menura** has the best story. Pursue it only if you don't plan to sell in Germany or the EU, or a lawyer finds that the German class 9 registration covers goods far enough from software.
- Otherwise run another round (section 6).

---

## 2. Method and what changed since the Zoril round

- **Gate order, from the Zoril lesson:** Zoril was free on every package index and still failed on a near-identical trademark in the same market. So the gates ran in this order: (1) software in the same market, (2) trademarks, including near spellings, (3) namespaces, (4) language and pronunciation. Package availability only breaks ties.
- **Candidate pool:** bare common animal words are taken almost everywhere. In the first batch, 17 of 18 names were taken on npm, GitHub and all four domains [verified]. So the pool moved to lesser-known species, genus names, local-language names and the Zoril doc's alternatives.
- **Registry screen** [verified]: npm, crates.io, PyPI, GitHub users, `.com`/`.app`/`.io`/`.dev` through registry RDAP, Flathub search, Snapcraft, the AUR, Debian sources, Homebrew formulae and Homebrew casks.
  - Controls: `vlc` was correctly reported as present (Flathub, Snap, Debian, Homebrew cask), and a nonsense string came back free in every column.
  - Two bugs were found and fixed before trusting the results: Debian's API answers HTTP 200 with `{"error":404}` for a missing package, and the Flathub parser was reading the wrong field.
- **Live domains:** each bare domain was also fetched, to see whether it is in use. That is how the first round found Zoril Systems.
- **USPTO** [verified]:
  - The `tmsearch.uspto.gov` backend now sits behind an AWS WAF challenge, so scripted queries no longer work. Searches were run through the search form in a browser instead.
  - Control: **ZORIN** correctly returned the live Zorin Technology Group registration 79248926 in classes 9, 38 and 42.
  - Wildcard control: `zori*` returned 14 marks, so a wildcard returning nothing is a real result.
  - Search links built into the URL return "No results" even for ZORIN, so don't rely on them.
- **WIPO Global Brand Database and IP Australia** [verified]: searched through their web forms. IP Australia's control (`lyrebird`) returned 33 marks. WIPO stopped loading results partway through the session, so only MENURA and ARCHERFISH were checked there.

---

## 3. Findings

### 3.1 Archerfish

**Story.** Archerfish shoot down insects above the water with a jet of water. They correct for the way light bends at the surface, and a 2024 eLife study shows they adjust their aim through trial and error [search: eLife 92909, Notre Dame]. Choosing a region and taking a screenshot maps onto aim and shoot. Recording and editing have no part in the story.

**Same-market software** [verified for GitHub, otherwise search]
- `susisu/archerfish` automates taking screenshots with Puppeteer. It has 10 stars and is the same function, but small.
- The other uses are a text-to-SQL benchmark (57 stars), a voice-to-prompt tool (1 star), itch.io games, and BAE's Archerfish mine neutraliser.

**Trademarks** [verified]

| Mark | Office | Status | Classes and goods |
|---|---|---|---|
| ARCHERFISH (BAE Systems Electronics) | USPTO, Reg. 2844254 | **Live** | 9, 13: underwater mine-disposal apparatus, including underwater cameras |
| ARCHERFISH (BAE Systems Electronics) | UK, UK00002269248 | **Live** | 9, 13 |
| ARCHERFISH (Shenzhen Zaichi Trading) | Malaysia, Philippines, Singapore (2024) | **Live** | 9. Goods not read; probably consumer electronics [inferred] |
| ARCHERFISH (NTEX Transportation) | India | Live | 18 (bags), not relevant |
| ARCHERFISH SURFCRAFT | USPTO | Live | 28 (bodyboards), not relevant |
| ARCHERFISH (Cernium) | **EU**, 009334855 | **Expired 2020** | 9, 42, 45: video surveillance |
| ARCHERFISH, SOLO, QUATTRO (Cernium) | USPTO, Canada | Dead | 9, 42, 45: video surveillance |
| ARCHER (Archer Technologies) | USPTO | Live, pending | 9: downloadable software. Relevant only if the name gets shortened to "Archer", so don't shorten it. |
| IP Australia | 0 results for `archerfish` | | |

**Namespaces** [verified]
- npm, crates.io, PyPI, Flathub, Snap, AUR, Debian, Homebrew (formula and cask) and `archerfish.dev`: all free.
- GitHub user `archerfish`: taken. `archerfish-app` and `getarcherfish`: free.
- archerfish.com: taken since 1998.
- archerfish.app: registered 2026-04-20; its use is unknown.
- **getarcherfish.com and archerfishapp.com: both free**, with their `.app`, `.io` and `.dev` versions.

**Language** [inferred]: it's an English compound with no known negative meaning, though the fish "spits". At 10 letters and three syllables it's long for a command name.

### 3.2 Menura

**Story.**
- *Menura* is the genus of the two lyrebird species of south-eastern Australia. The name is New Latin from Greek *mēnē*, "moon", plus *-ura*, "tail" [search: Merriam-Webster].
- The lyrebird is known for copying sounds around it, including chainsaws, car alarms and camera shutters [search: Wikipedia, Science News].
- *Caveat:* the famous chainsaw and shutter recordings come from captive birds. There is no confirmed recording of a wild lyrebird copying a man-made mechanical sound [search: The Conversation, SBS].

**Why it is RED in Germany and the EU**

| Finding | Evidence |
|---|---|
| **MENURA**, German national registration **302022227446**, **class 9**, registered 2022-11-14, owner **Menura Audio UG (haftungsbeschränkt)** | [verified] WIPO Global Brand Database |
| **Menura Media** (Berlin) does German dubbing, voice-over, subtitling and audio description for films and series. Probably the same business as Menura Audio UG [inferred]. | [search] Cinando |
| An identical word mark in class 9, held by an audio and subtitling business, against a recorder with a caption editor. The class 9 goods weren't read. | [inferred] Needs a lawyer. If class 9 covers software or recordings, this blocks the name in Germany and probably makes an EU filing contested. |
| MENURA TOURS (Germany, classes 39/41/43) | Expired 2025, not relevant [verified] |

**Other findings**

| Finding | Evidence |
|---|---|
| **menura.app** is live: "Menura: Boost Your Vocabulary", a language-learning app built on audio ("Spotify, but for language learning") | [verified] live fetch |
| **OneLiteFeatherNET/Menura** (created 2026-11-02): a planned "content and stream hub" that turns stream recordings into content, cuts videos, and includes an OBS plugin and a desktop editor. Planning phase, 0 stars. | [verified] GitHub API and README |
| Menura restaurant-menu SaaS: about one follower on Product Hunt | [search] |
| menura-voice-control on SourceForge: Linux voice control, activity unknown | [search] |
| USPTO: no results for `menura` or `menur*`. Near spellings: **MENARA NETWORKS** (live, class 9, optical telecoms hardware, Lumentum), MENSURA RATIO (pending, class 42, mental-health analytics software), MENORA (dead candle marks), MINURA (none). **HI-P MANURA-LIZER** (dead, fertiliser) confirms that the "manure" reading is real. | [verified] |
| IP Australia: 0 results for `menura` (the `lyrebird` control returned 33) | [verified] |
| Namespaces: npm, crates.io, PyPI, Flathub, Snap, AUR, Debian and Homebrew (formula and cask) are free. GitHub `menura` is taken (an empty org from 2014). `getmenura` and `menura-app` are free. | [verified] |
| Domains: menura.com (since 2002, NameBright, probably parked for sale [inferred]), menura.app (the vocabulary app), menura.io (taken, nothing served) and menura.dev (registered 2026-10-08, serves an empty page) are all taken. All four `getmenura.*` domains are free. | [verified] |
| Pronunciation: *meh-NOOR-uh*. Read aloud, it can sound like "manure-a", and the first half reads as "menu". | [inferred] |

### 3.3 Bowerbird

**Story.** Male bowerbirds collect hundreds of objects and arrange them deliberately. Great bowerbirds sort them by size to create a forced-perspective illusion. Many species are skilled mimics of sounds [search: Wikipedia, Scientific American, National Geographic]. "A person who collects miscellaneous objects for display" is also a recognised informal meaning [search: Dictionary.com].

**Why it is AMBER, leaning RED**

| Finding | Evidence |
|---|---|
| **Bowerbird**, a local-first desktop app for Mac, Windows and Linux for browsing, tagging and rating images, launched on Show HN on 2026-11-25. | [search] Foundra listing. Not confirmed on HN itself. |
| **Bowerbird** collection-management and display software at bowerbird.co. | [search] SourceForge listing |
| **BOWERBIRD PHOTOGRAPHY**, LIVE US mark, Serial 98815320, class 41: photo editing and photography services. | [verified] USPTO |
| BOWERBIRD in class 9 (database software, Norseman Systems): dead. Other live US BOWERBIRD marks cover coffee, mats, furniture and bags. | [verified] USPTO |
| The short form "Bower" is a well-known (deprecated) JavaScript package manager. | [inferred] |
| In Australian slang, "bower-bird" can mean a petty thief. | [search: Green's Dictionary of Slang] |
| npm `bowerbird` taken. bowerbird.com / .app (since 2018) / .io / .dev all taken. getbowerbird.io / .dev free. | [verified] |

### 3.4 Muishond, Polecast, Stripecast, Ictonyx, Toxotes

| Name | USPTO [verified] | Namespaces [verified] | Software found [search] | Main weakness |
|---|---|---|---|---|
| Muishond | none | npm, crates, PyPI, distros free; get/app `.com` free; GitHub user taken | none | Smell association; hard to pronounce |
| Polecast | none | all free except `.com`; GitHub free | none | Reads as a podcast or streaming app |
| Stripecast | none | all free except `.com`; GitHub free | none | Same |
| Ictonyx | none | PyPI and `.com` taken | none | Hard to spell and say |
| Toxotes | TOXOTES MAKE EVERY DROP WORK, class 11 | npm, crates, PyPI free; `.com` taken | tiny repos only | Starts with "toxic"; hard to say |

---

## 4. What I could not verify, and how to check

| Item | How to check |
|---|---|
| The goods in the German class 9 MENURA registration | DPMAregister (https://register.dpma.de), number 302022227446. A lawyer should read the specification. |
| The goods in the Shenzhen Zaichi class 9 ARCHERFISH registrations (Malaysia TM2024014884, Philippines PH4202400514267, Singapore 40202411624T) | WIPO Global Brand Database: open each record. |
| EUIPO and TMview for ARCHERFISH and MENURA near spellings | EUIPO eSearch plus and TMview, with "Similar" matching. |
| WIPO for Muishond, Polecast and Stripecast | The WIPO search stopped loading results partway through; rerun them in a browser. |
| South Africa | CIPC (https://iponline.cipc.co.za) for every finalist. |
| Who holds archerfish.app, menura.dev and menura.io | `whois`, then open each in a browser. Do not buy before you decide on the name. |
| Social handles: X, Instagram, YouTube, Reddit | Check while logged in, for the bare name and the `get…` form. |
| Native-speaker checks for the finalist: Afrikaans, isiZulu, isiXhosa, Sesotho, Spanish, Portuguese, Russian, Hindi, Japanese | Ask native speakers. |

## 5. If you pick Archerfish

These are notes for the rename. Nothing here has been done.

- Product name `Archerfish`, binary and package name `archerfish`. Never shorten it to "Archer".
- Identifier: `com.getarcherfish.app` if you register getarcherfish.com, or `io.github.<org>.Archerfish`.
- The interim "ScreenCapture" rename in `.specs/001-windows-support.md` (Phase 1) could go straight to the final name. That is your call.
- Besides the items the spec lists, the merged Print Screen helper, the package scripts and the README still use `linux-capture` and `/usr/bin/linux-capture`.

## 6. If you want another round

This round's lesson: genus names and lesser-known species avoid package collisions, but small audio, photo and recording businesses reach for the same evocative animals. Screen the next pool through WIPO and the live domains **first**, before any registry check.

---

*Method: registry and RDAP APIs were queried with curl. The USPTO, IP Australia and WIPO search forms were used in a browser, with known marks as controls. GitHub's API was used. Web search was used for everything else. Nothing was registered, bought or signed up for.*
