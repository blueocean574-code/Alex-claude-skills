# Claude Code cloud environment setup: installs Alex's skills, agent-browser and GSD.
mkdir -p /root/.claude/skills
src=""
if [ -d Alex-claude-skills/skills ]; then src=Alex-claude-skills
elif git clone -q --depth 1 https://github.com/blueocean574-code/Alex-claude-skills /tmp/acs 2>/dev/null; then src=/tmp/acs
fi
if [ -n "$src" ]; then cp -r "$src"/skills/* /root/.claude/skills/; else echo "Alex-claude-skills not reachable; skills skipped"; fi
npm i -g agent-browser >/dev/null 2>&1 || echo "agent-browser install failed"
npx -y get-shit-done-cc@latest --claude --global >/dev/null 2>&1 || echo "GSD install failed"
true
