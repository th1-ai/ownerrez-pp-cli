# Ownerrez CLI

CLI for ownerrez

Created by [@PiersThackray](https://github.com/PiersThackray) (DigiGrowthAgency).

## Install

The recommended path installs both the `ownerrez-pp-cli` binary and the `pp-ownerrez` agent skill (Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, and other agents supported by the upstream [`skills`](https://github.com/vercel-labs/skills) CLI) in one shot:

```bash
npx -y @mvanhorn/printing-press-library install ownerrez
```

For CLI only (no skill):

```bash
npx -y @mvanhorn/printing-press-library install ownerrez --cli-only
```

For skill only — installs the skill into the same agents as the default command above, but skips the CLI binary (use this to update or reinstall just the skill):

```bash
npx -y @mvanhorn/printing-press-library install ownerrez --skill-only
```

To constrain the skill install to one or more specific agents (repeatable — agent names match the [`skills`](https://github.com/vercel-labs/skills) CLI):

```bash
npx -y @mvanhorn/printing-press-library install ownerrez --agent claude-code
npx -y @mvanhorn/printing-press-library install ownerrez --agent claude-code --agent codex
```

### Without Node

The generated install path is category-agnostic until this CLI is published. If `npx` is not available before publish, install Node or use the category-specific Go fallback from the public-library entry after publish.

### Pre-built binary

Download a pre-built binary for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/ownerrez-current). On macOS, clear the Gatekeeper quarantine: `xattr -d com.apple.quarantine <binary>`. On Unix, mark it executable: `chmod +x <binary>`.

<!-- pp-hermes-install-anchor -->
## Install for Hermes

Install the CLI binary first. The installer writes binaries to a per-user managed bin directory by default: `$HOME/.local/bin` on macOS/Linux and `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows.

```bash
npx -y @mvanhorn/printing-press-library install ownerrez --cli-only
```

Then install the focused Hermes skill.

From the Hermes CLI:

```bash
hermes skills install mvanhorn/printing-press-library/cli-skills/pp-ownerrez --force
```

Inside a Hermes chat session:

```bash
/skills install mvanhorn/printing-press-library/cli-skills/pp-ownerrez --force
```

Restart the Hermes session or gateway if the newly installed skill is not visible immediately.

## Install for OpenClaw
Install both the CLI binary and the focused OpenClaw skill. The installer defaults binaries to a per-user bin directory (`$HOME/.local/bin` on macOS/Linux, `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows):

```bash
npx -y @mvanhorn/printing-press-library install ownerrez --agent openclaw
```

Restart the OpenClaw session or gateway if the newly installed skill is not visible immediately.

## Use with Claude Desktop

This CLI ships an [MCPB](https://github.com/modelcontextprotocol/mcpb) bundle — Claude Desktop's standard format for one-click MCP extension installs (no JSON config required).

The bundle reuses your local OAuth tokens — authenticate first if you haven't:

```bash
ownerrez-pp-cli auth login
```

To install:

1. Download the `.mcpb` for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/ownerrez-current).
2. Double-click the `.mcpb` file. Claude Desktop opens and walks you through the install.
3. Fill in `OWNERREZ_ACCESS_TOKEN` when Claude Desktop prompts you.

Requires Claude Desktop 1.0.0 or later. Pre-built bundles ship for macOS Apple Silicon (`darwin-arm64`) and Windows (`amd64`, `arm64`); for other platforms, use the manual config below.

<details>
<summary>Manual JSON config (advanced)</summary>

If you can't use the MCPB bundle (older Claude Desktop, unsupported platform), install the MCP binary and configure it manually.


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Add to your Claude Desktop config (`~/Library/Application Support/Claude/claude_desktop_config.json`):

```json
{
  "mcpServers": {
    "ownerrez": {
      "command": "ownerrez-pp-mcp",
      "env": {
        "OWNERREZ_ACCESS_TOKEN": "<your-key>"
      }
    }
  }
}
```

</details>

## Quick Start

### 1. Install

See [Install](#install) above.

### 2. Authenticate

Authorize via your browser:

```bash
ownerrez-pp-cli auth login
```

This opens a browser window to complete the OAuth2 flow. Your tokens are stored locally and refreshed automatically.

### 3. Verify Setup

```bash
ownerrez-pp-cli doctor
```

This checks your configuration and credentials.

### 4. Try Your First Command

```bash
ownerrez-pp-cli blocked-dates list --property-id 550e8400-e29b-41d4-a716-446655440000
```

## Usage

Run `ownerrez-pp-cli --help` for the full command reference and flag list.

## Commands

### blockedDates

Operations on blocked dates

- **`ownerrez-pp-cli blocked-dates create`** - Create a blocked date range
- **`ownerrez-pp-cli blocked-dates list`** - List blocked dates

### bookings

Operations on bookings

- **`ownerrez-pp-cli bookings create`** - Create a new booking
- **`ownerrez-pp-cli bookings get`** - Get a booking by ID
- **`ownerrez-pp-cli bookings list`** - List all bookings

### fields

Operations on custom fields

- **`ownerrez-pp-cli fields get`** - Get a custom field by ID
- **`ownerrez-pp-cli fields list`** - List all custom field definitions

### guests

Operations on guests

- **`ownerrez-pp-cli guests create`** - Create a new guest
- **`ownerrez-pp-cli guests get`** - Get a guest by ID
- **`ownerrez-pp-cli guests list`** - List all guests
- **`ownerrez-pp-cli guests update`** - Update a guest

### inquiries

Operations on inquiries

- **`ownerrez-pp-cli inquiries get`** - Get an inquiry by ID
- **`ownerrez-pp-cli inquiries list`** - List all inquiries

### listings

Operations on listings

- **`ownerrez-pp-cli listings get`** - Get a listing by ID
- **`ownerrez-pp-cli listings list`** - List all listings

### messages

Operations on messages

- **`ownerrez-pp-cli messages get`** - Get a message by ID
- **`ownerrez-pp-cli messages list`** - List messages

### properties

Operations on properties

- **`ownerrez-pp-cli properties get`** - Get a property by ID
- **`ownerrez-pp-cli properties list`** - List all properties

### quotes

Operations on quotes

- **`ownerrez-pp-cli quotes create`** - Create a new quote
- **`ownerrez-pp-cli quotes get`** - Get a quote by ID
- **`ownerrez-pp-cli quotes list`** - List all quotes

### reviews

Operations on reviews

- **`ownerrez-pp-cli reviews get`** - Get a review by ID
- **`ownerrez-pp-cli reviews list`** - List all reviews

### spotrates

Operations on spot rates

- **`ownerrez-pp-cli spotrates`** - List spot rates

### tags

Operations on tags

- **`ownerrez-pp-cli tags get`** - Get a tag by ID
- **`ownerrez-pp-cli tags list`** - List all tags

### threads

Operations on message threads

- **`ownerrez-pp-cli threads get`** - Get a thread by ID
- **`ownerrez-pp-cli threads list`** - List message threads

### users

Operations on users

- **`ownerrez-pp-cli users`** - Get the currently authenticated user


## Output Formats

```bash
# Human-readable table (default in terminal, JSON when piped)
ownerrez-pp-cli blocked-dates list --property-id 550e8400-e29b-41d4-a716-446655440000

# JSON for scripting and agents
ownerrez-pp-cli blocked-dates list --property-id 550e8400-e29b-41d4-a716-446655440000 --json

# Filter to specific fields
ownerrez-pp-cli blocked-dates list --property-id 550e8400-e29b-41d4-a716-446655440000 --json --select id,name,status

# Dry run — show the request without sending
ownerrez-pp-cli blocked-dates list --property-id 550e8400-e29b-41d4-a716-446655440000 --dry-run

# Agent mode — JSON + compact + no prompts in one flag
ownerrez-pp-cli blocked-dates list --property-id 550e8400-e29b-41d4-a716-446655440000 --agent
```

## Agent Usage

This CLI is designed for AI agent consumption:

- **Non-interactive** - never prompts, every input is a flag
- **Pipeable** - `--json` output to stdout, errors to stderr
- **Filterable** - `--select id,name` returns only fields you need
- **Previewable** - `--dry-run` shows the request without sending
- **Explicit retries** - add `--idempotent` to create retries when a no-op success is acceptable
- **Confirmable** - `--yes` for explicit confirmation of destructive actions
- **Piped input** - write commands can accept structured input when their help lists `--stdin`
- **Offline-friendly** - sync/search commands can use the local SQLite store when available
- **Agent-safe by default** - no colors or formatting unless `--human-friendly` is set

Exit codes: `0` success, `2` usage error, `3` not found, `4` auth error, `5` API error, `7` rate limited, `10` config error.

## Health Check

```bash
ownerrez-pp-cli doctor
```

Verifies configuration, credentials, and connectivity to the API.

## Configuration

Config file: `~/.config/ownerrez-pp-cli/config.toml`

Static request headers can be configured under `headers`; per-command header overrides take precedence.

Environment variables:

| Name | Kind | Required | Description |
| --- | --- | --- | --- |
| `OWNERREZ_ACCESS_TOKEN` | per_call | Yes | Set to your API credential. |
| `OWNERREZ_USERNAME` | per_call | Yes | Set to your API credential. |

### agentcookie (optional)

If you use agentcookie to sync secrets across machines, this CLI auto-adopts agentcookie-managed credentials with no extra setup. When the daemon writes to this CLI's config, `ownerrez-pp-cli doctor` reports `agentcookie: detected` and `auth-status` labels the source as `agentcookie`. Skip this section if you don't use agentcookie - the CLI works the same as any other.

## Troubleshooting
**Authentication errors (exit code 4)**
- Run `ownerrez-pp-cli doctor` to check credentials
- Verify the environment variable is set: `echo $OWNERREZ_ACCESS_TOKEN`
**Not found errors (exit code 3)**
- Check the resource ID is correct
- Run the `list` command to see available items

---

Generated by [CLI Printing Press](https://github.com/mvanhorn/cli-printing-press)
