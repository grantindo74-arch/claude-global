#!/usr/bin/env bash
# Cloud sessions only: load Grant's shared instructions (GLOBAL.md) from the
# public repo grantindo74-arch/claude-global. Whatever this prints at session
# start is handed to Claude as extra instructions.
# On the laptop and droplet, GLOBAL.md already comes in through ~/.claude/CLAUDE.md,
# so this does nothing there (CLAUDE_CODE_REMOTE is only "true" in the cloud).
[ "$CLAUDE_CODE_REMOTE" = "true" ] || exit 0

url="https://raw.githubusercontent.com/grantindo74-arch/claude-global/main/GLOBAL.md"
echo "Grant's shared instructions (GLOBAL.md from grantindo74-arch/claude-global). Follow them in this session:"
echo
curl -fsSL --max-time 10 "$url" || echo "(Couldn't download GLOBAL.md from $url. Tell Grant his shared instructions didn't load.)"
exit 0
