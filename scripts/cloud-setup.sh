# Claude Code cloud setup: Alex's skills + plugins + CLIs. Each step is optional so a failure never blocks the session.
export PATH=/root/.local/bin:$PATH
mkdir -p /root/.claude/skills
src=""
for d in Alex-claude-skills alex-claude-skills; do [ -d "$d/skills" ] && src=$d && break; done
if [ -z "$src" ] && git clone -q --depth 1 https://github.com/blueocean574-code/Alex-claude-skills /tmp/acs 2>/dev/null; then src=/tmp/acs; fi
if [ -n "$src" ]; then cp -r "$src"/skills/* /root/.claude/skills/; else echo "skills repo not reachable, skipped"; fi
if command -v claude >/dev/null; then
  claude plugin marketplace add obra/superpowers && claude plugin install superpowers@superpowers-dev || echo "superpowers failed"
  claude plugin marketplace add bradautomates/claude-video && claude plugin install watch@claude-video || echo "claude-video failed"
fi
npm i -g agent-browser >/dev/null 2>&1 || echo "agent-browser failed"
npx -y get-shit-done-cc@latest --claude --global >/dev/null 2>&1 || echo "GSD failed"
pip install -q yt-dlp >/dev/null 2>&1 || echo "yt-dlp failed"
uv tool install graphifyy >/dev/null 2>&1 && graphify install >/dev/null 2>&1 || echo "graphify failed"
uv tool install --python 3.13 "headroom-ai[all]" >/dev/null 2>&1 || echo "headroom failed"
true
