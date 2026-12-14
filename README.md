# 트레이딩·코딩 스킬 작업 공간

휴대폰에서 Claude와 대화하면서 **앱, 코딩, 트레이딩, 자동매매 프로그램**을 만들기 위한 저장소입니다. 명령어를 직접 치지 않아도 됩니다. 하고 싶은 일을 한국어로 말하면 Claude가 스킬을 골라 파일을 만들고 실행합니다.

기본값은 항상 **모의매매**입니다. 실제 주문은 주문 내용을 확인한 뒤 `실주문 진행해`라고 말하기 전에는 나가지 않습니다.

## 설치된 스킬 (141개)

### [obra/superpowers](https://github.com/obra/superpowers) — 15개 · MIT

개발 절차용 스킬입니다. 아이디어 정리, 계획, 테스트, 버그 수정, 끝내기 전 확인에 씁니다.

- `brainstorming`
- `diagnosing-superpowers`
- `dispatching-parallel-agents`
- `executing-plans`
- `finishing-a-development-branch`
- `receiving-code-review`
- `requesting-code-review`
- `subagent-driven-development`
- `systematic-debugging`
- `test-driven-development`
- `using-git-worktrees`
- `using-superpowers`
- `verification-before-completion`
- `writing-plans`
- `writing-skills`

### [anthropics/skills](https://github.com/anthropics/skills) — 6개 · Apache-2.0

화면 디자인, 웹 앱 테스트, MCP 서버, 스킬 작성, 웹 아티팩트, Claude API 스킬만 가져왔습니다. 문서 스킬(docx, pdf, pptx, xlsx)은 넣지 않았습니다.

- `claude-api`
- `frontend-design`
- `mcp-builder`
- `skill-creator`
- `web-artifacts-builder`
- `webapp-testing`

### [tradermonty/claude-trading-skills](https://github.com/tradermonty/claude-trading-skills) — 78개 · MIT

저장소 최상위 `skills/`만 가져왔습니다. 플러그인·예제 폴더의 중복본은 제외했습니다. 시세 분석, 스크리너, 백테스트, 포지션 크기, 매매 규율에 씁니다.

- `backtest-expert`
- `breadth-chart-analyst`
- `breakout-trade-planner`
- `canslim-screener`
- `contrarian-setup-gate`
- `cot-contrarian-detector`
- `crypto-regime-analyzer`
- `data-quality-checker`
- `dividend-growth-pullback-screener`
- `dividend-growth-ranker`
- `downtrend-duration-analyzer`
- `drawdown-circuit-breaker`
- `dual-axis-skill-reviewer`
- `earnings-calendar`
- `earnings-trade-analyzer`
- `economic-calendar-fetcher`
- `edge-candidate-agent`
- `edge-concept-synthesizer`
- `edge-hint-extractor`
- `edge-pipeline-orchestrator`
- `edge-signal-aggregator`
- `edge-strategy-designer`
- `edge-strategy-reviewer`
- `exit-manager`
- `exposure-coach`
- `finviz-screener`
- `ftd-detector`
- `futures-position-sizer`
- `fxmacrodata-calendar`
- `ibd-distribution-day-monitor`
- `institutional-flow-tracker`
- `kanchi-dividend-review-monitor`
- `kanchi-dividend-sop`
- `kanchi-dividend-us-tax-accounting`
- `macro-regime-detector`
- `manifoldbt-backtester`
- `market-breadth-analyzer`
- `market-environment-analysis`
- `market-news-analyst`
- `market-top-detector`
- `mt5-robot-tester`
- `news-reaction-failure-analyzer`
- `options-strategy-advisor`
- `pair-trade-screener`
- `parabolic-short-trade-planner`
- `pead-screener`
- `portfolio-manager`
- `position-sizer`
- `pre-trade-discipline-gate`
- `residual-edge-analyzer`
- `scenario-analyzer`
- `sector-analyst`
- `signal-postmortem`
- `skill-designer`
- `skill-idea-miner`
- `skill-integration-tester`
- `stanley-druckenmiller-investment`
- `stockbee-20pct-study`
- `stockbee-episodic-pivot-analyzer`
- `stockbee-exhaustion-hammer-screener`
- `stockbee-momentum-burst-screener`
- `stockbee-setup-fluency-trainer`
- `strategy-pivot-designer`
- `technical-analyst`
- `theme-detector`
- `trade-hypothesis-ideator`
- `trade-performance-coach`
- `trader-memory-core`
- `trading-skills-navigator`
- `uptrend-analyzer`
- `us-market-bubble-detector`
- `us-stock-analysis`
- `us-undervalued-growth-screener`
- `value-dividend-screener`
- `vcp-intraday-entry`
- `vcp-screener`
- `volatility-target-sizer`
- `weekly-performance-digest`

