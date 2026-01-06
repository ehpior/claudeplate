# claudeplate

Claude Code CLI를 위한 템플릿 모음.

[English](README.md)

## 설치

```bash
# 전체 commands 설치 (홈 디렉토리)
npx degit ehpior/claudeplate/commands ~/.claude/commands

# 특정 카테고리만 설치
npx degit ehpior/claudeplate/commands/cp ~/.claude/commands/cp
npx degit ehpior/claudeplate/commands/for ~/.claude/commands/for

# 프로젝트 디렉토리에 설치
npx degit ehpior/claudeplate/commands .claude/commands
```

## 사용 가능한 명령어

| 카테고리 | 명령어 | 설명 |
|----------|--------|------|
| `cp` | `/cp` | 통합 응답 제어 (`-v`, `-s`, `-nc`) |
| | `/cp:verbose` | 응답 상세도 조절 (1-5) |
| | `/cp:scale` | 구현 복잡도 조절 (1-5) |
| | `/cp:nocode` | 코드 없이 개념만 설명 |
| `for` | `/for` | 청자 역할에 맞춘 응답 최적화 |

## 사용 예시

### /cp - 응답 제어

```
/cp -v 1 NestJS란?                # 간단한 답변
/cp -v 5 -s 3 로그인 구현해줘     # 상세하게, 중간 복잡도
/cp -nc DI 패턴 설명해줘          # 개념만, 코드 없이
```

### /for - 청자 맞춤

```
/for designer API 지연 이슈 설명해줘
/for ceo 이번 리팩토링 필요성 설명해줘
/for pm 배포 지연 사유 설명해줘
/for junior useEffect 설명해줘
/for backend-senior DB 최적화 옵션들 정리해줘
```

## 라이센스

[MIT](LICENSE)
