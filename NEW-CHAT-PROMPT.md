# Prompt for a fresh chat — Wattle Physiotherapy home page

Copy everything below the line into a new Claude Code session started in
`c:\Users\asus\Desktop\wattlephysio`.

*(Session-6 version, written 2026-08-25. Supersedes the session-4 file. §1 Hero is finished
and client-approved; §2 is half done. The remaining brief is unchanged: **fix every section
against the Figma, pixel by pixel**.)*

---

Continue the Wattle Physiotherapy home page in Squarespace. Sessions 1–3 built it from the
copy deck alone and the client's verdict was that every section was visibly off the Figma.
Session 4 fixed the site-wide type/colour and the header. Session 5 finished §1 Hero (the
client signed it off) and rebuilt most of §2. Your job is to carry on from §2's header row
and work down the page.

Design source: https://www.figma.com/design/PgBXHIxlRdz2CIb7jX7xzk/Wattle-Physiotherapy?node-id=289-1127
Live site: `marigold-pear-5w77.squarespace.com` (Squarespace 7.1, Alignflow, trial).
Drive it with **Playwright MCP** — `browser_run_code_unsafe` gives `page.mouse`.

## Read these first — not optional

1. **`BUILD-REFERENCE.md` §10** — session-5's findings. This is the most important section
   in the file: it documents the measurement traps that produced three sessions of wrong
   numbers, the button-style architecture, and the exact recipes for chips and colours.
   Read §10.1, §10.3, §10.10 and §10.11 before you touch anything.
2. **`BUILD-REFERENCE.md` §8** — the Figma spec sheet and per-section geometry (§8.3).
   Treat §8.3 as a *starting point only*; see the warning below.
3. **`COPY-DECK.md`** — every string, verbatim, plus the open questions.

### ⚠ §8.3 and the copy deck are both incomplete — always pull the real node

Session 5 pulled `get_design_context` on §1/§2/§3/§7 and found things neither document
records, in every single section it checked:

- **§2's chips are `#F1F4DC` pale sage with black text**, not the gold `#F3CC4F` that three
  sessions built. Corner radius is right-side only (`0/50/50/0`).
- **§2's button is outlined** — 2px `#EEB700` border, `#4D4D4D` text — not filled gold.
- **§3's band is a 25% gold tint** (`rgba(243,205,79,0.25)` ≈ `#FCF3D3`), not solid
  `#F3CC4F`. The live section is dramatically more saturated than the design.
- Body copy across §2/§3 is **28px `#737C5F`**; H2s are **sage `#44502A`**, not charcoal.

**So: `get_design_context` on the section node before touching it, every time.** Assume the
distilled tables are wrong until the node confirms them.

## Preconditions

1. **Kill a stale browser lock** if you see `Browser is already in use for …mcp-chrome-…`:
   list `node.exe`/`chrome.exe` whose command line matches `*playwright*`, `taskkill /PID
   <chrome-root> /T /F`, then kill the older node pair. Cookies survive; login persists.
2. **Resize to 1920×1080 before anything else.** Every coordinate assumes a 1905 frame.
3. **Keep the Chrome window OS-foreground** or hover-revealed chrome never appears. Run
   `scratchpad/foreground.ps1` (it exists) whenever a control "isn't there".
4. **Enter edit mode:** `/config/pages` → click `Home` → the `EDIT` button at ~(378, 44)
   (match `innerText === 'EDIT'`; text locators miss it).

## The four rules that cost session 5 the most time

1. **SAVE after every 2–3 block operations.** The editor dropped out mid-drag and every
   unsaved change since the previous save was lost — six card resizes and six chip
   restyles, ~30 minutes of work. `SAVE` takes ~8s and greying out is proof it landed.
   Do not batch a whole section between saves. (§10.10)
