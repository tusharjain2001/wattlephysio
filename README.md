# Wattle Physiotherapy — Squarespace home page build

Rebuilding the Wattle Physiotherapy home page in Squarespace so it matches a Figma design,
**pixel by pixel**, using only native Squarespace blocks.

- **Live site:** `marigold-pear-5w77.squarespace.com` — Squarespace 7.1, template *Alignflow*, trial
- **Design:** [Figma — 01 Homepage](https://www.figma.com/design/PgBXHIxlRdz2CIb7jX7xzk/Wattle-Physiotherapy?node-id=289-1127) — canvas 1920 × 8909, 11 sections
- **Client:** Wattle Physio, Moora WA

## The one constraint that shapes everything

**The client edits this site himself.** Every change must be made with native Squarespace
blocks and Site Styles — never a Code Block, never injected HTML. If something genuinely
cannot be done natively it goes on the Custom CSS list (plan-gated) and is reported, not
worked around with embedded code.

## How the work is done

There is no codebase to compile. The "build" is an agent driving the live Squarespace
editor through **Playwright MCP**, reading the real Figma spec through **Figma MCP**, and
verifying every change against the live DOM.

The loop, per section:

1. `get_design_context` on the section's Figma node — **never** work from a screenshot or
   from the copy deck alone.
2. Measure the live section out of the edit frame with `getComputedStyle`.
3. Fix it in the editor.
4. Re-read the DOM to confirm the change landed.
5. **Save.**

Three prior sessions built from the copy deck alone, which carries no geometry. That is the
documented root cause of "every section is visibly off the Figma".

## Files

| File | What it is |
|---|---|
| `BUILD-REFERENCE.md` | **The important one.** Design tokens, per-section geometry, the Squarespace editor's traps, and every recipe that works. §10 is the most recent and most useful. |
| `COPY-DECK.md` | Every string, verbatim from Figma, plus open questions for the client |
| `NEW-CHAT-PROMPT.md` | Session handover — paste into a fresh Claude Code session to continue |
| `HERMES-PROMPT.md` | One-shot bootstrap prompt for the Hermes agent (clone → install MCPs → run sessions → Telegram updates) |
| `assets-web/` | Downsized images the build actually uses |
| `assets/brand/` | Logo mark, wordmark, footer social icons (SVG) |
| `assets/arch-band/`, `assets/clinic/`, `assets/hero/`, `assets/testimonials/` | Section artwork still needed for §3, §5, §6 |
| `scratchpad/foreground.ps1` | Forces the Playwright Chrome window to the OS foreground (Windows) |

Full-resolution Figma exports (`assets/carousel`, `cta`, `services`, `team` — ~72 MB) are
**deliberately not in git**. Every raster asset is already uploaded to the Squarespace asset
library, and `assets-web/` holds the re-exports the build uses. Re-export from Figma with
`download_assets` if the originals are ever needed.

## Prerequisites

- Claude Code
- **Playwright MCP** with a real, visible Chrome — this build depends on hover-revealed
  editor chrome that never appears in a headless or backgrounded window
- **Figma MCP**, authenticated against the Wattle Physiotherapy file
- A Squarespace session logged in as the site owner

Install:

```bash
claude mcp add playwright -- npx -y @playwright/mcp@latest --browser chrome
claude mcp add --transport http figma https://mcp.figma.com/mcp
```

Then run `/mcp` inside Claude Code and complete the Figma OAuth in the browser.

**Credentials are never stored in this repo.** Squarespace and Figma are authenticated
interactively by a human; anything else lives in 1Password and is read at the moment of use
with `op read "op://<vault>/<item>/<field>"`.

## Before touching the editor

1. Resize the browser to **1920×1080**. Every coordinate in the docs assumes a 1905px edit
   frame, and Squarespace's type is fluid — proportions are wrong at any other width.
2. Keep the Chrome window OS-foreground (`scratchpad/foreground.ps1` on Windows;
   `wmctrl -a` or `xdotool windowactivate` on Linux).
3. Enter edit mode via `/config/pages` → `Home` → the `EDIT` button (~378, 44). Match on
   `innerText === 'EDIT'` — text locators miss it.

## The four rules that cost the most time when broken

1. **Save after every 2–3 block operations.** The editor drops out without warning and
   everything unsaved since the last save is lost. `SAVE` greying out is proof it landed.
2. **Never measure with a Site Styles or section panel open.** The panel shrinks the site
   frame from 1905 to ~1610 and fluid type measures differently. Set the value, close the
   panel, then read `getComputedStyle`.
3. **To move a block, grab it at `y + 14`.** `y + 6` is inside the top-edge resize handle
   on short blocks and silently resizes instead. A changed row-start with an unchanged
   row-end is a resize masquerading as a move.
4. **Scroll and read the rect in separate calls**, with a wait between — reading in the
   same call as `scrollBy` returns the pre-scroll position and every mouse coordinate lands
   ~50px out.

All of this and much more is in `BUILD-REFERENCE.md` §10.

## Status

| Area | State |
|---|---|
| Site title, fonts (DM Sans), header band, logo | done |
| Navigation — Team · Services · Common Conditions · About Us · Contact | done, matches Figma |
| Button style architecture (Primary / Secondary / Tertiary) | done |
| **§1 Hero** | **done — client approved** |
| §2 How we can help | cards + chips done; header row outstanding |
| §3, §4, §6, §7, §9, §10 | built but off-spec — see `NEW-CHAT-PROMPT.md` |
| §5 Reviews, §8 Carousel | not built |

Open decisions for the client are listed at the end of `NEW-CHAT-PROMPT.md` and the top of
`COPY-DECK.md`.
