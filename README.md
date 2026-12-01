# claude-agents - shared QA plugin marketplace

This repo is a Claude Code **plugin marketplace** (`sandarbh-qa`) containing one plugin, **`qa-agents`**.
Teams install it instead of copying agent files into their projects; updates are published here once.

| Agent | What it does |
|---|---|
| `jira-agent` | Asks for a story key, reads it via the Atlassian MCP server, writes `stories/<KEY>.md` |
| `playwright-test` | Explores the app with Playwright MCP, writes feature + steps + page objects on core-ui, runs them |
| `fix-failure` | Classifies failures, fixes test-side breakages only, re-runs, writes `target/autofix-report.md` |
| `pr-agent` | Commits fixes to an `autofix/*` branch, pushes, opens a PR with the report |

## Layout
```
.claude-plugin/marketplace.json        marketplace catalog (name: sandarbh-qa)
plugins/qa-agents/.claude-plugin/plugin.json   plugin manifest (bump "version" on every release)
plugins/qa-agents/agents/*.md          the agents
mcp/ci-mcp.json                        headless Playwright MCP used by Jenkins
```

## For a team adopting it (one project)
Commit `.claude/settings.json` in the test project:
```json
{
  "extraKnownMarketplaces": {
    "sandarbh-qa": { "source": { "source": "github", "repo": "sandarbh90/claude-agents" } }
  },
  "enabledPlugins": { "qa-agents@sandarbh-qa": true }
}
```
Each developer opening the project in Claude Code is prompted to add the marketplace and install the plugin.
Or install by hand:
```bash
claude plugin marketplace add sandarbh90/claude-agents
claude plugin install qa-agents@sandarbh-qa
```
The project needs: a `.mcp.json` with a `playwright` server, the `atlassian` MCP server added per user,
and the core-ui conventions (see web-e2e-tests for the reference project).

## Releasing a change
1. Edit an agent under `plugins/qa-agents/agents/`.
2. Bump `version` in `plugins/qa-agents/.claude-plugin/plugin.json`.
3. `claude plugin validate .` then commit and push.
4. Users get it with `claude plugin marketplace update sandarbh-qa` (or `/plugin` → update). Jenkins always checks out this repo fresh.

## Test locally before pushing
```bash
claude --plugin-dir ./plugins/qa-agents
```