2. **Never measure with a Site Styles or section panel open.** The panel *shrinks the site
   frame* from 1905 to ~1610, and Squarespace type is fluid — the same rem value measures
   differently. This is why §2's "4.38rem = 80px" was wrong. Set the value, close the
   panel, then read `getComputedStyle` from the frame. (§10.1)
3. **To move a block, grab at `y + 14`, not `y + 6`.** On short blocks `y + 6` is inside
   the top-edge *resize* handle and silently resizes instead. Diff the whole `grid-area`
   afterwards: a changed row-start with an unchanged row-end is a resize. (§10.11)
4. **Scroll and read the rect in separate `evaluate` calls**, with a wait between. Reading
   the bounding box in the same call as `scrollBy` returns the pre-scroll position and every
   subsequent mouse coordinate is ~50px out. (§10.4)

## What is DONE — do not redo

| Area | State |
|---|---|
| Site title, body/nav/button font (DM Sans), header band, logo | session 4 |
| **Navigation** | **Team · Services · Common Conditions · About Us · Contact** — exactly Figma. Alignflow's Classes/Teachers/Training/Journal moved to Not Linked (non-destructive) |
| **§1 Hero** | **complete, client-approved.** H1 79.6/85/−3.19 with a forced break after "and", "Moora" in `#F1E7D1`, CTA 442×64 black-on-`#FFE58D`, secondary 307×67 white 3px, both top-aligned, text block at 57.5% down the section. Full table in §10.9 |
| **Button styles** | Primary = 28px filled gold; Secondary = 32px outlined 3px; Tertiary = 32px filled. Themed per section colour theme. See §10.14 |
| **§2 cards** | six **559×417** landscape cards in two rows (`4/…/13`, `14/…/23`) |
| **§2 chips** | all six `#F1F4DC`, right-only 50px radius, 1% padding, hugging their text, flush with each card's left edge |
| **§2 section height** | Row Count 35 → 23, section **1907 → 1336** (Figma 1426) |

The blank placeholder pages (Team, Services, Common Conditions, About Us, Contact) are
deliberate — the brief covers the home page only — but tell the client so empty pages
aren't a surprise.

## Work order

### 1. Finish §2 (`289:1216`) — start here

- **Header row** (`289:1218`), none of it done yet: H2 "How we can help" is charcoal at
  col 3 and should be **`#44502A` sage, 64/63/−1.28, at col 2**; the paragraph should be
  **28px, lh 40, `#737C5F`, ~857 wide at x≈980**; the button should become **Secondary**
  (outlined) and sit under the paragraph.
- **Chip text is 20px; Figma is 24px** (lh 30, tracking 0.24, black). This needs the
  Paragraph Medium size re-derived — and note that raising it will push the chips back to
  two rows unless the padding drops further. See the height trade-off in §10.12.
- The **"Strength & Conditioning" chip is still 2 rows / 84px** because its text uses a
  larger paragraph style than the other five.
- Row-2 chips sit flush with their card's top edge where row-1 chips are inset one row.
  Figma insets all six by 23px. Pick one and make all six consistent.

### 2. Then the rest, top to bottom

Pull the node, measure the live section, fix, verify, **save**.

| § | Node | What's known to be wrong |
|---|---|---|
| §3 Gold band | `289:1940` | **background is a 25% tint, not solid gold**; H2 sage; para 28px `#737C5F`; button 28px filled `#EEB700` black text + arrow; padding 72/60, text column 678, image 823×548 |
| §4 Team | `292:2047` | H2 should be **centred**; **Read Bio pill 179×55 overlapping each photo** at (272,534) — Fluid Engine allows overlap, so this is buildable natively |
| §6 Clinic | `289:1337` | map is beside the text; Figma puts it **full-width 1781×389 below**. Buttons are 32px (h65) → Tertiary + Secondary |
| §7 Strip | `350:12` | renders 455px, Figma is **153px** (padding 200/48). Line is DM Sans Medium **40px** white with "physiotherapy" SemiBold *italic*; bg `rgba(68,80,42,0.75)`; button outlined 2px white 28px |
| §9 Final CTA | `289:1376` | heading centred, should be **left**; image should be **883×511** |
| §10 Footer | `289:1386` | still Alignflow's newsletter. Logo, contact, 4 link columns, Facebook + Instagram only, legal line. ~12 blocks — each link column is **one** text block, not one per link |
| §5 Reviews | `289:1284` | not built. Insert between idx 3 and 4. **Real text, not the screenshots** — see the open question below |
| §8 Carousel | `289:1363` | not built. Insert between idx 5 and 6. `assets-web/clinic-*.jpg` |

