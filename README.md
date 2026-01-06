# claudeplate

Ready-to-use templates for Claude Code CLI.

[한국어](README.ko.md)

## Install

```bash
# All commands (to home directory)
npx degit ehpior/claudeplate/commands ~/.claude/commands

# Specific category only
npx degit ehpior/claudeplate/commands/cp ~/.claude/commands/cp
npx degit ehpior/claudeplate/commands/for ~/.claude/commands/for

# To project directory
npx degit ehpior/claudeplate/commands .claude/commands
```

## Available Commands

| Category | Command | Description |
|----------|---------|-------------|
| `cp` | `/cp` | Unified response control (`-v`, `-s`, `-nc`) |
| | `/cp:verbose` | Adjust response detail level (1-5) |
| | `/cp:scale` | Control implementation complexity (1-5) |
| | `/cp:nocode` | Explain concepts without code blocks |
| `for` | `/for` | Audience-optimized response by role |

## Usage Examples

### /cp - Response Control

```
/cp -v 1 What is NestJS?          # Brief answer
/cp -v 5 -s 3 Implement login     # Detailed, moderate complexity
/cp -nc Explain DI pattern        # Concept only, no code
```

### /for - Audience Optimization

```
/for designer API delay issue
/for ceo Why we need this refactoring
/for pm Deployment delay reason
/for junior Explain useEffect
/for backend-senior Database optimization options
```

## License

[MIT](LICENSE)
