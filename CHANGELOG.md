# Changelog

## 1.0.2 — 2026-12-12
**New**
- New court laptop look: image frame "Judicial Laptop" (gold edge, keyboard, trackpad). The screen sits exactly inside the frame at any resolution (720p to 4K)
- The **Size** slider now goes further: the laptop can fill the screen from top to bottom (before it stopped at about 127 %)
- Maximized view keeps a thin gold edge around the screen
- **Update notifications:** at server start the console checks `version.json` on GitHub once and prints "Update available" with a link to the changelog. Nothing about your server is sent. Turn it off with `set nevera_court_versioncheck 0` in `server.cfg`
- `fxmanifest.lua` now has `version_url` and a full description

**Docs**
- NEVERA Documents requirements corrected: works with `ox_inventory` or `qb-inventory` and `ox_target` or `qb-target` (ESX needs `ox_inventory`)

**How to update from 1.0.1:** replace the resource files (keep your `config.lua`, `config_fines.lua` and `locales`). No SQL changes. Restart the resource, then close and reopen F5. If you still see the old frame, reconnect once (the game keeps NUI files cached).

## 1.0.1 — 2026-12-02
- Printer companion renamed: nevera_printeri → NEVERA Documents (nevera_documents)
- Config.DocumentsResource (default 'nevera_documents')
- Docs and install texts updated

## 1.0.0 — Initial release

**Core court**
- Full DOJ panel: cases, 37 A4 forms × 5 languages, warrants, bail, hearings, jury, fines, penal code, archive
- Hard-RP verdict flow: guilty verdict → commitment order → custody / DOC executes at prison intake
- Official court seal, Discord logs + court transcripts (optional, `Config.Forms.requireTranscript`)
- Framework bridges: ESX / QBCore / Qbox / standalone + multi inventory / phone / MDT / prison
- `ox_target` or `qb-target`; courtroom wall screen (no TV prop; YouTube, images and links); gavel with real sound heard by everyone near the judge (`/gavel`)
- One money symbol everywhere (`Config.Currency`) and your own server name (`Config.Branding`) in UI, seal, logs and all A4 forms
- **In-game penal code editor** (prices, prison, texts in 5 languages, new articles) + fine calculator table in `config_fines.lua`

**Judicial Police**
- Request types: **court protection**, **transport to court**, **transport to jail** ("right after the verdict"), **arrest** and **house-arrest violation**
- **Your own police units** (`Config.JudicialPolice.units`): job name, label, command grade, *high risk only* (e.g. SWAT) — the judge ticks which units get the call
- **Routing per request type**: `first` units are alarmed at once, `fallback` units after `fallbackAfterSec` if nobody claims (or at once if nobody from `first` is on duty)
- **Scheduling rules**: court protection / transport to court at least **2 h ahead** (configurable); arrest, house-arrest violation and transport to jail are immediate
- Repeating alarm (sound + banner + SMS + dispatch) only for **on-duty** command grades until someone **claims** it; going on duty later still delivers pending alarms
- **GPS route** on the minimap for the officer who claims / is assigned (court ↔ prison for transports, live position for arrests); removed on complete / cancel
- Location from config (`locations`) or **"My current location"** of the judge; requests not claimed in `expireAfterHours` expire
- **Taskbar badge** 🚨 *Judicial Police N* on the laptop desktop — blinks while something is pending, one click opens the right request
- **Walk-through metal detectors** at the courthouse (`gate`) — beep for anyone carrying a weapon, on-duty officers pass and get notified
- `/jpduty` (or the courthouse-entrance target) toggles duty — the same framework duty as the job

**Court services** (ox_lib menus: `/court`, DOJ menu → *Court services*, case menu → *Case tools*, courthouse eye)
- **Bar exam & licences** — multiple-choice exam, fee, cooldown, judge approval, automatic DOJ role + bar number, revoke
- **Attorney appointments** — citizens request a time with a licensed attorney; accept / decline / reschedule / done
- **DOJ treasury** — fines, court / exam / expungement fees and forfeited bail are logged; optional society push (qb-banking, qb-management, Renewed-Banking, okokBanking, esx_addonaccount)
- **Appeals** to the Supreme Court — granting reopens the case, clears the verdict and cancels pending commitment orders / unpaid fines
- **Expungement** — clear an old conviction; `exports['Nevera_Court']:GetCriminalRecord(citizenid)` ignores expunged cases
- **Plea deals** — prosecutor offers → defense accepts → judge approves = guilty verdict through the normal pipeline
- **Evidence per case** — images / video / links / notes, one click onto the courtroom wall screen (no TV in the room)
- **Courtroom session** — "All rise", "Be seated", "Order in the court", recess; minutes (manual + automatic + optional chat capture) sent to Discord
- **Public court board** — upcoming hearings + recent public verdicts. An eye point on a notice board + `/courtboard`. It does not spawn a TV.

