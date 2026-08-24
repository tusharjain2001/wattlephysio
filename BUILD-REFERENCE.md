# Wattle Physiotherapy — Squarespace Build Reference

Source design: [Figma — 01 Homepage](https://www.figma.com/design/PgBXHIxlRdz2CIb7jX7xzk/Wattle-Physiotherapy?node-id=289-1127)
Canvas: 1920 × 8909px, 11 sections.

Target: Squarespace 7.1 / Fluid Engine. Built by hand in the editor, driven by Site
Styles. Custom CSS only where Fluid Engine has no equivalent.

**Live site:** `marigold-pear-5w77.squarespace.com` — template *Alignflow*, trial
started 2026-08-24 (14 days).

---

## 1. Colour palette

**STATUS: DONE — entered and saved 2026-08-24.**

Squarespace's five palette slots are *semantic*, not numbered. Mapping applied:

| Slot | Entered | Stored as | Used for |
|------|---------|-----------|----------|
| Light | `#FFFFFF` | exact | white sections |
| Light accent | `#F1E7D1` | `#F1E6D0` | soft beige — services, testimonials |
| Accent | `#F3CD4F` | `#F3CC4F` | wattle gold — the yellow band |
| Dark accent | `#44502A` | exact | sage — footer, green strip |
| Dark | `#333833` | exact | charcoal — body text |

Two values drift by one bit per channel because Squarespace stores colour as HSL and
the round-trip back to hex loses a step. Visually identical; do not chase it.

`#EEB700` (the "Book an Appointment" button fill) is **not** a palette slot — the Accent
slot holds only one yellow and the band is the larger surface.

**RESOLVED 2026-08-24 (session 2): `#EEB700` is not achievable natively. Stop trying.**

Traced to the end. There are exactly two places a button colour can come from, and
neither accepts a hex value:

1. **Site Styles → Buttons → Primary** offers only Font, Shape, Outline and padding.
   There is no fill control at all.
2. **Site Styles → Colors → <theme> → `Primary Button Background`** does control the
   fill, but expanding it renders **five checkbox swatches — the five palette slots** —
   with no hex field. Button fill is therefore constrained to the palette.

So the button renders in the **Accent** slot, `#F3CC4F`. Against the Figma's `#EEB700`
that is a difference of about 3 steps per channel and is not visible side by side.

Do not "fix" this by putting `#EEB700` in the Accent slot: Accent is also the wattle gold
band in §3, which is the far larger surface and is specified as `#F3CD4F`. The band wins.
Getting the exact button colour needs Custom CSS, i.e. a paid plan — same gate as the
other two deferred items.

Secondary values, applied per-block rather than as palette slots:

| Hex | Figma token | Used for |
|-----|-------------|----------|
| `#FFE58D` | Dark CTA | Button fill on dark backgrounds |
| `#F1F4DC` | Light Label | Label text on sage |
| `#C6CD9E` | Dark Label | Muted footer link text |
| `#FFFFFF` | white | Hero heading, footer headings |

## 2. Typography

Headings are **Abhaya Libre SemiBold** (weight 600).

**CONFIRMED 2026-08-24: Abhaya Libre is NOT in Squarespace's font library.** Verified
in the live heading-font picker — searching "Abhaya" returns an empty Additional Fonts
list, while a control search for "Libre" returns ~12 results (Averia Libre, David Libre,
Frank Ruhl Libre, Libre Baskerville, Libre Bodoni, Libre Caslon…) with no Abhaya Libre
among them, despite where it would sort alphabetically.

**DECIDED: substituting Frank Ruhl Libre** (applied + saved 2026-08-24). Same Libre
superfamily lineage — designed for a non-Latin script alongside Latin, as Abhaya Libre
was — with comparable moderate stroke contrast and slightly condensed proportions.
Abhaya reads a touch more calligraphic, Frank Ruhl slightly more upright.

Applied heading settings, matched to the Figma:

| Setting | Value | Derivation |
|---------|-------|-----------|
| Font | Frank Ruhl Libre | substitute |
| Weight | 600 | Figma SemiBold |
| Line height | 1.1em | Figma 85 / 80 |
| Letter spacing | −0.04em | Figma −3 / 80 |
| Heading 1 | ~~5rem~~ → **4.38rem** | see correction below |
| Heading 2 | ~~4rem~~ → **3.5rem** | see correction below |

### ⚠ Correction 2026-08-24 (session 2): the rem→px derivation was wrong

`5rem` did **not** produce 80px. Squarespace's heading scale is **fluid** — it grows with
viewport width — so "80px ÷ 16px base = 5rem" does not hold. Measured at a 1905px-wide
edit frame (i.e. the Figma canvas width):

| Set | Rendered |
|-----|----------|
| 5rem | **97.6px** — 22% oversized |
| 4.1rem | 74.9px |
| **4.38rem** | **80.2px** ✓ |

At 1905px the scale is **≈18.3 px/rem**. Both headings were re-derived from that:

| Style | Value | Renders | Figma |
|-------|-------|---------|-------|
| Heading 1 | **4.38rem** | 80.2px | 80px |
| Heading 2 | **3.5rem** | 64px | 64px |

Two things follow, and both matter:

1. **Build at a 1920-wide viewport.** `browser_resize` to 1920×1080 first. The Figma
   canvas is 1920; at the default ~1278 window every proportion is wrong and the hero
   heading wraps to 4 lines instead of 2. All block coordinates in this file assume 1905.
2. **Do not trust any rem value without measuring it.** Set the field, then read
   `getComputedStyle(h1).fontSize` from the edit frame and iterate. Scaling is not
   linear across the range — 4.1rem gave 74.9px where linear extrapolation predicted 80.

Frank Ruhl Libre is also **wider** than Abhaya Libre, so even at a matched 80px the same
copy wraps sooner than in the Figma. That is an unavoidable consequence of the font
substitution, not a sizing bug — do not shrink the type to compensate.

Verified in the live DOM: `font-family: "Frank Ruhl Libre"`, `font-weight: 600`,
`letter-spacing: -2.449px` on `61.216px` = −0.04em.

If the client later wants exact fidelity, swap in Abhaya Libre via `.ttf` upload in the
Custom CSS panel with `@font-face` — needs the paid plan. Squarespace's own defaults
before the change were 1.3em / 0.01em / 3 / 2.2 / 1.7 / 1.1rem.

| Style | Size | Line height | Letter spacing |
|-------|------|-------------|----------------|
| Heading 1 | 80px | 85px | −3 |
| Heading 2 | 64px | 70px | −2 |

Figma sizes are at 1920px width. Squarespace's heading scale is relative — set these
at the desktop breakpoint and let its responsive scaling handle the rest rather than
hard-coding px.

## 3. Section inventory

| # | Section | Native? | Notes |
|---|---------|---------|-------|
| 1 | Header + nav | Yes | Native header. Pill "Book Now" button. |
| 2 | Hero | Yes | Full-bleed bg image, heading bottom-left, 2 pill buttons. |
| 3 | How we can help | **CSS** | 6 image cards, description slides up on hover. |
| 4 | Yellow CTA band | Yes | 3 arch-masked images — bake the mask into the PNG. |
| 5 | Meet the Team | Yes | Fluid Engine allows the overlapping "Read Bio" pill. |
| 6 | Testimonials | Partial | Native List Section (carousel) + CSS for card styling. |
| 7 | Our Moora Clinic | Yes | Native Map Block. |
| 8 | Green CTA strip | Yes | Single row, sage background. |
| 9 | Clinic carousel | Native | Figma wants centre-small/sides-large; native is uniform. |
| 10 | Final CTA | Yes | Text left, image right. |
| 11 | Footer | Yes | 4 link columns, logo, contact, socials. |

**Sections 3 and 6 are CSS-backed.** Text and images inside them stay editable. Do not
delete and rebuild those sections — the styling is bound to their structure.

## 4. Asset manifest

All full-resolution. Figma served each image as a full-res/thumbnail pair; thumbnails
have been discarded. 52 files, ~80MB.

```
assets/
├── hero/          hero-main.png (1672×941) + 8 decorative wattle SVGs
├── services/      physio-treatment, sports-physio, physio-classes,
│                  workers-compensation, strength-performance-testing,
│                  strength-conditioning  (~1448×1086 each)
├── arch-band/     arch-field.png (1622×969) + 2 SVGs
├── team/          mark-rennick.jpg, nick-nyman.jpg, natalee-patterson.jpg
├── testimonials/  rating-bar.png, review-card-1..4.png, stars.svg, chevron.svg
├── clinic/        moora-map.png (1942×809), arrow.svg
├── carousel/      clinic-3, clinic-5, clinic-6 .jpg (~4096px)
├── cta/           final-cta.png (2926×4096), arrow.svg
└── brand/         logo-mark-dark.svg, logo-word-dark.svg, footer-1..14.svg
```

Squarespace re-encodes on upload, but images over ~2500px wide are worth downsizing
first — the team and carousel photos are 4096px and will upload slowly at full size.

## 5. What can be automated

### ⚠ Correction 2026-08-24 (session 2): almost everything is reachable

The table below was written against **Browser MCP** and is **wrong for Playwright MCP**.
Do not plan around it. The real rule:

> **Playwright's locator engine pierces open Shadow DOM. `document.querySelectorAll`
> does not.** Everything previously filed as "visual picker, unreachable" is in fact
> fully addressable — with accessible names and real bounding boxes.

Proof, run in the live editor:

```js
await page.evaluate(() => document.querySelectorAll('button[aria-label="Remove Section"]').length)
//  -> 0     (this is what led to the "not reachable" conclusion)
await page.locator('button[aria-label="Remove Section"]').count()
//  -> 2, each with a real boundingBox()
```

**Consequence: stop screenshotting to find coordinates.** Enumerate
`page.locator('button, [role="button"], [role="radio"], div, span')`, read
`boundingBox()` + `aria-label`, and click the centre with `page.mouse.click()`. This is
deterministic, needs no vision, and does not care about viewport size or scroll position.

#### ⚠ The silent no-op: `boundingBox()` inside a scrollable panel

**This is the single biggest time-waster in this codebase and it explains every
"the click reported success but nothing happened" from session 1. Read it before
clicking anything in a side panel.**

`boundingBox()` returns an element's **layout** position. Squarespace's side panels are
short scroll containers, so a row further down the list has a perfectly valid
`boundingBox()` that is **outside the panel's visible clip region**. `page.mouse.click()`
at that point does not hit the row — it hits whatever is painted there instead, usually
the page behind the panel. Nothing throws. Every step reports success. Nothing changes.

Measured case — the section Colors tab, picking `DARKEST 1`:

| | y |
|---|---|
| `boundingBox().y` before scrolling | **729** (panel is only ~620 tall — this is off-panel) |
| `boundingBox().y` after `scrollIntoViewIfNeeded()` | **458** |

The 271px gap is the bug. Clicking 729 silently selected nothing and closed the panel.

**Rule: always `await el.scrollIntoViewIfNeeded()` and then RE-READ `boundingBox()`
immediately before clicking. Never reuse a box read before a scroll.**

```js
const t = page.locator(sel).nth(i);
await t.scrollIntoViewIfNeeded();
await page.waitForTimeout(1000);
const b = await t.boundingBox();          // re-read AFTER the scroll — this is the point
await page.mouse.click(b.x + b.width/2, b.y + b.height/2);
```

And always confirm against the site frame afterwards, e.g. section theme:

```js
await f.evaluate(() => document.querySelectorAll('section.page-section')[0]
  .getAttribute('data-section-theme'));   // '' before, 'black' after
```

#### Numeric style fields: use the slider, not the text box

Style panels show a number as both a text input and an `input[type=range]`. **Filling the
text input silently reverts** — `fill('2px')` on the secondary button Outline read back
`0px` and the live border stayed 0. Driving the range input works:

```js
const el = /* input[type=range] with the matching aria-label */;
const b = await el.boundingBox();
await page.mouse.click(b.x + 4, b.y + b.height/2);   // seat the thumb on the track
for (let k = 0; k < 2; k++) await el.press('ArrowRight');   // then nudge to the exact value
```

`Row Count` on the section Design tab is the exception — its text input accepts `fill`
followed by `Enter`. Verify whichever you use.

Other gotchas:

1. **Style-picker swatches are not `<button>` and carry their name in `aria-label`, not
   text.** So `button:has-text("Pill")` and `getByText('Pill')` both time out, while the
   element is plainly there. Match on `aria-label` during enumeration.
2. **Filter by geometry when labels repeat.** "Fill" also substring-matches "No fill".
   Constrain by expected x/y/width before matching text.

Reusable helper — this is the workhorse for the whole build:

```js
async function clickByLabel(page, label, bounds = {}) {
  const els = page.locator('button, [role="button"], [role="radio"], div, span');
  for (let i = 0, n = await els.count(); i < n; i++) {
    const b = els.nth(i);
    const box = await b.boundingBox().catch(() => null);
    if (!box || box.width === 0) continue;
    if (bounds.minX && box.x < bounds.minX) continue;
    if (bounds.maxX && box.x > bounds.maxX) continue;
    if (bounds.minY && box.y < bounds.minY) continue;
    if (bounds.maxY && box.y > bounds.maxY) continue;
    if (bounds.maxW && box.width > bounds.maxW) continue;
    const txt = ((await b.innerText().catch(() => '')) || '').replace(/\s+/g, ' ').trim();
    const al  = await b.getAttribute('aria-label').catch(() => null);
    if (txt === label || al === label) {
      await page.mouse.click(box.x + box.width / 2, box.y + box.height / 2);
      return box;
    }
  }
  return null;
}
```

**Always verify against the site frame, never the panel label.** The panel can say
"Pill" while nothing changed. Read the computed style out of the edit frame instead:

```js
const f = page.frames().find(fr => fr.url().endsWith('/#'));
await f.evaluate(() => getComputedStyle(
  document.querySelector('.sqs-button-element--primary')).borderRadius);
```

### Site Styles panel map (verified session 2)

Reached via `button[aria-label="Toggle Site Styles editing"]` at ~(1173, 10); the URL
then tracks the panel, which makes state checkable without a screenshot:

| Panel | URL |
|-------|-----|
| root | `/config/site-styles` |
| Buttons | `/config/site-styles/buttons` |
| Primary button | `/config/site-styles/buttons/primary` |

Top-level rows: Themes · Fonts · Colors · Buttons · Forms · Miscellaneous, each with an
`Open <name> style disclosure` control on the right (~x = 1212).

**There is no global button fill in 7.1.** The Primary panel offers only Font, Shape,
Outline, and padding. Button colour is inherited from the *section colour theme*, which
confirms §1's note that `#EEB700` cannot be a palette slot — it has to be set per colour
theme under Colors, or accepted as the Accent gold.

### Original Browser MCP table (kept for context — superseded above)

| Reachable | Not reachable |
|-----------|---------------|
| Colors panel + palette editor (done) | Fonts panel — renders on screen, `dialog` has zero a11y children |
| Pages list, add/rename/delete/reorder | Add-a-Page layout thumbnails — categories exposed, thumbnails absent |
| Section delete / move up / move down | Add Section catalog (same visual-picker problem) |
| Save, navigation, settings forms | Block positioning — no drag tool exists in Browser MCP |
|  | Image upload — no file-chooser tool exists |

### Playwright MCP (added 2026-08-24)

Far more capable than Browser MCP here. It pierces Shadow DOM and iframes, and exposes
`browser_evaluate` (JS in page) plus `browser_run_code_unsafe` (raw Playwright, incl.
`page.mouse` coordinate control) and `browser_file_upload`.

This cracked the Fonts panel: it is **Shadow DOM**, which is why it was invisible to
both the a11y tree and `querySelectorAll`. Playwright's selector engine reaches it.

**Fluid Engine internals** — the editing surface is a separate frame (URL ends `#`).
Alignflow's Home page has 11 fluid-engine sections / 39 `.fe-block` elements. Each
`.fluid-engine` is a plain CSS Grid:

```
display: grid · 26 columns · 9 rows · gap 11px
block position = grid-area: <row-start> / <col-start> / <row-end> / <col-end>
```

So block placement is a computable geometry problem, not an opaque canvas — every cell
has a derivable pixel coordinate.

**DRAG WORKS — proven 2026-08-24.** With the page in edit mode, `page.mouse` moved a
block from `grid-area: 2 / 8 / 9 / 20` to `4 / 5 / 11 / 17`; Fluid Engine snapped it to
the grid exactly as for a human. `Control+z` cleanly reverted it.

Three things had to be right, and each one broke it when wrong:

1. **The Chrome window must be OS-foreground.** Editor chrome is hover-revealed and
   does not respond to synthetic hover in a background window. Same root cause as the
   Browser MCP timeouts.
2. **Scroll the block into view first** (`scrollIntoViewIfNeeded`). The iframe is
   ~10,000px tall and the *outer* page scrolls, so stale coordinates land off-screen —
   one attempt fired at y = −165.
3. **Use Playwright's `boundingBox()`, not manual iframe-offset arithmetic.** It is
   already frame-aware and viewport-relative. Hand-rolled offsets were the bug twice.

Grab sequence that works: `move → down → wait 600ms → several stepped moves with pauses
→ up`. The initial pause after `down` matters; Fluid Engine needs to register the grab.

### ⚠ WHERE you grab decides what happens (session 2 — solved by trial)

The sequence above is necessary but not sufficient. The grab **point** selects the
operation, and two of the three failure modes are silent:

| Grab point | Result |
|---|---|
| Block **centre** | ❌ Silent no-op — starts a *text selection* inside the block |
| Just inside the **left edge** (`x + 12`) | ⚠ Left-edge **resize** — moves `col-start`, leaves `col-end`. Looks like a move that "half worked" |
| Just inside the **top edge**, horizontal centre (`x + w/2, y + 6`) | ✅ **MOVE** — this is the one you want |
| Edge / corner **handles** (on the bounding box) | ✅ **RESIZE** in that direction |

Recipe that reliably moves a block:

```js
await page.keyboard.press('Escape');        // must NOT be selected — selected = text edit
await blk.scrollIntoViewIfNeeded();
const bb = await blk.boundingBox();
await page.mouse.move(bb.x + bb.width/2, bb.y + bb.height/2);  // hover to raise chrome
await page.waitForTimeout(1500);
await drag({ x: bb.x + bb.width/2, y: bb.y + 6 },              // grab the TOP padding
           { x: bb.x + bb.width/2, y: bb.y + 6 + rows*ROW });
```

**Resize before you move**, and re-read `boundingBox()` between every operation — each
drag changes the box and a stale box sends the next drag to the wrong place.

### ⚠⚠ Read the block position with `getComputedStyle`, NEVER by regexing the `<style>` tag

**This one cost the most time in session 2 and produced completely false conclusions.**

Each `.fe-block` carries an inline `<style>` holding **both** breakpoints — the **mobile**
rule first, the **desktop** rule second (each emitted twice):

```
grid-area: 8/2/10/10;    <-- MOBILE   (matches first)
grid-area: 8/2/10/10;
grid-area: 13/2/15/8;    <-- DESKTOP  (what you actually want)
grid-area: 13/2/15/8;
```

A naive `textContent.match(/grid-area:\s*([^;]+);/)` returns the **mobile** value. I used
that to verify drags, saw the number never change, and concluded that three separate
drags had silently failed — **they had all succeeded on desktop.** I then "re-fixed"
things that were never broken and scrambled a section's layout doing it.

```js
// WRONG — returns the mobile rule
const m = blk.querySelector('style').textContent.match(/grid-area:\s*([^;]+);/)[1];

// RIGHT — returns the live desktop value
const area = await blk.evaluate(e => getComputedStyle(e).gridArea);
```

Squarespace keeps **independent desktop and mobile layouts**. Dragging in Desktop View
changes only the desktop rule; the mobile rule keeps its own stacked arrangement (which
is usually fine, and is why the mobile numbers look "wrong"). Check the Desktop/Mobile
toggle state before interpreting anything — `button[aria-label="Desktop View"]` has
`aria-checked`.

### Dragging: keep the drop target on-screen

`page.mouse.move()` to a negative or off-viewport y does nothing and throws nothing. A
section taller than the viewport will silently eat any drag that aims outside it.

1. Scroll the section to a known position first:
   `await page.mouse.wheel(0, (await sec.boundingBox()).y - 70)`
2. Guard before dragging, and skip rather than fire blind:
   ```js
   const toY = fromY + dRow*ROW;
   if (toY < 60 || toY > viewport.height - 40) return 'offscreen — scroll first';
   ```
3. Break long moves into two hops rather than one big one.

**Image blocks resist the top-edge grab** — grabbing inside an image starts an
image-crop/reposition drag instead of a block move. Move image blocks with short hops and
verify with `getComputedStyle` after each.

### Grid arithmetic at a 1920 viewport (in-frame width 1905)

| Quantity | Value |
|---|---|
| Columns | 26 — first & last 91.6px, middle 24 × 60.3px |
| Gap | 11px |
| Row height | 36.5px (varies with Row Count) |
| **1 column step** | **71.3px** |
| **1 row step** | **47.5px** |
| Edit-frame offset in parent | x +0, y +55 |

`grid-area` reads `row-start / col-start / row-end / col-end`, ends **exclusive** — so
`7 / 2 / 13 / 15` spans rows 7–12 and columns 2–14.

**Section height is `Row Count`**, an input on the section's **Design** tab — not a
preset. 14 rows ≈ 827px at 1905 wide, which matches the Figma hero's 938/1920 ratio.

**Entering edit mode — use `/config/pages` → the plain `Edit` toolbar button.** The
"Edit Page" overlay on `/config/website` is hover-revealed and responds to neither
synthetic mouse events nor JS `.click()`; it cost several attempts and never worked.
The `/config/pages` Edit button is a normal button and works first time. Note that any
`page.goto()` drops you out of edit mode — re-enter after navigating.

**Image upload works** via `setInputFiles` on the Asset Library's `input[type=file]`
(`/config/asset-library`), which bypasses the OS file chooser entirely. All 21 raster
assets uploaded this way in two batches.

**Section chrome lives in the parent document, not the site frame**, as real buttons
with aria-labels: Add Section, Add Block, Remove Section, Duplicate Section, Move
Section Up/Down, Save Section, Open Section Settings, View Layouts, Open Layers Panel.

### Working recipes

**Remove a section** (verified, 8 sections removed this way):
1. `section.scrollIntoViewIfNeeded()`, wait ~1.2s
2. `page.mouse.move()` to the section centre, wait ~1.8s — this reveals its toolbar
3. Find the single `button[aria-label="Remove Section"]` whose computed
   `visibility === 'visible'` (all ten exist in the DOM; only the hovered one is visible)
4. Click it, wait, then click the confirm dialog's **Remove** — found by walking for a
   leaf element with exact text `Remove`. Playwright's text locators miss this dialog.

**Edit block text**: double-click the block, `Control+a`, type, then click elsewhere to
commit. Verified on the hero heading.

### Blocks: add, duplicate, edit (session 2 — all verified)

**The block toolbar is fully labelled.** Select a block and these appear as real buttons
with aria-labels, so no screenshotting is needed:

`Edit` · `Open link editor popover` · `Pin` · `Duplicate` · `Remove`

**Prefer `Duplicate` over the Add-Block picker.** The picker (`ADD BLOCK` → *Essentials*:
Text, Image, Button, Video, Form, Accordion, Shape, Scrolling, Line) works, but it is
flaky to reopen — a second `ADD BLOCK` click often does nothing, and the picker's own
Search input stays in the DOM while hidden, so waiting on it hangs for the full timeout.
Duplicating an existing block and editing it is faster and far more reliable.

A duplicate lands offset by **+1 row, +1 column** from its source, and can push the
section's row count up; move it before judging the layout.

**`ADD BLOCK` and `ADD SECTION` are reachable by label** — contrary to §5's original
claim. Hover the section first, then match `innerText`/`aria-label` and check
`isVisible()`; several copies exist and only the hovered one is visible.

**Button block** — double-click opens a panel with Content / Design / Animation tabs:

| Tab | Controls |
|-----|----------|
| Content | `Text` (`input[aria-label="Text"]`, use `fill`), `ATTACH LINK` |
| Design | **Button style** dropdown → Primary / Secondary / Tertiary Button; **Layout** → Fit / Fill |

**Set Layout to `Fit`.** The default `Fill` stretches the button across its whole grid
block, which never matches the Figma. `Fit` sizes it to its text.

The Button-style dropdown options are not `<button>`s — click the closed dropdown, then
match option text `/^(Primary|Secondary|Tertiary) Button$/` and click the centre.

### Global button styles as built (Site Styles → Buttons)

| | Shape | Fill | Outline |
|---|---|---|---|
| Primary | Pill | Fill (Accent gold `#F3CC4F`) | 0 |
| Secondary | Pill | **No fill** | **2px** — the Figma's outlined "Meet The Team" |
| Tertiary | Pill | Fill | 0 |

All three use **Inter**; the site's paragraph font is Inter too.

**Add Section WORKS — verified end to end 2026-08-24.**

The trap: `document.querySelectorAll('button[aria-label="Add Section"]')` returns **[]**
even while the buttons are plainly visible on screen. They live in **Shadow DOM**, so
main-document queries cannot see them, and any "is it visible yet?" polling loop based
on that query will always fail. I wasted several attempts on exactly this.

**Do not detect them — screenshot, read the coordinates, and click.**

1. Hover the section body to bring up its chrome
2. Screenshot; the blue `ADD SECTION` pills sit at the section's top and bottom edges
   (on a 1278px-wide viewport they were centred at x≈631, y≈164 and y≈577)
3. `page.mouse.move()` to the pill in 2–3 stepped moves, then click
4. The **Add a Section** catalog opens

Catalog structure — left nav filters the thumbnail grid, and clicking a nav item works:

- **Add Blank**, **Saved**
- *Introduce*: Intro, About, Contact, **Team**, FAQs
- *Sell*: Products, **Services**, Group Events, Content & Memberships, Scheduling, Donations
- *Showcase*: **Images**, Portfolio, **Testimonials**, Videos, Calendar, Menus, Audio, Charts

Useful matches for this build: **Team** → Figma §5; **Testimonials** has both a carousel
layout with arrows and a 3-card layout → Figma §6; **Images** → §9 carousel;
**Services** → §3. `CLOSE` is at roughly (121, 104).

The thumbnails themselves are also Shadow DOM — click them by coordinate off a
screenshot, same as the pills.

Two operational rules learned the hard way:

- **Keep the Squarespace tab focused.** An unfocused tab is throttled by Chrome; every
  early timeout and every `image readback failed` screenshot error traced to this.
- **`browser_type` appends, it does not replace.** It turned a hue value of `60` into
  `281`. The hex field replaces correctly; never use the numeric spinbuttons.

## 6. Current state of the build (end of session 2, 2026-08-24)

### Copy

**All body copy is extracted — see `COPY-DECK.md`.** Every text layer in the Figma is
*named after its own content*, so a single `get_metadata` call on node `289:1127` returns
the entire copy deck. Do not retype from screenshots.

`COPY-DECK.md` also lists **5 discrepancies needing the client**, including a phone-number
conflict and a testimonial that names a different business (see §7).

### Done and saved

| Area | State |
|---|---|
| Colour palette | all five slots (session 1) |
| Heading font | Frank Ruhl Libre 600, LH 1.1em, LS −0.04em |
| **Heading sizes** | **H1 4.38rem = 80px, H2 3.5rem = 64px** — re-derived, see §2 correction |
| **Paragraph font** | **Inter** (replaced Adobe Garamond Pro) |
| **Button font** | **Inter** on all three button styles |
| **Button shapes** | **Pill** on all three; Secondary = no-fill + 2px outline |
| Assets | 21 uploaded session 1; oversized ones re-exported to `assets-web/` (≤0.4MB) |
| **§1 Hero** | **complete** — bg image, `black` theme, heading bottom-left, 2 pill buttons |
| **§9 Final CTA** | **structurally complete** — copy, `white` theme, image right, button |

**§1 Hero desktop layout** (verified via `getComputedStyle`):

| Block | grid-area |
|---|---|
| H1 "Physiotherapy and exercise rehabilitation in Moora" | `7 / 2 / 13 / 15` |
| Button "Book An Appointment" (primary, Fit) | `13 / 2 / 15 / 8` |
| Button "Meet The Team" (secondary, Fit) | `13 / 9 / 15 / 15` |

Section: `black` theme, Row Count 15, `hero/hero-main.png` full-bleed background.

**§9 Final CTA desktop layout** — section index 1, `white` theme, Row Count 13:

| Block | grid-area |
|---|---|
| Heading "Move better. Feel stronger. Do more." | `3 / 2 / 9 / 12` |
| Paragraph "Take the first step…" | `9 / 2 / 11 / 10` |
| Button "Book An Appointment" | `14 / 2 / 16 / 8` |
| Image `assets-web/final-cta.jpg` | `2 / 15 / 10 / 21` |

Still to polish on §9: heading is centre-aligned (Figma is left), the button sits about
two rows lower than ideal, and the image is smaller than the Figma's 883×511 proportion.

### Home page order — END OF SESSION 3 (all saved)

| idx | Section | Theme | Status |
|-----|---------|-------|--------|
| 0 | §1 Hero | `black` | ✅ done (session 2) |
| 1 | §2 How we can help | `white` | ✅ built — see notes below |
| 2 | §3 Gold band | `bright` | ✅ built |
| 3 | §4 Meet the Team | `white` | ✅ built |
| 4 | §6 Our Moora Clinic | `white` | ✅ built |
| 5 | §7 Green CTA strip | `dark` | ✅ built |
| 6 | §9 Final CTA | `white` | ✅ structure (session 2), unpolished |
| 7 | Alignflow footer | `light` | ❌ still the template's newsletter |

**Still missing: §5 Testimonials, §8 Clinic carousel, §10 Footer, §11 Header.**
§5 belongs between idx 3 and 4; §8 between idx 5 and 6. Use the *top* `ADD SECTION`
pill of the section that should follow it.

#### §2 How we can help — as built

Grid: heading `1/3/3/17` (H2, left), paragraph `1/15/3/23`, button `2/21/4/27`, then six
image cards at `4/2/19/10`, `4/10/19/18`, `4/18/19/26`, `20/2/35/10`, `20/10/35/18`,
`20/18/35/26` with gold `#F3CC4F` title chips at the top-left of each.

Deviations from the Figma, deliberate:

- The chips span 6 grid columns (the preset's width) where the Figma hugs the text —
  they read as banners rather than pills. Fix by dragging each chip's **right-middle
  handle** left by 2–3 columns.
- Card images are ~1.17:1 (portrait); the Figma is 0.73:1 (landscape), so the section is
  about 40% taller than designed. Fix by shortening each image block ~5 rows and pulling
  the second row of cards up to match.
- The button is charcoal, not gold — see the note below.
- The Figma's hover-reveal description panel is not built (needs Custom CSS).

#### §4 Meet the Team — as built

Heading `1/2/7/9` (left; the Figma centres it and it wraps to two lines here). Three
cards at columns 2–9 / 10–17 / 18–25: photo rows 7–22, name row 23, role row 24,
description rows 26+. Photos are the `assets-web/` re-exports.

Card 3 carries its name and role in **one** text block (two lines) because a drag lost
the separate role block; cards 1 and 2 use separate blocks. Harmless, but not symmetric
if someone later restyles the role line.

The Figma's "Read Bio" pill overlapping each photo is **not** built.

#### §6 / §7 — as built

§6: heading + paragraph + `Get Directions` (primary) + `Contact Us` (secondary) on the
left, `clinic/moora-map.png` on the right. The Figma puts the map full-width *below* the
text; the native version keeps it beside, which Fluid Engine handles more gracefully.

§7: Row Count 6, `dark` theme, H3 line left at `3/2/4/12`, button right at `3/20/5/26`.
Renders 455px tall against the Figma's 153px — Squarespace's section padding sets a
floor. Reduce Gap/padding in Section Settings → Design if the client wants it thinner.

### ⚠ Primary buttons on white sections render charcoal, not gold

Button fill comes from the **section colour theme**, so the gold in the hero (a `black`
section) does not carry to §2, §6 or §9 (`white` sections), which render the Dark slot.

The control exists and is reachable — **Site Styles → Colors → `Open Colors style
disclosure` (aria-label, at the right end of the Colors row) → pick a theme row →
`Primary Button Background`** — but that row sits ~1250px down a scroll container and
session 3 ran out of time before landing the swatch click. `scrollIntoViewIfNeeded()`
brings it to y ≈ 534; its swatch is at x ≈ 1872. Next session: click that swatch, then
choose the Accent circle (`rgb(243, 204, 79)`) in the popover.

This is *not* the `#EEB700` rabbit hole from §1 — that one is genuinely unreachable. This
is just picking the Accent slot instead of the Dark slot for one theme, and it fixes
every white section at once.

### Still needs the human

- **Buy the plan** — gates Custom CSS (Figma §2 hover cards, §5 testimonial styling) and
  the Abhaya Libre `.ttf` upload. Also the only route to the exact `#EEB700` button fill.
- **Keep the Playwright Chrome window OS-foreground.** Can be forced from PowerShell:
  `Add-Type` the `SetForegroundWindow`/`ShowWindow` P/Invokes and call them on the chrome
  process whose `MainWindowTitle` is non-empty.
- **Site title** is still "Your Site Title" — it is *not* under Settings → Business
  Information (that URL redirects to the commerce panel) and not in Settings → Website.
  In 7.1 it lives in the **header editor**; do it with §11.
- Decide the 5 open copy questions in `COPY-DECK.md`.

### Session-2 workflow notes

- **Build at a 1920×1080 viewport** (`browser_resize`) so proportions match the Figma
  canvas. Everything in this file assumes it.
- If the Playwright profile is locked by a previous session
  (`Browser is already in use for …mcp-chrome-…`), kill the stale
  `@playwright/mcp` node process; cookies persist in the profile so the Squarespace login
  survives and no re-auth is needed.
- The block picker's tiles are the **one** widget genuinely unreachable by text locators —
  click them by coordinate. Relative to the visible `ADD BLOCK` button's top-left:
  **Text `+24, +127`** · **Image `+168, +127`** · **Button `+24, +177`**.
- Save often; `SAVE` becomes `disabled` when there is nothing pending — that is the
  cheapest reliable confirmation a save landed.

## 6b. Session 3 findings (2026-08-24) — read these before touching the editor

### ⚠⚠ The site frame scrolls INTERNALLY. `page.mouse.wheel` is the wrong tool.

The editing surface is an iframe with its own scroller (`window.scrollY` inside the
frame; the outer page stays at 0 with a 1080-tall document). `page.mouse.wheel()` only
works when the cursor happens to be over the frame, and it silently clamps otherwise —
in session 3 this made three block drags report "offscreen" forever.

**Scroll the frame directly, and position the block where you want it:**

```js
const f = () => page.frames().find(fr =>
  /squarespace\.com\/(home|#)/.test(fr.url()) && !fr.url().includes('/config'));

// put block i's top edge at parent-viewport y = 400  (frame offset is y +55)
await f().evaluate((i) => {
  const b = document.querySelectorAll('section.page-section')[1].querySelectorAll('.fe-block')[i];
  window.scrollBy(0, b.getBoundingClientRect().top - 345);
}, i);
```

This makes every drag deterministic: choose the parking position from the drag distance
(park low for an upward drag, high for a downward one).

### ⚠ Look blocks up by TEXT, never by `grid-area`

`grid-area` values shift whenever the section reflows — replacing an image, adding a
block, or even another drag can renumber every row. In session 3 a lookup by
`'2 / 13 / 4 / 27'` matched the *paragraph* one step after it had matched the *heading*,
and the drag moved the wrong block into the wrong column.

Look the block up by its text, then read its `grid-area` **in the same call**, immediately
before the drag, and compute the delta from that.

### ⚠ A drag grabs whatever is on TOP at the grab point

Overlapping blocks are legal in Fluid Engine. If two blocks share the grab point
(`x + w/2, y + 6`), the drag takes the upper one — silently, and it looks like your
target simply refused to move. Move the obstructing block out of the way first, or grab
at a row the other block does not span.

### Block copy/paste works ACROSS sections — prefer it to the Add-Block picker

`Ctrl+C` on a selected block, then click an empty spot in another section and `Ctrl+V`.
The pasted block keeps its type and style (a copied Primary/Fit button stays Primary/Fit)
and lands near the top-left of the target section.

**This is the reliable way to get a Button block.** The `ADD BLOCK` picker opens *once*
per editor session and then refuses to reopen — session 3 hit that after a single use,
exactly as session 2 warned. Copy/paste has no such limit.

### Image replace: the file chooser, not `setInputFiles`

`setInputFiles` on the panel's `input[type=file]` works maybe half the time and fails
silently the rest. The reliable sequence:

1. Open the block: `dblclick` it, wait for `button[data-test="replace-button"]`.
2. Click Replace, wait ~2.5s for the menu.
3. Click the `<span>` whose text is exactly `Upload file` — **do not await the click**;
   it opens a native file chooser which the MCP server intercepts.
4. The tool call returns with `Modal state: [File chooser]`. Call **`browser_file_upload`**
   with the path. That is a second tool call — budget two calls per image.

**Guard against the stale panel.** The panel is a single reused container; opening a
different block updates it asynchronously, so a Replace click 1.5s after `dblclick` can
still act on the *previous* block. Two images were overwritten this way. Poll until the
panel's preview matches the target block, and retry the `dblclick` if it never does:

```js
const want = await srcOf(idx);                       // block's img src, query stripped
let opened = false;
for (let a = 0; a < 3 && !opened; a++) {
  /* Escape until button[data-test="replace-button"] count is 0, then dblclick block */
  for (let k = 0; k < 12; k++) {
    await page.waitForTimeout(1200);
    const pv = (await page.locator('[data-test="asset-preview-container-image"] img')
                  .first().getAttribute('src').catch(() => null) || '').split('?')[0];
    if (pv === want) { opened = true; break; }
  }
}
```

Compare **full URLs**, not filenames — two blocks can hold the same filename as separate
assets with different GUIDs.

### Section colour themes — the full map

`Open Section Settings` → **Colors** tab lists ten themes. Verified against
`data-section-theme` and the computed background:

| Panel row | `data-section-theme` | Background | Use for |
|---|---|---|---|
| LIGHTEST 1 | `white` | `#FFFFFF` | §2 How we can help |
| LIGHT 1 | `light` | `#F1E6D0` beige | §5 testimonials, §9 final CTA |
| LIGHT 2 | `light-bold` | `#F1E6D0` | — |
| BRIGHT 1 | `bright-inverse` | `#333833` charcoal | — (**not** gold) |
| **BRIGHT 2** | `bright` | **`#F3CC4F` gold** | **§3 gold band** |
| DARK 1 | `dark` | `#44502A` sage | §7 green strip, §10 footer |
| DARKEST 1 | `black` | `#333833` | §1 hero |

The theme rows are ~261px wide × 44px tall at x ≈ 1550–1810 and match
`innerText === 'Aa <NAME>'`. `scrollIntoViewIfNeeded()` then re-read the box — the panel
is a short scroll container (see §5).

Other Section Settings controls: **Design** tab has `Row Count`, `Gap`, `Fill Screen`,
`Height S/M/L`, `Alignment`; **Background** tab holds the section image.

### Block background colour (this is how the gold chips were made)

Select the block → block toolbar **`Edit`** (`aria-label="Edit"`) → a Design panel with
`Background` (toggle), `Background Color` (swatch), `Stroke`, `Corner`, `Padding`,
`Blend Mode`, `Blur`, `Transforms`.

Click the **swatch** at the right of the Background Color row (a ~20px box carrying the
current colour as its computed `background-color`) — not the row label. A popover opens
with **Palette** and **Custom** tabs; Palette shows the five slots as ~28px circles.
Match them by computed colour: gold is `rgb(243, 204, 79)`.

**There is a `Custom` tab with a hex field.** Arbitrary hex *is* reachable for block
backgrounds — the palette-only constraint in §1 applies to *button fills*, not to this.

If the block has no background yet, the swatch row is absent: toggle `Background` on
first (click the right end of the 44px-tall row whose text is exactly `Background`).

### Text blocks

- **Format and alignment**: `dblclick` the block → `Control+a` → the floating text toolbar
  appears. `Heading 1` (a dropdown, ~106px wide) → pick `Heading 2`. `Text Alignment`
  (`aria-label`) → the flyout exposes `aria-label="Text align: left|center|right|justify"`.
- **A newly added, empty text block cannot be typed into with `insertText`** — it has no
  focus and the call no-ops silently. `dblclick` directly on the *"Write here…"*
  placeholder glyphs (top-left of the block), then `page.keyboard.type()`.
- Existing text: `dblclick` centre → `Control+a` → `insertText` → `Escape`. Reliable.

### Everything in the section chrome is locator-reachable

Hover the section body and match `aria-label`: `Open Section Settings` (labelled
EDIT SECTION), `Duplicate Section`, `Save Section`, `Move Section Up`, `Move Section
Down`, `Remove Section`. The `ADD SECTION` pills match `innerText === 'ADD SECTION'`
(top pill inserts before, bottom pill inserts after). `ADD BLOCK` likewise.

Block toolbar `aria-label`s: `Write` (text only), `Edit`, `Align Vertically`, `Pin`,
`Move Forward`, `Move Backward`, `Duplicate`, `Remove`.

**A block editor form left open blocks the section chrome.** If `Open Section Settings`
cannot be found, check for `[aria-label="Click and drag to reposition block editor form"]`
— press `Escape` several times and click an empty area below the fold to clear it.

### ⚠ Editing text: `dblclick` is unreliable. Use the `Write` toolbar button.

`dblclick` → `Control+a` → `insertText` works on *some* blocks and silently no-ops on
others — in session 3 it edited the tall description blocks but refused the short
name/role blocks, six times in a row, reporting success each time. The reliable path:

```js
// 1. single-click the block to SELECT it (hover first so the toolbar renders)
// 2. click the toolbar button with aria-label="Write"
// 3. Control+a, then type
await page.keyboard.press('Control+a');
await page.keyboard.type(txt, { delay: 5 });   // NOT insertText
await page.keyboard.press('Escape');
```

Two further rules:

- **`insertText` fails on an empty block; `keyboard.type` works.** After `Control+a` on a
  block whose content you are wiping, `insertText` sometimes leaves the block blank.
  `keyboard.type` always lands. Use `type` unless the string is very long.
- **Verify by re-reading the block, and re-find it by text, not index** — a text edit can
  change the section's row count and reorder `.fe-block` children.

Multi-line inside one text block: `Shift+Enter` between the two `type` calls.

### Button blocks: text comes from an input, not the canvas

`dblclick` a Button block → the Content tab exposes `input[aria-label="Text"]`; `fill()`
it. The Design tab holds the **Button style** dropdown — click the closed dropdown (its
text matches `/^(Primary|Secondary|Tertiary) Button$/`) then click the option.

### Build a section by duplicating one that already has the right shape

`Duplicate Section` on the §9 Final CTA gave §3 (heading + paragraph + button left, image
right) with three text edits, one image swap and one theme change. Much faster than a
blank section plus five block insertions.

## 7. Open issues

**Testimonial "cards" are screenshots.** `review-card-1..4.png` and `rating-bar.png`
are flat images of Google review cards, not text. As designed, that section ships as
pictures of reviews — bad for SEO, unreadable to screen readers, and it won't reflow on
mobile. Two ways out: retype the reviews as real text in a List Section, or wire up a
genuine Google Reviews integration. Worth raising with the client before the build.

**Nick Nyman's portrait is landscape** (4096×2926) while Mark's and Natalee's are
portrait. The team cards are portrait (480×617), so his will crop noticeably tighter.
Either re-crop it or accept the difference.

**Custom CSS is written after the build, not before.** It has to target Squarespace's
generated section and block classes, which don't exist until the sections do. Writing it
now would be guesswork against class names nobody has seen.

**Plan requirement.** Trials don't include Custom CSS, so sections 3 and 6 are blocked
until the client buys a plan. Buy mid-tier (Business/Core) or above — that covers the
CSS Editor, Code Injection, and Code Blocks regardless of which gating Squarespace
currently applies.

---

## 8. Session 4 (2026-08-24) — the Figma spec sheet

**Sessions 1–3 built from `COPY-DECK.md` alone, which carries no geometry.** That is why
every section came out "close but wrong". Everything below came from `get_metadata` +
`get_design_context` + `get_variable_defs` on the Figma and is the missing half of the
brief. Pull the real spec for a section *before* touching it.

Figma canvas is **1920** wide; the edit frame is **1905**. Scale factor **0.9922** — apply
it to every x/width below.

### 8.1 Design tokens (`get_variable_defs` on `289:1128`)

| Token | Hex | Used for |
|---|---|---|
| **Light CTA** | `#EEB700` | header Book Now, primary buttons on light sections |
| **Dark CTA** | `#FFE58D` | primary buttons on dark sections (hero) |
| Soft Beige/1 | `#F1E7D1` | §5 testimonials bg, "Moora" in the H1 |
| **Soft Beige/0.5** | `#F8F3E8` | **the header band** (50% `#F1E7D1` over white) |
| wattle gold | `#F3CD4F` | §3 gold band |
| Sage/1 | `#44502A` | §7 strip, §10 footer |
| Light Label | `#F1F4DC` | label text on sage |
| Dark Label | `#C6CD9E` | muted footer links |
| Charcoal | `#333833` | body text |
| black | `#000000` | **nav + all button label text** |

### 8.2 Type — the body font was wrong site-wide

| Role | Figma | Was live | Now |
|---|---|---|---|
| Headings | Abhaya Libre SemiBold | Frank Ruhl Libre | unchanged (Abhaya unavailable — §2) |
| **Body / nav / buttons** | **DM Sans** | ~~Inter~~ / ~~Orpheus Pro~~ | **DM Sans** ✅ |
| H1 | 80 / 85 / −3 | | |
| H2 | 64 / 70 / −2 | | |
| Nav | DM Sans Regular 24px, `#000`, tracking 0.24, gap 66 | | 23.6px ✅ |
| Header button | DM Sans Medium 24px, `#000`, **uppercase**, radius 58, pad 40/16 | | 23.6px uppercase ✅ |
| Hero buttons | DM Sans Medium **32px**, `#000`, radius 100, pad 33/10 | | |
| §2/§3/§9 buttons | DM Sans Medium 24px | | |

`Inter` was on Paragraphs and `Orpheus Pro` on Secondary/Tertiary buttons — wrong on every
section. Fixed via Site Styles → Fonts (Paragraphs + Buttons ×3) and Fonts → **Assign
Styles** (Site Navigation, Header Button).

### 8.3 Per-section geometry (Figma px @1920)

| # | Node | y-range | H | Key numbers |
|---|---|---|---|---|
| Header | `289:1858` | 0–115 | **115** | pad 72/24; logo 124×96.6 @x72; nav x260→1112; button 213×57 @x1638 |
| §1 Hero | `289:1880` | 115–1053 | 938 | text frame 880×291 @(76,539); H1 880×170; buttons y226 h65 — 437w + 306w, gap 35 |
| §2 Help | `289:1216` | 1053–2490 | 1437 | content @x72 w1781; header row h229 (H2 863.5w left, para 863.5w @x915.5, button 366×57 @y172); **cards 564.33×414** at x 0/608.33/1216.67, rows y0 & y458; chips h50 @y23, width hugs text (227–346) |
| §3 Gold band | `289:1940` | 2490–3139 | 649 | text 678×333 @(160,158); H2 697×140; para 519×62 @y166; button 395×53 @y280; arches 809×529 @(954,60) |
| §4 Team | `292:2047` | 3139–4411 | 1272 | **H2 centred**, 1489w @(218,120); cards 480w @x 0/504/1008; photo 480×617.14; name/role @y650 h91; bio @y774 h155; **Read Bio pill 179×55 @(272,534) overlapping the photo** |
| §5 Reviews | `289:1284` | 4411–5255 | 844 | H2 @(72,120); rating bar 1781×67; 3 cards @x 0/576/974 (w 536/358/805); chevrons 50×50 @x43 & x1872 |
| §6 Clinic | `289:1337` | 5255–6233 | 978 | H2 697w left; para 1036w @x745; buttons y183 (321w + 244w @x356) h65; **map 1781×389 FULL WIDTH at y349 — below the text, not beside it** |
| §7 Strip | `350:12` | 6233–6386 | **153** | line @(200,54) 673×45; button 399×57 @x1324 |
| §8 Carousel | `289:1363` | 6386–7422 | 1036 | frame overflows to x−269.5, w2464; side images 790×735; centre col 736w with H2 697×140 + image 736×537 @y198; 4 dots 13px @y783 |
| §9 Final CTA | `289:1376` | 7422–8053 | 631 | text 678×333 @(124,149); H2 697×140 **left**; para 519×62; button 395×53 @y280; image **883×511 @(918,60)** |
| §10 Footer | `289:1386` | 8053–8909 | 856 | content @(72,120) w1781; logo 150×117 @x103.5; email/phone rows @y141; 4 cols @x 624.5/923.5/1224.5/1579.5 (w 226/228/282/242), heading h36, items 31px on a 39px pitch; bottom bar @y657: socials 44×44 @x72 & x128, legal row @x100 |

### 8.4 ⚠⚠ `#EEB700` IS reachable — §1's conclusion was wrong

**Site Styles → Colors → `<theme>` → `Primary Button Background` has a `Custom` tab with a
Hex field.** Session 2 concluded button fill was palette-only; that is false. Verified:
`LIGHTEST 1` primary buttons now render exactly `rgb(238, 183, 0)`.

Every colour row in the theme editor (Primary/Secondary/Tertiary Button Background *and*
Text, headings, links…) takes an arbitrary hex the same way. **Do not settle for the Accent
gold anywhere.**

### 8.5 ⚠ Two new silent failures — both cost real time

1. **The Hex field ignores input without a leading `#`.** Typing `F8F3E8` leaves the field
   reading `F8F3E8` and changes nothing. `#F8F3E8` applies instantly. No error either way.
2. **A colour popover left open swallows the next row's click.** Clicking
   `Primary Button Text` while the `Primary Button Background` popover is still open sends
   your hex to the *background* — it silently painted a button black. **Close the popover
   between rows** by clicking the panel title bar — *not* `Escape`, which exits the whole
   header/footer editor.

### 8.6 The site header + footer are edited from INSIDE the frame

`EDIT SITE HEADER` / `EDIT SITE FOOTER` are **not** in the parent document, which is why
enumerating parent buttons never finds them:

```js
const f = page.frames().find(fr => /squarespace\.com\/(home|#)/.test(fr.url()) && !fr.url().includes('/config'));
const b = await f.evaluate(() => {
  const e=[...document.querySelectorAll('button')].find(x=>/^EDIT SITE HEADER$/.test((x.innerText||'').trim()));
  const r=e.getBoundingClientRect(); return {x:r.x+r.width/2, y:r.y+r.height/2};
});
await page.mouse.click(b.x, b.y + 55);      // frame offset is y +55
```

Hover the band first. To leave, click the dimmed page's `EDIT PAGE` pill.

### 8.7 Header editor map (Alignflow, 7.1)

Zones: `SITE TITLE & LOGO` · `NAVIGATION` · `ACCOUNT` · `BUTTON`, plus `ADD ELEMENTS`
(Button / Social Links / Cart / Account / Language) and `EDIT DESIGN`.

| Control | Where | Value |
|---|---|---|
| Background | EDIT DESIGN → **Color** → `Solid` → Background color → Custom → Hex | `#F8F3E8` |
| Header height | EDIT DESIGN → Design → `Height` (range, **vw**, step 0.1) | `0.5` → **115px** ✅ |
| Overlay | Design → `Fixed position` | unchecked |
| Logo | SITE TITLE & LOGO → pencil `Edit Site Title & Logo` → Add logo | `assets-web/logo-lockup.png` |
| Logo height | same panel, `Logo Height` range (step 1) | `96` → 123×96 ✅ |
| Button text | BUTTON zone → `Edit Button` → `input[aria-label="Button Text"]` | `Book Now` |

**The logo slot rejects SVG** — `accept="image/jpeg, image/png, image/gif, image/webp"`.
`setInputFiles` on that input works fine (no file-chooser dance needed).

**Selecting a zone needs click-then-hover:** click the zone button, and only then does its
pencil (`aria-label="Edit Site Title & Logo"`) appear beside it.

### 8.8 Building the logo lockup

Figma has no single logo asset — the header lockup (`292:1994`, 124×96.616) is the mark +
wordmark + a Satoshi "PHYSIO" caption, and `get_screenshot` will not upscale past 124×97.
So it was composed and rasterised locally:

- `scratchpad/build-logo.js` nests `assets/brand/logo-mark-dark.svg` (53.05×96.62 @0,0) and
  `logo-word-dark.svg` (82.03×22.85 @38.745,25.386) plus SVG `<text>` for PHYSIO →
  `assets-web/logo-lockup.svg`
- a 10× copy is opened in a second Playwright page and screenshotted with
  `omitBackground:true` → **`assets-web/logo-lockup.png` (1240×967, transparent)**

`footer-1.svg` (64×117) and `footer-3.svg` (99×27.7) are the same two pieces at footer
scale; `footer-7` = email icon, `footer-11` = phone, `footer-2/4/5/9/12/13` = 44px socials,
`footer-14` = the 4px separator dot.

### 8.9 ⚠ The nav's right alignment is template-locked

`.header-inner` carries `header-layout-nav-right` (`data-current-styles.layout: "navRight"`)
and **Alignflow exposes no layout picker** — not in EDIT DESIGN, not in ADD ELEMENTS, and
dragging the NAVIGATION zone does nothing. `.header-nav-wrapper` starts at x=283 (Figma
wants 260) but `.header-nav-list` inside it is `justify-content: flex-end`.

The Figma's left-aligned nav therefore needs one line of Custom CSS:

```css
.header-nav-list { justify-content: flex-start; }
```

which is plan-gated. Everything else about the header matched without CSS.

### 8.10 Pages / navigation

Nav items are pages. The **Add a Page** dialog is as flaky as the block picker — it opens a
few times per session then silently refuses, and a reload does not reliably clear it.

- The `+` beside **Main Navigation** is **hover-revealed**, and the section **collapses on
  its own** after adding pages — expand it by clicking the words "Main Navigation" first.
- Flow: `+` → `Add Blank` → `Page` → an inline `input[placeholder="New Page"]` appears in
  the sidebar → type → Enter.
- **New pages are inserted at the TOP** of Main Navigation, so create them in reverse order.

### 8.11 Grid arithmetic, re-measured

26 columns: col 1 and col 26 are 91.625px, cols 2–25 are 60.281px, gap 11px.
Column step **71.28**; row 36.55 + 11 gap = **47.55**. Figma's 72px content margin falls
between col 1 (x=0) and col 2 (x=102.6) — **col 2 is the closest usable start, ~31px right
of the design.** That offset is inherent to Fluid Engine; don't chase it.

---

## 9. State at end of session 4

### Done and saved

| Area | State |
|---|---|
| Site title | **Wattle Physiotherapy** (was "Your Site Title") |
| **Body/nav/button font** | **DM Sans everywhere** (was Inter + Orpheus Pro) |
| Nav type | DM Sans 23.6px |
| Header button | DM Sans 23.6px **uppercase**, text "Book Now", stale `/joinnow` link removed |
| **Header band** | **Solid `#F8F3E8`**, height **115px**, no longer fixed/overlaying the hero |
| **Header logo** | real wattle lockup, 123×96 |
| Account/Login | removed from the header |
| **Primary Button Background** | **`#EEB700`** on `LIGHTEST 1` — fixes §2, §6, §9 at once |
| Footer section | theme `dark` (sage `#44502A`), Row Count 16 |
| Nav pages created | **Team, Services, Common Conditions, Contact** |

### Not done

- **`About Us` page** — the Add-a-Page dialog went stale; 4 of the 5 nav items exist.
- **Alignflow's Classes / Teachers / Training / Journal are still in the nav** (8 items
  showing instead of 5) and the order is not Figma's.
- `Primary Button Text` on `LIGHTEST 1` is still white; Figma wants `#000000`.
- Header button still renders charcoal — in Solid/Color mode the header takes no section
  theme, so its fill has to be found separately.
- **Every content section §1–§10 is still unfixed against §8.3.** Only site-wide type,
  colour and the header changed this session.

---

## 10. Session 5 (2026-08-25) — measurement traps, button architecture, §1 done

### 10.1 ⚠⚠ The Site Styles panel NARROWS the site frame. Never measure with it open.

**This invalidates §2's "4.38rem = 80.2px" and cost the first hour of this session.**

The Site Styles / section-settings panel is not an overlay — it shrinks the iframe from
1905 to ~1610. Squarespace headings are *fluid* (sized off frame width), so the same rem
value measures differently depending on whether a panel is open:

| H1 setting | frame 1610 (panel open) | frame 1905 (panel closed) |
|---|---|---|
| 4.38rem | 80.2px | **84.95px** |
| 4.12rem | — | **79.65px** ✓ |

Session 2 measured with the panel open and recorded 4.38rem as "80px". It is not.

**Rule: set the value, close the panel, THEN read `getComputedStyle` from the frame.**
Roughly 19.4 px/rem for headings at a 1905 frame.

### 10.2 Corrected heading settings (verified at a closed 1905 frame)

| Setting | Value | Renders | Figma |
|---|---|---|---|
| Heading 1 | **4.12rem** | 79.65px | 80 |
| Line Height (headings) | **1.22em** | 85.04px on H1 | 85 |
| Letter Spacing | −0.04em | −3.19px | −3 |

`line-height` does **not** resolve 1:1 — `1.22em` renders as 0.875 × that (≈1.067). Set it
by measuring, not by arithmetic. H2 still needs re-deriving (renders 67px, Figma wants 64
→ try **3.34rem**).

### 10.3 ⚠ Theme colour rows have NO hex field — and setting a channel to its shown value is a silent no-op

Two different colour popovers exist and they are **not** the same widget:

| Where | Tabs | Fields |
|---|---|---|
| Site Styles → Colors → theme row swatch | Palette / Custom | **RGB / HSL only — no hex** |
| Rich-text toolbar colour dot (per selection) | Palette / Custom | gradient + **hex field** ✓ |

So §8.5's "the Hex field ignores input without a leading `#`" applies to the *text* picker.
For theme rows you must drive R/G/B.

**And the popover opens showing `0,0,0` regardless of the stored colour.** Typing `0` into
a field already reading `0` fires no change event and does nothing — every step reports
success. Write a decoy value first, then the target:

```js
for (const pass of [0,1])
  for (const [al, v] of [['Red',r],['Green',g],['Blue',b]]) {
    const val = pass === 0 ? (v === 128 ? 129 : 128) : v;   // decoy, then real
    const i = page.locator(`input[aria-label="${al}"]`).first();
    await i.click({clickCount:3}); await page.keyboard.press('Control+a');
    await page.keyboard.type(String(val)); await page.keyboard.press('Enter');
  }
```

**Close that popover with `Escape`.** Inside Site Styles, Escape is safe and closes only
the popover. Clicking the panel title bar — §8.5's advice — navigates *back* a level and
loses the theme editor. (§8.5's Escape warning applies to the header/footer editor only.)

### 10.4 ⚠ `window.scrollBy` inside the frame has not settled when you read the rect

Scrolling and reading the bounding box **in the same `evaluate`** returns the pre-scroll
rect. Two block resizes silently no-opped because every mouse coordinate was ~50px high.

```js
await f().evaluate(...)   // scrollBy only
await page.waitForTimeout(1500);
const box = await f().evaluate(...)   // re-read in a SEPARATE call
```

### 10.5 Button architecture — three independent styles, use them as three sizes

Site Styles → Buttons → Primary / Secondary / Tertiary each own **Font (family, size,
letter spacing, text transform), Shape, Outline, Padding**. Button *blocks* have no size
control — only `Button style`, `Layout Fit/Fill`, `Alignment` and Transforms.

Figma needs 32px buttons in §1/§6 and 24px in §2/§3/§7/§9, so the styles were assigned:

| Style | Font | Padding V/H | Fill | Used by |
|---|---|---|---|---|
| **Primary** | 1.37rem → 23.5px | 0.8 / 2.06rem | `#EEB700` gold, black text | §2 §3 §7 §9 |
| **Secondary** | 1.83rem → 32.9px | 0.573 / 1.89rem | no fill, **3px** outline | §1 §6 outlined CTAs |
| **Tertiary** | 1.83rem → 32.9px | 0.573 / 1.89rem | `#FFE58D`/black on `DARKEST 1`, `#EEB700`/black on `LIGHTEST 1` | §1 §6 filled CTAs |

Field selectors that work: `input[data-test="button-font-size-input"]`,
`button-padding-vertical-input`, `button-padding-horizontal-input`,
`input[aria-label="Letter spacing"]`. The Font row is a **chevron dropdown at x≈1886** on
the row — clicking the row label does nothing.

### 10.6 Aligning two buttons on one line

Blocks centre their content vertically, so two button blocks spanning different row counts
sit at different heights even when both start on the same row. Fix with the block toolbar:
**`Align Vertically` → `Align Top` on both**. `Align Horizontally` sets left/centre/right
inside the block, which is also how you fine-tune a gap that the 71.28px column grid
cannot hit exactly (Figma's 35px button gap lands at 40px this way, vs 60px left-aligned).

### 10.7 No arrow glyph exists in DM Sans

Verified by canvas advance-width comparison: `↗ ➚ ⬈ ⇗ → ➔ ➤` all fall back to a system
font. Figma's arrow is a 17×17 vector with a thin stroke at cap height. `↗` (U+2197) is
the closest native approximation but renders smaller and lower, and varies by OS.
**Deferred to the CSS plan** — one `::after` rule with the SVG. Added to the plan-gated list.

### 10.8 Add-a-Page: the inline field holds "New Page" as a VALUE, not a placeholder

Typing into it appends, producing pages called `New PageAbout Us`. Rename afterwards via
the page row's gear → `PAGE TITLE` / `NAVIGATION TITLE` / `URL SLUG` → `SAVE` (at ~563,241).

Nav reordering by drag works. The sidebar **scrolls during the drag**, so re-measure every
row position between drags — never reuse coordinates.

### 10.9 §1 Hero — DONE, verified against `289:1892`

| | Live | Figma (×0.9922) |
|---|---|---|
| H1 | 79.6 / 85.0 / −3.19, 2 lines, 170 tall | 80 / 85 / −3, 170 |
| H1 line break | forced `<br>` after "and" | same composition |
| "Moora" | `rgb(241,231,209)` via rich-text custom hex | `#F1E7D1` |
| Primary (Tertiary style) | 442×64, `#000` on `#FFE58D` | 434×64 |
| Secondary | 307×67, white, 3px white | 304×64 |
| Text block top | 519 = 57.5% of section | 539/938 = 57.5% |
| Section height | 903 (Row Count 16) | 931 |

Blocks: H1 `8 / 2 / 14 / 18`, primary `14 / 2 / 17 / 9`, secondary `14 / 8 / 16 / 14`.

Accepted deviations: left edge x=103 vs 75 (column-2 floor, §8.11), button gap 40 vs 35,
H1→button gap 63 vs 56, section 3% short. All are grid floors, not fixable natively.

### 10.10 ⚠⚠ SAVE AFTER EVERY 2–3 BLOCK OPERATIONS

The editor dropped out mid-drag during §2 and **every unsaved change since the last save
was lost** — six card resizes and six chip restyles, ~30 minutes. `SAVE` is cheap (~8s).
Do not batch a whole section between saves. Saving mid-section is now the working rule.

### 10.11 ⚠ The grab point that means "move" is narrower than §5 claims

`(x + w/2, y + 6)` is inside the **top-edge resize handle** on short blocks — it moved the
hero's tall H1 but resized §2's 84px chips (`21/3/23/9` → `15/3/23/9`, row-start only).
Use **`y + 14`** or deeper for a move. Always diff the whole `grid-area` afterwards: a
changed row-*start* with an unchanged row-*end* is a resize masquerading as a move.

### 10.12 Text-block "chips": what is and isn't reachable

Block toolbar `Edit` → Design panel. All verified on §2's service chips:

| Control | Selector / label | Notes |
|---|---|---|
| Background colour | `[aria-label="Background Color"]`, click the swatch at the row's right end | popover HAS a hex field (unlike theme rows, §10.3) |
| Per-corner radius | `[aria-label="Individual corner radii"]` then `input[data-test="topLeft-corner-radii-field"]` etc. | gives Figma's right-only pill exactly |
| Padding | `[aria-label="Custom block background padding"]` → `input[aria-label="Top & Bottom"]`, a **percentage** | 3% ≈ 8px, 1% ≈ 2.7px |

**The background paints the whole grid-sized block, not the text.** So a chip's height can
only be a whole number of rows (36.7 / 84 / 131…), never Figma's 50. And Fluid Engine
refuses to shrink a block below its content height — so to get a 1-row chip you must
*first* drop the padding to 1%, then drag the bottom handle up. Doing it in the other order
silently no-ops.

### 10.13 §2 corrections the copy deck and §8.3 both missed

Pulled from `get_design_context` — the live build had all of these wrong:

| Element | Figma | Was live |
|---|---|---|
| Chips | **`#F1F4DC`** pale sage, black 24px, radius 0/50/50/0 | `#F3CC4F` gold, 20px, uniform 16px |
| H2 "How we can help" | **`#44502A`** sage, 64/63/−1.28 | charcoal, 67px |
| Paragraph | **28px**, lh 40, **`#737C5F`** | 20px charcoal |
| Button | **outlined 2px `#EEB700`, text `#4D4D4D`, 28px** | filled gold |
| Cards | 564×414 landscape, 44px gaps | 559×702 portrait |

### 10.14 Four button styles are needed; Squarespace has three

From `get_design_context` on §1/§2/§3/§7:

| Style | Where | Slot |
|---|---|---|
| 32px filled, radius 100 | §1 Book, §6 Get Directions | **Tertiary** |
| 32px outlined **3px** | §1 Meet the Team, §6 Contact Us | **Secondary** |
| 28px filled `#EEB700`, black | §3, §9 | **Primary** |
| 28px outlined **2px** | §2, §7 | *no slot* |

§2/§7 must therefore borrow **Secondary** (32px/3px instead of 28px/2px), themed per
section: `LIGHTEST 1` → `#EEB700` border + `#4D4D4D` text; `DARK 1` → white + white.
Keeping §1 exact was preferred because the client has signed it off.

### 10.15 §2 — state at hand-off

Done and saved: six cards **559×417** landscape in two rows (`4/…/13` and `14/…/23`);
all six chips `#F1F4DC`, right-only 50px radius, 1% padding, hugging their text and flush
with each card's left edge; Row Count 35 → **23**, section **1907 → 1336** (Figma 1426).

Still to do on §2: chip text 20px → 24px (needs Paragraph Medium re-derived); the
"Strength & Conditioning" chip is still 2 rows/84 tall because its text uses a larger
paragraph style; row-2 chips sit flush with the card top where row-1 chips are inset one
row; and the whole header row (H2 sage + col 2, paragraph 28px `#737C5F` at 857 wide,
button → Secondary outlined).

### 10.16 §3 correction — the gold band is a 25% tint, not solid gold

`289:1940` background is `rgba(243,205,79,0.25)` over white (≈`#FCF3D3`), padding 72/60,
gap 116, text column 678 wide, image 823×548. The live section uses theme `bright` =
solid `#F3CC4F` and is much too saturated. H2 `#44502A`, paragraph 28px `#737C5F`.

### 10.17 §7 spec (`350:12`)

Background `rgba(68,80,42,0.75)` over white, padding **200 / 48** → the 153px height is
48 + 57 + 48. Line is DM Sans Medium **40px** white, lh 45, with "physiotherapy" in
SemiBold *italic*. Button outlined 2px white, 28px, + arrow.
