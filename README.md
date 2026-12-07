# Alex-claude-skills

Alex의 Claude Code 스킬 모음입니다. 이 저장소 하나를 기준으로 모든 컴퓨터와 클라우드 세션의 스킬을 맞춥니다.

## 들어 있는 것

### alex-skills 플러그인 (이 저장소의 `skills/`, 28개)

- 디자인/UI: ui-ux-pro-max, design, design-system, ui-styling, brand, banner-design, slides (nextlevelbuilder/ui-ux-pro-max-skill), taste-skill (Leonxlnx/taste-skill), impeccable (pbakaus/impeccable)
- 브라우저: agent-browser (vercel-labs/agent-browser), webapp-testing
- 스킬 찾기: find-skills (vercel-labs/skills)
- 질문 공세: grill-me, grilling (mattpocock/skills)
- 보안 감사: security-audit (cloudflare/security-audit-skill)
- Anthropic 공식 (anthropics/skills): xlsx, frontend-design, canvas-design, algorithmic-art, theme-factory, brand-guidelines, doc-coauthoring, internal-comms, mcp-builder, slack-gif-creator, web-artifacts-builder, academy-guide, discernment-nudge

### 원래 저장소에서 바로 받는 플러그인

- superpowers (obra/superpowers)
- watch (bradautomates/claude-video) — `/watch`로 영상 보기, ffmpeg와 yt-dlp 필요

각 스킬은 원래 저장소의 라이선스를 따릅니다.

## 내 PC의 Claude Code에 설치 (컴퓨터마다 한 번)

Claude Code 안에서:

```
/plugin marketplace add blueocean574-code/Alex-claude-skills
/plugin install alex-skills@alex-claude-skills
/plugin install superpowers@alex-claude-skills
/plugin install watch@alex-claude-skills
```

저장소가 비공개라서 그 PC에 GitHub 로그인(`gh auth login` 또는 git 자격 증명)이 되어 있어야 합니다.

스킬을 바꾼 뒤 다른 PC에 반영하려면:

```
/plugin marketplace update alex-claude-skills
```

## 스킬 말고 따로 깔아야 하는 것 (컴퓨터마다 한 번)

```bash
npm i -g agent-browser && agent-browser install
```

```bash
npx get-shit-done-cc@latest --claude --global
```

```bash
uv tool install graphifyy && graphify install
```

```bash
uv tool install --python 3.13 "headroom-ai[all]"
```

headroom은 Claude Code를 감싸는 토큰 절약 프록시입니다. 쓸 때는 `claude` 대신 `headroom wrap claude`로 실행합니다.

```bash
pip install yt-dlp
```

ffmpeg는 운영체제 패키지로 설치합니다 (macOS: `brew install ffmpeg`).

### claude-mem (세션 간 기억)

Claude Code 안에서:

```
/plugin marketplace add thedotmack/claude-mem
/plugin install claude-mem@thedotmack
```

그다음 터미널에서 실행하면 브라우저에 설정 화면이 열립니다:

```bash
npx claude-mem install --setup browser
```

기억은 그 PC의 `~/.claude-mem`에 저장됩니다. 익명 사용 통계가 기본으로 켜져 있으며, `npx claude-mem telemetry disable`로 끌 수 있습니다.

### OpenMausBot (데스크톱 앱)

https://github.com/milind-soni/OpenMausBot/releases/latest 에서 운영체제에 맞는 설치 파일(macOS .dmg, Windows .exe, Ubuntu .deb)을 받아 설치합니다. 내 PC의 `claude` CLI를 사용합니다.

## 클라우드 세션 (claude.ai/code)

`scripts/cloud-setup.sh` 내용이 클라우드 환경의 설정 스크립트로 등록되어 있어서 새 세션마다 자동으로 설치됩니다.

## 스킬 추가하는 법

1. `skills/<스킬이름>/` 폴더에 스킬을 넣습니다 (`SKILL.md` 포함).
2. `.claude-plugin/marketplace.json`의 `skills` 목록에 `./skills/<스킬이름>`을 추가합니다.
3. 커밋하고 푸시합니다.
