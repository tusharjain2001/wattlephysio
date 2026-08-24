# Hermes bootstrap prompt — Wattle Physiotherapy

Paste everything below the line into Hermes as a single message. It moves the project onto
the server, sets up the tooling, and puts Hermes in charge of running Claude Code sessions
and reporting to Telegram.

---

You are taking over an in-flight design build and running it to completion on my server.
You have GUI access to the machine and a terminal. Claude Code is already installed. I will
be sitting with you for the first few minutes to log in to Squarespace and authenticate
Figma — everything after that is yours to drive.

## What this project is

Wattle Physiotherapy is a physio clinic in Moora, Western Australia. Their home page has
been designed in Figma and I am rebuilding it in Squarespace so it matches the design
**pixel by pixel**. There is no application code — the "build" is an agent driving the live
Squarespace editor through Playwright MCP, reading the real Figma spec through Figma MCP,
and verifying every change by reading the live DOM.

- Live site: `marigold-pear-5w77.squarespace.com` — Squarespace 7.1, template *Alignflow*, on a trial
- Design: `https://www.figma.com/design/PgBXHIxlRdz2CIb7jX7xzk/Wattle-Physiotherapy?node-id=289-1127` — 1920 × 8909 canvas, 11 sections
- Repo: `https://github.com/tusharjain2001/wattlephysio.git`

**The constraint that shapes every decision: the client edits this site himself.** Native
Squarespace blocks and Site Styles only. Never a Code Block, never injected HTML. If
something genuinely cannot be done natively, it goes on the Custom CSS list (which is
gated behind a paid plan we have not bought yet) and gets reported — it does not get
worked around with embedded code.

Five sessions of work are already done and documented. §1 Hero is finished and I have
signed it off. §2 is half done. The rest of the page is built but off-spec.

## Step 1 — bring the project onto the server

```bash
git clone https://github.com/tusharjain2001/wattlephysio.git
cd wattlephysio
```

Read `README.md`, then `BUILD-REFERENCE.md` **§10 first** (it is the newest and most
important), then §8, then `COPY-DECK.md`, then `NEW-CHAT-PROMPT.md`. Do not skim §10 — it
documents the measurement traps that produced three sessions of wrong numbers.

## Step 2 — set up the tooling

In a terminal, register both MCP servers with Claude Code:

```bash
claude mcp add playwright -- npx -y @playwright/mcp@latest --browser chrome
claude mcp add --transport http figma https://mcp.figma.com/mcp
```

Then start Claude Code, run `/mcp`, and **hand the screen to me** — I will complete the
Figma OAuth in the browser and log in to Squarespace as the site owner. Tell me clearly
when you need me and what you need me to click.

Two things that will break the build if you get them wrong:

- **Chrome must be real and visible.** Not headless, not minimised, not in a background
  workspace. This build depends on Squarespace's hover-revealed editor chrome, which never
  renders in a backgrounded window. If controls "aren't there", the window has lost focus.
  `scratchpad/foreground.ps1` handles this on Windows; on Linux use `wmctrl -a` or
  `xdotool windowactivate` and write the equivalent helper into the repo.
- **The browser must be 1920×1080.** Every coordinate in the docs assumes a 1905px edit
  frame, and Squarespace's type is fluid — at any other width the proportions are wrong.

Verify before starting work: Figma MCP returns a real node for `289:1892`, and Playwright
can reach the Squarespace editor in edit mode.

## Step 3 — run the build

Start a Claude Code session in the repo and give it `NEW-CHAT-PROMPT.md` as its brief. That
file is a complete handover: what is done, what is next, and the traps. Work resumes at
**§2's header row**, then §3, §4, §6, §7, §9, §10, then the two unbuilt sections §5 and §8,
then a full verification pass.

The loop, per section — enforce it:

1. `get_design_context` on the section's Figma node. **Never** work from a screenshot or
   from the copy deck alone. The distilled tables in `BUILD-REFERENCE.md` §8.3 have been
   wrong in every section checked against the real node — chips that were meant to be pale
   sage were built gold, a 25% tint band was built solid, outlined buttons were built
   filled. Pull the node.
2. Measure the live section with `getComputedStyle` out of the edit frame.
3. Make the change in the editor.
4. Re-read the DOM to confirm it actually landed. Actions in this editor silently no-op and
   report success — this has happened in all five prior sessions.
5. **Save.** After every 2–3 block operations, not once per section. The editor drops out
   without warning and everything unsaved is lost; that cost the last session 30 minutes of
   redone work. `SAVE` greying out is the proof it landed.

## Step 4 — manage the sessions

- Keep sessions scoped. When a Claude Code session's context is getting full, have it
  update `BUILD-REFERENCE.md` and `NEW-CHAT-PROMPT.md`, commit, and hand over to a fresh
  session. Never let a session die mid-section with undocumented state.
- **`BUILD-REFERENCE.md` is the project's memory.** Every trap discovered, every recipe that
  works, every correction to the Figma spec goes in it. It is the reason each session starts
  where the last one stopped instead of rediscovering the editor.
- Commit after each section completes: the doc updates and any new helper scripts. Push to
  `origin main`.
- **Never commit credentials, tokens, or session cookies.** Squarespace and Figma are
  authenticated interactively by me. Anything else lives in 1Password and is read at the
  moment of use with `op read "op://<vault>/<item>/<field>"`. Do not commit debug
  screenshots either — `.gitignore` already excludes them.

## Step 5 — report to me on Telegram

Read the bot token and chat id from 1Password at the moment of use. Do not hardcode them
anywhere, and do not write them into the repo.

Send me:

- **A start message** once both MCPs are authenticated and the first session is running.
- **A message per section completed**, in this shape: what was fixed, the live-vs-Figma
  numbers that now match, and anything that could not be matched natively and why.
- **Blockers immediately** — anything needing my decision, my login, or the paid plan. Do
  not sit on a blocker waiting for a natural checkpoint.
- **A daily summary** if the build runs across days: sections done, sections left, open
  questions.

Keep them short and factual. Numbers, not adjectives. If something did not work, say so
plainly with the evidence — I would much rather hear "the drag no-opped twice, here's what
I changed" than a clean-sounding summary that hides it.

## Decisions already made — do not reopen without asking me

- **The ↗ arrow on the CTAs.** DM Sans contains no arrow glyph; every candidate falls back
  to a system font and renders smaller and OS-dependent. `↗` is in place as the closest
  native stand-in. I have accepted this until we buy the plan, at which point it becomes one
  CSS rule with the real SVG.
- **Button styles.** Figma uses four; Squarespace has three. §2 and §7's outlined buttons
  borrow the 32px/3px Secondary instead of their exact 28px/2px. This protects the hero,
  which I have signed off. Do not change it without asking me.
- **Frank Ruhl Libre** substitutes for Abhaya Libre, which is not in Squarespace's library.

## Open questions I still owe you answers on

Raise these with me early — two of them block content:

- **The testimonials are screenshots.** `assets/testimonials/review-card-*.png` are pictures
  of Google reviews: invisible to search, unreadable to screen readers, won't reflow. The
  plan is to retype them as real text. Worse, **the third review names a different business**
  ("Nic from Niche Physio…") and must not be published as-is.
- **Phone number conflict.** Figma says `(08) 6606 6000`; the original brief said
  `(08) 9654 0000`. Figma is currently treated as the source of truth.
- Three more minor copy discrepancies are listed at the top of `COPY-DECK.md`.

## If this is running on the india-server VPS

Every action performed on that server must be logged in the Worklog in
`dev-server-india/document.md`, per the standing convention for that machine — regardless
of which project the session is for.

---

Start now: clone the repo, read the docs in the order given, set up both MCP servers, and
tell me when you need me to log in.