**Court procedure** (each module has its own `Config.Modules` toggle)
- **Arraignment / plea** — guilty · not guilty · no contest; case moves to pre-trial or awaiting verdict
- **Right to counsel (public defender)** — if the defendant has no attorney, the state assigns a public defender to the case with one click (judge, clerk or the defendant can request it; online public defenders first); both are notified
- **Bench warrant on failure to appear** — one click: active arrest warrant (`BW-YYYY-####`), bail forfeited to treasury, police notified + MDT sync
- **Probation & community service** — suspended prison minutes, conditions, work points with scenario + progress (`/court` → *My sentences*); new guilty verdict auto-revokes probation
- **Restraining orders** — distance check every 5 s with grace time; warns the restrained person, alerts the protected one and police (blip), optional auto-warrant
- **Pre-trial detention limits** — HUT starts a detention clock; judge extends / releases, warnings before expiry, verdict closes it
- **Contempt of court** — judge picks a nearby player: on-the-spot fine and/or prison minutes, written to the minutes
- **House arrest + ankle monitor** — judge sets the home address + radius; visible bracelet on the leg, optional live police tracking, alert when the person leaves the zone, auto-revoke after X violations, bolt cutter to cut it (police alerted + warrant)

**Court laptop (new UI)**
- F5 opens a **court laptop**: a desktop with folders for every module (Cases, Forms, Requests, Judicial Police, Warrants, Bail / Bond, Hearings, Jury, Fines, Law Code) and tools (House arrest, Database, Admin — roles + audit log)
- Own dark dropdowns, date fields in `dd.mm.yyyy HH:mm` (per language), no game keys while typing (chat `T` etc. stay closed)
- Every module opens in its own **window** — back button + **ESC** (closes a dialog → goes back → closes the laptop), minimize to the taskbar, size slider + **Letters** slider (80–125 % text size, remembered per player; frame and keyboard stay the same)
- **Taskbar:** open windows, **Help**, **Gavel** (judges), your court role and the clock · **Today in court** card on the desktop
- **Help** window: one card per command — click it to open the right window; you only see what your role allows
- Commands still work and open the laptop straight on their window (`/courtlaws`, `/bracelets`, `/courtboard`, …)
- **Admin → Role Management:** add players (online search or CitizenID), remove roles, ACE admins shown with an **ACE** tag — ESX / QB / Qbox / standalone
- **Audit log with Rockstar license** of whoever did the action; Judicial Police requests store the license of the officer who claims them
- **Penal code editor inside the laptop** (Law Code → Edit) — prices, prison time, texts in 5 languages, **activate / deactivate** articles (inactive ones stay in old cases but can't be charged)
- **House arrest window:** list + **live map** with the home zone, the person's position and status colour (in zone / grace / breach / offline); built-in radar when no map tiles are set
- **Database editor** (Tools → Database) — whitelisted court tables only, locked key columns, history + Restore; **nobody has it until you grant the ACE `nevera.court.db`**

**Editions & customization**
- `Config.Edition = 'full' | 'lite'` — Lite keeps only the core court; every module can be switched on/off in `Config.Modules`
- Escrow-open: `config.lua`, `config_fines.lua`, `locales/`, `bridge/`, `web/`, `Install/` and **`editable/`** hooks to plug in your own scripts
- Performance: server role cache and batched cron queries; client idle ≈ 0.00 ms

Docs: [Nevera Docs — Court](https://nevera-hard-rp.com/Nevera-Docs/#/docs/sudstvo/overview) · Support: [discord.gg/MUw2uR5MZ6](https://discord.gg/MUw2uR5MZ6)

---
