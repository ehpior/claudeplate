# claudeplate

Claude Code CLI를 위한 템플릿 모음.

[English](README.md)

## 설치

```bash
# 전체 commands 설치 (홈 디렉토리)
npx degit ehpior/claudeplate/commands ~/.claude/commands

# 특정 카테고리만 설치
npx degit ehpior/claudeplate/commands/cp ~/.claude/commands/cp

# 프로젝트 디렉토리에 설치
npx degit ehpior/claudeplate/commands .claude/commands
```

## 사용 가능한 명령어

| 명령어 | 설명 |
|--------|------|
| `/cp` | 통합 응답 제어 (`-v` 상세도, `-s` 규모, `-nc` 코드 금지) |
| `/cp:verbose` | 응답 상세도 조절 (1-5) |
| `/cp:scale` | 구현 복잡도 조절 (1-5) |
| `/cp:nocode` | 코드 없이 개념만 설명 |

### 사용 예시

```
/cp -v 1 NestJS란?                # 간단한 답변
/cp -v 5 -s 3 로그인 구현해줘     # 상세하게, 중간 복잡도
/cp -nc DI 패턴 설명해줘          # 개념만, 코드 없이
```

### 옵션 참조

| 옵션 | 값 | 설명 |
|------|-----|------|
| `-v`, `--verbose` | 1-5 | 1: 최소, 5: 완전 분석 |
| `-s`, `--scale` | 1-5 | 1: PoC/스크립트, 5: 프로덕션 수준 |
| `-nc`, `--nocode` | - | 코드 블록 비활성화 |

## 라이센스

[MIT](LICENSE)
