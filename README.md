# Alex-claude-skills

Alex의 Claude Code 스킬 모음입니다. 이 저장소 하나를 기준으로 모든 컴퓨터와 클라우드 세션의 스킬을 맞춥니다.

## 들어 있는 스킬 (25개)

- 디자인/UI: ui-ux-pro-max, design, design-system, ui-styling, brand, banner-design, slides (nextlevelbuilder/ui-ux-pro-max-skill), taste-skill (Leonxlnx/taste-skill), impeccable (pbakaus/impeccable)
- 브라우저: agent-browser (vercel-labs/agent-browser), webapp-testing
- 스킬 찾기: find-skills (vercel-labs/skills)
- Anthropic 공식 (anthropics/skills): xlsx, frontend-design, canvas-design, algorithmic-art, theme-factory, brand-guidelines, doc-coauthoring, internal-comms, mcp-builder, slack-gif-creator, web-artifacts-builder, academy-guide, discernment-nudge

각 스킬은 원래 저장소의 라이선스를 따릅니다.

## 내 PC의 Claude Code에 설치 (컴퓨터마다 한 번)

Claude Code 안에서:

```
/plugin marketplace add blueocean574-code/Alex-claude-skills
/plugin install alex-skills@alex-claude-skills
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

## 클라우드 세션 (claude.ai/code)

`scripts/cloud-setup.sh` 내용이 클라우드 환경의 설정 스크립트로 등록되어 있어서 새 세션마다 자동으로 설치됩니다.

## 스킬 추가하는 법

1. `skills/<스킬이름>/` 폴더에 스킬을 넣습니다 (`SKILL.md` 포함).
2. `.claude-plugin/marketplace.json`의 `skills` 목록에 `./skills/<스킬이름>`을 추가합니다.
3. 커밋하고 푸시합니다.