### [Jakeschincariol/day-trader-skill](https://github.com/Jakeschincariol/day-trader-skill) — 11개 · MIT

미국 주식 데이트레이딩용 `trader-*` 스킬입니다.

- `trader-alerts`
- `trader-analyst`
- `trader-broker`
- `trader-budget`
- `trader-entry`
- `trader-exit`
- `trader-news`
- `trader-pelosi`
- `trader-risk`
- `trader-scanner`
- `trader-timemachine`

### [ccxt/ccxt](https://github.com/ccxt/ccxt) — 4개 · MIT

거래소 연동 스킬입니다. 위치는 업스트림 `.claude/skills/` 입니다.

- `ccxt-cli`
- `ccxt-mcp`
- `ccxt-python`
- `ccxt-typescript`

### [wshobson/agents](https://github.com/wshobson/agents) — 18개 · MIT

`plugins/quantitative-trading` 2개, `plugins/python-development` 16개입니다.

정량 매매:

- `backtesting-frameworks`
- `risk-metrics-calculation`

파이썬 개발:

- `async-python-patterns`
- `python-anti-patterns`
- `python-background-jobs`
- `python-code-style`
- `python-configuration`
- `python-design-patterns`
- `python-error-handling`
- `python-observability`
- `python-packaging`
- `python-performance-optimization`
- `python-project-structure`
- `python-resilience`
- `python-resource-management`
- `python-testing-patterns`
- `python-type-safety`
- `uv-package-manager`

### [firecrawl/anydoc](https://github.com/firecrawl/anydoc) — 1개 · MIT

워드, 엑셀, 파워포인트 같은 문서를 마크다운으로 바꿉니다. 비공식 MCP 서버는 넣지 않았습니다. Claude가 필요할 때 아래 명령을 실행합니다. Node.js 20 이상이 필요하고, 처음 한 번은 네트워크로 도구를 받습니다.

```bash
npx -y @firecrawl/anydoc <파일>
```

- `convert-documents-to-markdown`

### [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) — 6개 · MIT

코드를 필요한 만큼만 짜게 하는 스킬입니다. 비용 띠(화면 위 비용 표시), 훅, 플러그인은 넣지 않았습니다.

- `ponytail`
- `ponytail-audit`
- `ponytail-debt`
- `ponytail-gain`
- `ponytail-help`
- `ponytail-review`

### [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) — 1개 · Apache-2.0

답변을 짧게 하는 스킬만 가져왔습니다. 프록시, Read less, Auto, 래퍼는 넣지 않았습니다. 짧게 말해도 한국어 문장과 매매 위험 안내는 줄이지 않습니다. 이 규칙은 `CLAUDE.md`에 있습니다.

- `caveman`

### [heydamir/unslop](https://github.com/heydamir/unslop) — 1개 · CC BY 4.0

AI가 만든 티가 나는 화면을 사람이 디자인한 화면으로 바꾸는 스킬입니다. 제작: Damir Sokolovsky(@heydamir). 원본 `skills/unslop/` 폴더를 **한 글자도 고치지 않고** 그대로 넣었습니다(17개 파일, 해시 대조 동일, 원본 커밋 896748a). 저작자 표시와 라이선스 전문은 `LICENSES/heydamir__unslop/`에 있습니다. 스킬 설명이 길어(670자) 아래 '일부만 보여 줍니다' 한도를 아껴야 하면 `name-only`로 바꿀 수 있습니다.

