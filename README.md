# claude-agents

Claude Code subagents for the UI test workflow. No Java here - just agent definitions, the CI MCP config and install scripts.

| Agent | Where it runs | What it does |
|---|---|---|
| `jira-agent` | Claude Code on your desktop | Asks for a story key, reads it via the Atlassian MCP server, writes `stories/<KEY>.md` |
| `playwright-test` | Claude Code on your desktop | Explores the app with Playwright MCP, writes feature + steps + page objects on core-ui, runs them |
| `fix-failure` | Jenkins (`claude -p`) or desktop | Classifies failures, fixes test-side breakages only, re-runs, writes `target/autofix-report.md` |
| `pr-agent` | Jenkins (`claude -p`) or desktop | Commits fixes to an `autofix/*` branch, pushes, opens a PR with the report |

## Layout
```
agents/   *.md subagent definitions (YAML front matter + instructions)
mcp/      ci-mcp.json - headless Playwright MCP used by Jenkins
scripts/  install.sh / install.ps1 - copy agents into ~/.claude/agents or <repo>/.claude/agents
```
The interactive Playwright MCP config lives in `web-e2e-tests/.mcp.json`. The Atlassian server is added once per
machine with `claude mcp add` (see SETUP.md) so no Jira credentials ever sit in a repo.

## Install on your desktop
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -RepoPath ..\web-e2e-tests
```
```bash
./scripts/install.sh ../web-e2e-tests
```
Re-run after changing an agent. Jenkins checks out this repo and copies the agents into its workspace on every run.

## Tool names
`tools:` refers to MCP servers by the names used in the MCP config (`playwright`, `atlassian`), e.g. `mcp__playwright__*`.
If you rename a server, update the agent files too.
