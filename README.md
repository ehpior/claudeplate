# claudeplate

Ready-to-use templates for Claude Code CLI. Commands, skills, and agents to supercharge your Claude Code experience.

[한국어](README.ko.md)

## Quick Install

### Linux / macOS

```bash
# Clone and copy all commands
git clone --depth 1 https://github.com/ehpior/claudeplate.git /tmp/claudeplate && \
mkdir -p ~/.claude/commands && \
cp -r /tmp/claudeplate/commands/* ~/.claude/commands/ && \
rm -rf /tmp/claudeplate && \
echo "claudeplate installed!"
```

### Windows (PowerShell)

```powershell
git clone --depth 1 https://github.com/ehpior/claudeplate.git $env:TEMP\claudeplate
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.claude\commands"
Copy-Item -Recurse "$env:TEMP\claudeplate\commands\*" "$env:USERPROFILE\.claude\commands\"
Remove-Item -Recurse -Force "$env:TEMP\claudeplate"
Write-Host "claudeplate installed!"
```

## Available Commands

### `/cp` - Unified Response Control

Control verbosity, implementation scale, and code inclusion in a single command.

```
/cp [-v N] [-s N] [-nc] <request>
```

**Options:**
- `-v N` or `--verbose N`: Response verbosity level (1-5)
- `-s N` or `--scale N`: Implementation complexity level (1-5)
- `-nc` or `--nocode`: Disable code blocks

**Examples:**
```
/cp -v 1 What is NestJS?
/cp -v 5 -s 2 Implement login
/cp -s 5 Auth middleware
/cp -v 3 -nc Explain DI pattern
```

### `/cp:verbose` - Verbosity Control

Adjust response detail level.

| Level | Style |
|-------|-------|
| 1 | Core answer in 1-2 sentences |
| 2 | Core + brief reasoning |
| 3 | Structured with examples as needed |
| 4 | Detailed with multiple examples |
| 5 | Complete analysis with pros/cons/alternatives |

### `/cp:scale` - Implementation Scale

Control code complexity and extensibility.

| Level | Style | Use Case |
|-------|-------|----------|
| 1 | Minimal code, hardcoding OK | One-off scripts, PoC |
| 2 | Single file, basic separation | MVP, prototype |
| 3 | Proper functions, basic error handling | Internal tools |
| 4 | Modular, typed, comprehensive error handling | Production initial |
| 5 | Design patterns, extension points, testable | Long-term maintenance |

### `/cp:nocode` - Concept Only

Explain concepts without code blocks. Useful for understanding principles before implementation.

## Manual Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/ehpior/claudeplate.git
   ```

2. Copy the commands you want to your `.claude/commands/` directory:
   ```bash
   cp -r claudeplate/commands/cp ~/.claude/commands/
   ```

## Directory Structure

```
claudeplate/
├── commands/
│   └── cp/           # Response control commands
│       ├── cp.md
│       ├── verbose.md
│       ├── scale.md
│       └── nocode.md
├── skills/           # (coming soon)
└── agents/           # (coming soon)
```

## Contributing

Contributions are welcome! Feel free to submit issues and pull requests.

## License

[MIT](LICENSE)