- `unslop`

## 스킬 설명은 일부만 보여 줍니다

Claude Code는 대화마다 스킬 이름과 설명을 읽습니다. 설명이 너무 길면 한도를 넘는 설명부터 잘립니다. 기본 한도는 약 8,000자입니다. 설명 없이 이름만 보이게 하는 공식 설정은 [`skillOverrides`](https://code.claude.com/docs/en/skills)의 `"name-only"`입니다.

바꾸기 전 목록은 **54,301자**였습니다. 이름과 설명 글자만 더하면 53,637자입니다. 지금은 **7,743자**입니다. 한도보다 257자 적습니다. 이 글자 수는 설명이 있으면 `- 이름: 설명`, 없으면 `- 이름`으로 한 줄씩 이어 붙인 길이입니다. 스킬 폴더는 지우지 않았습니다. 설명이 없는 스킬도 `/이름`으로 부를 수 있고, 부르면 본문은 그대로 읽습니다.

설정 위치는 `.claude/settings.json`의 `skillOverrides`입니다. 값은 `"name-only"`입니다. 여기에 없는 스킬은 이름과 설명이 둘 다 보입니다.

설명을 그대로 두는 스킬은 18개입니다.

- 개발 절차: `brainstorming`, `writing-plans`, `test-driven-development`, `systematic-debugging`, `verification-before-completion`, `subagent-driven-development`, `executing-plans`
- 거래소·백테스트: `ccxt-python`, `backtesting-frameworks`, `risk-metrics-calculation`, `backtest-expert`, `position-sizer`
- 시장 상태: `market-breadth-analyzer`, `crypto-regime-analyzer`, `trader-memory-core`
- 화면: `frontend-design`
- 짧은 답과 작은 코드: `ponytail`, `caveman`

`ccxt-typescript`, `ccxt-cli`, `ccxt-mcp`, `trader-risk`, `trader-entry`, `trader-exit`, `webapp-testing`, `skill-creator`, `convert-documents-to-markdown`과 나머지 트레이딩 스킬은 이름만 보입니다. 그 설명까지 넣으면 목록이 8,000자를 넘고, 그러면 남겨 둔 설명도 다시 잘립니다. `CLAUDE.md`에 적힌 이름은 설명이 없어도 그 작업에서 부릅니다.

되돌리기:

- 한 스킬의 설명을 다시 보이게 하려면 `skillOverrides`에서 그 이름 줄을 지웁니다.
- 모든 설명을 다시 보이게 하려면 `skillOverrides` 블록 전체를 지웁니다. 목록이 한도를 넘으면 Claude Code가 설명을 다시 자를 수 있습니다.
- ponytail이나 caveman을 빼려면 `.claude/skills/` 안의 해당 폴더를 지웁니다. `skillOverrides`에 그 이름이 있으면 그 줄도 지웁니다.

## 클라우드 세션에서 쓰는 도구

휴대폰 Claude Code(클라우드 세션)에서만 준비합니다. 설치가 실패하거나 느려도 세션은 멈추지 않습니다. 로컬 터미널에서는 설치 스크립트가 바로 끝납니다.

### RTK

명령 출력(테스트, git 등)을 짧게 줄입니다. 실패한 테스트의 실패 내용은 남깁니다. 설치본은 Apache-2.0만 쓰는 `RTK_EDITION=oss`입니다.

원문 출력이 필요하면 `rtk bypass <명령>`을 쓰면 됩니다.

끄기: `.claude/settings.json`에서 `PreToolUse` 블록을 지웁니다. 그러면 명령은 원래대로 실행됩니다.

### Serena

코드 안의 함수·클래스 이름을 찾아 탐색하는 MCP 서버입니다. 공식 설치는 `uv tool install -p 3.13 serena-agent`이고, 마켓플레이스 설치는 쓰지 않습니다.

Serena 애플리케이션은 GPL-3.0입니다. 이 저장소는 그 코드를 담아 다시 배포하지 않습니다. 클라우드 세션이 도구로만 설치해서 씁니다.

끄기: `.mcp.json`에서 `serena` 항목을 지웁니다. 서버가 없거나 시작이 느려도 세션은 계속됩니다.

자동 설치까지 끄려면 `.claude/settings.json`의 `SessionStart` 블록을 지웁니다.

### 넣지 않은 것

Code Mode와 CodeBurn은 클라우드 세션에서 동작하지 않아서 넣지 않았습니다.

## 라이선스

`.claude/skills/` 안의 스킬은 외부 오픈소스입니다. 원본 라이선스는 `LICENSES/`에 있습니다.

| 출처 | 개수 | 라이선스 | 파일 |
| --- | ---: | --- | --- |
| obra/superpowers | 15 | MIT | `LICENSES/obra__superpowers/LICENSE` |
| anthropics/skills | 6 | Apache-2.0 | `LICENSES/anthropics__skills/LICENSE.txt` |
| tradermonty/claude-trading-skills | 78 | MIT | `LICENSES/tradermonty__claude-trading-skills/LICENSE` |
| Jakeschincariol/day-trader-skill | 11 | MIT | `LICENSES/Jakeschincariol__day-trader-skill/LICENSE` |
| ccxt/ccxt | 4 | MIT | `LICENSES/ccxt__ccxt/LICENSE.txt` |
| wshobson/agents | 18 | MIT | `LICENSES/wshobson__agents/LICENSE` |
| firecrawl/anydoc | 1 | MIT | `LICENSES/firecrawl__anydoc/LICENSE` |
| DietrichGebert/ponytail | 6 | MIT | `LICENSES/DietrichGebert__ponytail/LICENSE` |
| JuliusBrussee/caveman | 1 | Apache-2.0 | `LICENSES/JuliusBrussee__caveman/LICENSE` |
| heydamir/unslop | 1 | CC BY 4.0 | `LICENSES/heydamir__unslop/LICENSE` (저작자 표시 유지, 인용 정보 `CITATION.cff`) |

Serena는 위 표에 없습니다. GPL-3.0 코드를 저장소에 넣지 않고, 세션에서 도구로만 실행합니다.

anthropics/skills 저장소 루트에는 LICENSE 파일이 없습니다. 위 파일은 스킬에 들어 있는 Apache-2.0 라이선스이고, 각 스킬 폴더의 `LICENSE.txt`도 그대로 두었습니다. 설명은 `LICENSES/anthropics__skills/SOURCE.txt`에 있습니다.

caveman의 저작권 고지는 `LICENSES/JuliusBrussee__caveman/NOTICE`에 있습니다.

## 휴대폰에서 쓰는 방법

1. 휴대폰 브라우저에서 [claude.ai/code](https://claude.ai/code)를 엽니다.
2. 이 저장소(`matkang/my-ai-skill`)를 엽니다.
3. 채팅으로 하고 싶은 일을 말하면 됩니다. 터미널 명령어를 직접 입력하지 않아도 됩니다.

## 이렇게 말해 보세요

- 설치된 스킬 목록 보여줘
- ccxt로 바이낸스 비트코인 시세 가져오는 봇 만들어줘, 모의매매로
- freqtrade로 이동평균 전략 백테스트해줘
- 미국 주식 데이트레이딩으로 오늘 볼 종목 기준을 trader 스킬로 정리해줘
- 모의매매 봇에 1회 손실 한도, 하루 최대 손실, 손절을 넣어줘
- 백테스트 결과의 최대 낙폭이랑 리스크를 쉬운 말로 설명해줘
- 파이썬으로 업비트 테스트넷 시세만 조회하는 코드 만들어줘. 주문은 넣지 마
- 이동평균 전략을 보기 쉬운 웹 대시보드로 만들어줘
- 이 전략 코드에서 버그 찾아서 고쳐줘
- 새 자동매매 프로그램을 만들기 전에 아이디어부터 같이 정리해줘
