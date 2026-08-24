# Server host notes (Argus VPS) — Wattle build

## Display
- noVNC GUI: path-token URL in `~/.hermes/secrets/server-gui-access.txt` (root only) — ask Argus/Manan for URL+VNC password
- TigerVNC `:1` geometry **1920×1080** (required for editor coords)
- Playwright MCP env forces `DISPLAY=:1` and viewport `1920x1080`

## Login plan (Manan)
1. Open noVNC desktop in your browser
2. Abhishek starts Claude Code → Playwright opens **visible** Chrome on the desktop
3. You log into **Squarespace** in that Playwright Chrome window (site owner)
4. Run `/mcp` in Claude Code → complete **Figma OAuth** when prompted
5. Verify: Figma node `289:1892`; Squarespace Home in edit mode

## Foreground
```bash
./scratchpad/foreground-linux.sh
# or: ./scratchpad/foreground-linux.sh 'Chrome|Playwright'
```
Use whenever hover-revealed SQSP chrome is missing.

## Claude Code start
```bash
sudo -u coder -H bash -lc 'cd /home/coder/projects/wattlephysio && export DISPLAY=:1 && claude'
# paste / follow NEW-CHAT-PROMPT.md
```

## MCPs (user scope)
- playwright: `@playwright/mcp` chrome 1920x1080, DISPLAY=:1
- figma: `https://mcp.figma.com/mcp` (needs OAuth once)

## Hard rules
- Native blocks only — no Code Blocks
- Save every 2–3 ops; BUILD-REFERENCE.md is memory
- Never commit credentials/cookies/screenshots
