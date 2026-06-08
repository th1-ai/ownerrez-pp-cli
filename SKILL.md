---
name: pp-ownerrez
description: "Printing Press CLI for Ownerrez. CLI for ownerrez"
author: "DigiGrowthAgency"
license: "Apache-2.0"
argument-hint: "<command> [args] | install cli|mcp"
allowed-tools: "Read Bash"
metadata:
  openclaw:
    requires:
      bins:
        - ownerrez-pp-cli
---

# Ownerrez — Printing Press CLI

## Prerequisites: Install the CLI

This skill drives the `ownerrez-pp-cli` binary. **You must verify the CLI is installed before invoking any command from this skill.** If it is missing, install it first:

1. Install via the Printing Press installer. It defaults binaries to `$HOME/.local/bin` on macOS/Linux and `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows:
   ```bash
   npx -y @mvanhorn/printing-press-library install ownerrez --cli-only
   ```
2. Verify: `ownerrez-pp-cli --version`
3. Ensure the reported install directory is on `$PATH` for the agent/runtime that will invoke this skill.

If the `npx` install fails before this CLI has a public-library category, install Node or use the category-specific Go fallback after publish.

If `--version` reports "command not found" after install, the runtime cannot see the binary directory on `$PATH`. Do not proceed with skill commands until verification succeeds.

CLI for ownerrez

## Command Reference

**blockedDates** — Operations on blocked dates

- `ownerrez-pp-cli blocked-dates create` — Create a blocked date range
- `ownerrez-pp-cli blocked-dates list` — List blocked dates

**bookings** — Operations on bookings

- `ownerrez-pp-cli bookings create` — Create a new booking
- `ownerrez-pp-cli bookings get` — Get a booking by ID
- `ownerrez-pp-cli bookings list` — List all bookings

**fields** — Operations on custom fields

- `ownerrez-pp-cli fields get` — Get a custom field by ID
- `ownerrez-pp-cli fields list` — List all custom field definitions

**guests** — Operations on guests

- `ownerrez-pp-cli guests create` — Create a new guest
- `ownerrez-pp-cli guests get` — Get a guest by ID
- `ownerrez-pp-cli guests list` — List all guests
- `ownerrez-pp-cli guests update` — Update a guest

**inquiries** — Operations on inquiries

- `ownerrez-pp-cli inquiries get` — Get an inquiry by ID
- `ownerrez-pp-cli inquiries list` — List all inquiries

**listings** — Operations on listings

- `ownerrez-pp-cli listings get` — Get a listing by ID
- `ownerrez-pp-cli listings list` — List all listings

**messages** — Operations on messages

- `ownerrez-pp-cli messages get` — Get a message by ID
- `ownerrez-pp-cli messages list` — List messages

**properties** — Operations on properties

- `ownerrez-pp-cli properties get` — Get a property by ID
- `ownerrez-pp-cli properties list` — List all properties

**quotes** — Operations on quotes

- `ownerrez-pp-cli quotes create` — Create a new quote
- `ownerrez-pp-cli quotes get` — Get a quote by ID
- `ownerrez-pp-cli quotes list` — List all quotes

**reviews** — Operations on reviews

- `ownerrez-pp-cli reviews get` — Get a review by ID
- `ownerrez-pp-cli reviews list` — List all reviews

**spotrates** — Operations on spot rates

- `ownerrez-pp-cli spotrates` — List spot rates

**tags** — Operations on tags

- `ownerrez-pp-cli tags get` — Get a tag by ID
- `ownerrez-pp-cli tags list` — List all tags

**threads** — Operations on message threads

- `ownerrez-pp-cli threads get` — Get a thread by ID
- `ownerrez-pp-cli threads list` — List message threads

**users** — Operations on users

- `ownerrez-pp-cli users` — Get the currently authenticated user


### Finding the right command

When you know what you want to do but not which command does it, ask the CLI directly:

```bash
ownerrez-pp-cli which "<capability in your own words>"
```

`which` resolves a natural-language capability query to the best matching command from this CLI's curated feature index. Exit code `0` means at least one match; exit code `2` means no confident match — fall back to `--help` or use a narrower query.

## Auth Setup

Run `ownerrez-pp-cli auth setup` for the registration URL and steps (add `--launch` to open the URL). Then authenticate:

```bash
ownerrez-pp-cli auth login
```

Tokens are stored locally and refreshed automatically.

Run `ownerrez-pp-cli doctor` to verify setup.

## Agent Mode

Add `--agent` to any command. Expands to: `--json --compact --no-input --no-color --yes`.

- **Pipeable** — JSON on stdout, errors on stderr
- **Filterable** — `--select` keeps a subset of fields. Dotted paths descend into nested structures; arrays traverse element-wise. Critical for keeping context small on verbose APIs:

  ```bash
  ownerrez-pp-cli blocked-dates list --property-id 550e8400-e29b-41d4-a716-446655440000 --agent --select id,name,status
  ```
- **Previewable** — `--dry-run` shows the request without sending
- **Offline-friendly** — sync/search commands can use the local SQLite store when available
- **Non-interactive** — never prompts, every input is a flag
- **Explicit retries** — use `--idempotent` only when an already-existing create should count as success

### Response envelope

Commands that read from the local store or the API wrap output in a provenance envelope:

```json
{
  "meta": {"source": "live" | "local", "synced_at": "...", "reason": "..."},
  "results": <data>
}
```

Parse `.results` for data and `.meta.source` to know whether it's live or local. A human-readable `N results (live)` summary is printed to stderr only when stdout is a terminal AND no machine-format flag (`--json`, `--csv`, `--compact`, `--quiet`, `--plain`, `--select`) is set — piped/agent consumers and explicit-format runs get pure JSON on stdout.

## Agent Feedback

When you (or the agent) notice something off about this CLI, record it:

```
ownerrez-pp-cli feedback "the --since flag is inclusive but docs say exclusive"
ownerrez-pp-cli feedback --stdin < notes.txt
ownerrez-pp-cli feedback list --json --limit 10
```

Entries are stored locally at `~/.local/share/ownerrez-pp-cli/feedback.jsonl`. They are never POSTed unless `OWNERREZ_FEEDBACK_ENDPOINT` is set AND either `--send` is passed or `OWNERREZ_FEEDBACK_AUTO_SEND=true`. Default behavior is local-only.

Write what *surprised* you, not a bug report. Short, specific, one line: that is the part that compounds.

## Output Delivery

Every command accepts `--deliver <sink>`. The output goes to the named sink in addition to (or instead of) stdout, so agents can route command results without hand-piping. Three sinks are supported:

| Sink | Effect |
|------|--------|
| `stdout` | Default; write to stdout only |
| `file:<path>` | Atomically write output to `<path>` (tmp + rename) |
| `webhook:<url>` | POST the output body to the URL (`application/json` or `application/x-ndjson` when `--compact`) |

Unknown schemes are refused with a structured error naming the supported set. Webhook failures return non-zero and log the URL + HTTP status on stderr.

## Named Profiles

A profile is a saved set of flag values, reused across invocations. Use it when a scheduled agent calls the same command every run with the same configuration - HeyGen's "Beacon" pattern.

```
ownerrez-pp-cli profile save briefing --json
ownerrez-pp-cli --profile briefing blocked-dates list --property-id 550e8400-e29b-41d4-a716-446655440000
ownerrez-pp-cli profile list --json
ownerrez-pp-cli profile show briefing
ownerrez-pp-cli profile delete briefing --yes
```

Explicit flags always win over profile values; profile values win over defaults. `agent-context` lists all available profiles under `available_profiles` so introspecting agents discover them at runtime.

## Exit Codes

| Code | Meaning |
|------|---------|
| 0 | Success |
| 2 | Usage error (wrong arguments) |
| 3 | Resource not found |
| 4 | Authentication required |
| 5 | API error (upstream issue) |
| 7 | Rate limited (wait and retry) |
| 10 | Config error |

## Argument Parsing

Parse `$ARGUMENTS`:

1. **Empty, `help`, or `--help`** → show `ownerrez-pp-cli --help` output
2. **Starts with `install`** → ends with `mcp` → MCP installation; otherwise → see Prerequisites above
3. **Anything else** → Direct Use (execute as CLI command with `--agent`)

## MCP Server Installation

Install the MCP binary from this CLI's published public-library entry or pre-built release, then register it:

```bash
claude mcp add ownerrez-pp-mcp -- ownerrez-pp-mcp
```

Verify: `claude mcp list`

## Direct Use

1. Check if installed: `which ownerrez-pp-cli`
   If not found, offer to install (see Prerequisites at the top of this skill).
2. Match the user query to the best command from the Unique Capabilities and Command Reference above.
3. Execute with the `--agent` flag:
   ```bash
   ownerrez-pp-cli <command> [subcommand] [args] --agent
   ```
4. If ambiguous, drill into subcommand help: `ownerrez-pp-cli <command> --help`.