### 3. Final verification pass

Walk the whole page against the Figma and report, per section, what matches and what does
not. The client asked for this explicitly.

## One decision the client needs to make

**The Figma uses four button styles; Squarespace 7.1 has three.** 32px filled, 32px
outlined-3px, 28px filled, 28px outlined-2px. Session 5 assigned the first three to
Tertiary / Secondary / Primary, which leaves **§2 and §7's outlined buttons borrowing
Secondary at 32px/3px instead of 28px/2px**. That choice protects the hero, which the
client has already approved. The alternative is to make §2/§7 exact and let the hero's
"Meet The Team" drop to 28px — which would break the approved pair. Confirm before
changing it. (§10.14)

## Where you will need Custom CSS (plan-gated — trial has none)

- **The ↗ arrow on the CTAs.** DM Sans contains no arrow glyph — verified by canvas
  advance-width comparison across `↗ ➚ ⬈ ⇗ → ➔ ➤`; all fall back to a system font and
  render smaller, lower and OS-dependent. Figma's is a 17×17 vector with a thin stroke at
  cap height. `↗` is in place as the closest native stand-in. **The client has agreed to
  fix this properly once the plan is bought** — one `::after` rule with the SVG.
- **Nav left-alignment.** Template-locked to `navRight` (§8.9): `.header-nav-list {
  justify-content: flex-start; }`
- §2's hover-reveal description panels (copy is in `COPY-DECK.md`).
- §5's Google-review card styling.
- Abhaya Libre via `@font-face` (Frank Ruhl Libre is the agreed substitute).

Do **not** work around these with Code Blocks — the client edits this site himself, so
embedded code defeats the point.

## Still open with the client

- **Testimonials are screenshots.** `testimonials/review-card-*.png` are pictures of Google
  reviews — invisible to search, unreadable to screen readers, won't reflow. Default to
  real text. Worse: **the third review names a different business** ("Nic from Niche
  Physio…"). It should not be published as-is.
- **Phone number conflict.** Figma says `(08) 6606 6000`; the original brief said
  `(08) 9654 0000`. Figma is currently treated as the source of truth.
- **Header BOOK NOW pill still renders charcoal.** In Solid/Color mode the header takes no
  section theme, so its fill has to be found separately.
- Three more minor discrepancies are at the top of `COPY-DECK.md`.

## Ground rules

- **Verify every change by reading the live DOM.** In all five prior sessions actions
  silently no-opped and reported success.
- **Two different colour popovers exist.** Theme rows (Site Styles → Colors) have **RGB/HSL
  only, no hex**, and typing a channel's existing value is a no-op — write a decoy first,
  then the target. Block backgrounds and rich-text selections **do** have a hex field.
  Close a popover with `Escape` inside Site Styles; clicking the panel title bar navigates
  back a level and loses the editor. (§10.3)
- Range inputs honour `step`; the paired text inputs mostly work — verify either way.
- Copy/paste blocks across sections with `Ctrl+C`/`Ctrl+V`. The `ADD BLOCK` picker opens
  once per session then refuses.
- **Duplicate Section and edit** beats building from blank.
- `Control+z` undoes cleanly.
- **Keep `BUILD-REFERENCE.md` updated.** It is the reason this session starts here instead
  of rediscovering the editor.
