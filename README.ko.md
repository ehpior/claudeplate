# claudeplate

Claude Code CLI를 위한 바로 사용 가능한 템플릿 모음. Commands, skills, agents로 Claude Code 활용도를 높이세요.

[English](README.md)

## 빠른 설치

### Linux / macOS

```bash
# Clone 후 모든 commands 복사
git clone --depth 1 https://github.com/ehpior/claudeplate.git /tmp/claudeplate && \
mkdir -p ~/.claude/commands && \
cp -r /tmp/claudeplate/commands/* ~/.claude/commands/ && \
rm -rf /tmp/claudeplate && \
echo "claudeplate 설치 완료!"
```

### Windows (PowerShell)

```powershell
git clone --depth 1 https://github.com/ehpior/claudeplate.git $env:TEMP\claudeplate
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.claude\commands"
Copy-Item -Recurse "$env:TEMP\claudeplate\commands\*" "$env:USERPROFILE\.claude\commands\"
Remove-Item -Recurse -Force "$env:TEMP\claudeplate"
Write-Host "claudeplate 설치 완료!"
```

## 사용 가능한 명령어

### `/cp` - 통합 응답 제어

상세도, 구현 규모, 코드 포함 여부를 한 번에 조절합니다.

```
/cp [-v N] [-s N] [-nc] <요청>
```

**옵션:**
- `-v N` 또는 `--verbose N`: 응답 상세도 (1-5)
- `-s N` 또는 `--scale N`: 구현 복잡도 (1-5)
- `-nc` 또는 `--nocode`: 코드 블록 사용 금지

**사용 예시:**
```
/cp -v 1 NestJS란?
/cp -v 5 -s 2 로그인 구현해줘
/cp -s 5 인증 미들웨어
/cp -v 3 -nc DI 패턴 설명해줘
```

### `/cp:verbose` - 상세도 조절

응답의 상세 수준을 조절합니다.

| 레벨 | 스타일 |
|------|--------|
| 1 | 핵심만 1-2문장 |
| 2 | 핵심 + 한 줄 근거 |
| 3 | 적절한 구조화, 필요시 예시 |
| 4 | 상세 설명, 여러 예시 |
| 5 | 완전한 분석, 장단점, 대안 포함 |

### `/cp:scale` - 구현 규모 조절

코드의 복잡도와 확장성을 조절합니다.

| 레벨 | 스타일 | 적합한 상황 |
|------|--------|-------------|
| 1 | 최소 코드, 하드코딩 OK | 일회성 스크립트, PoC |
| 2 | 단일 파일, 기본 분리 | MVP, 프로토타입 |
| 3 | 적절한 함수 분리, 기본 에러 처리 | 내부 도구 |
| 4 | 모듈화, 타입 분리, 포괄적 에러 처리 | 프로덕션 초기 |
| 5 | 디자인 패턴, 확장 포인트, 테스트 용이성 | 장기 유지보수 |

### `/cp:nocode` - 개념만 설명

코드 블록 없이 개념과 원리만 설명합니다. 구현 전에 원리를 이해할 때 유용합니다.

## 수동 설치

1. 저장소 클론:
   ```bash
   git clone https://github.com/ehpior/claudeplate.git
   ```

2. 원하는 명령어를 `.claude/commands/` 디렉토리로 복사:
   ```bash
   cp -r claudeplate/commands/cp ~/.claude/commands/
   ```

## 디렉토리 구조

```
claudeplate/
├── commands/
│   └── cp/           # 응답 제어 명령어
│       ├── cp.md
│       ├── verbose.md
│       ├── scale.md
│       └── nocode.md
├── skills/           # (준비 중)
└── agents/           # (준비 중)
```

## 기여하기

이슈와 풀 리퀘스트를 환영합니다!

## 라이센스

[MIT](LICENSE)
