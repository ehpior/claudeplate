# claudeplate

Ready-to-use templates for Claude Code CLI.

[한국어](README.ko.md)

## Quick Install

### Linux / macOS

```bash
curl -sL https://raw.githubusercontent.com/ehpior/claudeplate/main/install.sh | bash
```

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/ehpior/claudeplate/main/install.ps1 | iex
```

## Available Commands

| Command | Description |
|---------|-------------|
| `/cp` | Unified response control (`-v` verbosity, `-s` scale, `-nc` no-code) |
| `/cp:verbose` | Adjust response detail level (1-5) |
| `/cp:scale` | Control implementation complexity (1-5) |
| `/cp:nocode` | Explain concepts without code blocks |

### Usage Examples

```
/cp -v 1 What is NestJS?          # Brief answer
/cp -v 5 -s 3 Implement login     # Detailed, moderate complexity
/cp -nc Explain DI pattern        # Concept only, no code
```

### Option Reference

| Option | Values | Description |
|--------|--------|-------------|
| `-v`, `--verbose` | 1-5 | 1: minimal, 5: comprehensive |
| `-s`, `--scale` | 1-5 | 1: PoC/script, 5: production-ready |
| `-nc`, `--nocode` | - | Disable code blocks |

## Manual Installation

```bash
git clone https://github.com/ehpior/claudeplate.git
cp -r claudeplate/commands/* ~/.claude/commands/
```

## License

[MIT](LICENSE)
