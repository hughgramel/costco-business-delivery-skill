# costco-claude-skill

A [Claude Code](https://claude.com/claude-code) custom skill that gives Claude access to the [costco-business-sdk](https://github.com/hughgramel/costco-business-sdk) for searching Costco Business Delivery products, finding deals, and discovering warehouse locations.

## What This Does

Once installed, you can ask Claude things like:

- "Search for coffee at the nearest Costco Business Center to 98105"
- "Find deals with at least 20% off at the Lynnwood store"
- "How many products does the Phoenix Business Center have?"
- "Export the full catalog for location 115 to CSV"
- "What are the nearest Business Centers to Dallas?"

Claude will use the `costco-biz` CLI tool and `costco_business_sdk` Python library to query the real-time Costco Business Delivery API and return structured results.

You can also invoke it directly with `/costco <query>`.

## Prerequisites

Install the Costco Business SDK:

```bash
pip install costco-business-sdk
```

Or from source:

```bash
git clone https://github.com/hughgramel/costco-business-sdk.git
cd costco-business-sdk
pip install -e .
```

Verify it works:

```bash
costco-biz nearest 98105
```

## Installation

### Option 1: Symlink (recommended for development)

```bash
git clone https://github.com/hughgramel/costco-claude-skill.git ~/repos/costco-claude-skill
cd ~/repos/costco-claude-skill
./install.sh
```

### Option 2: Manual copy

```bash
mkdir -p ~/.claude/skills/costco
cp skills/costco/SKILL.md ~/.claude/skills/costco/SKILL.md
```

### Option 3: One-liner

```bash
git clone https://github.com/hughgramel/costco-claude-skill.git ~/repos/costco-claude-skill && ln -sf ~/repos/costco-claude-skill/skills/costco ~/.claude/skills/costco
```

## Usage

After installation, the skill is available in all Claude Code sessions:

```
# Direct invocation
/costco search coffee at location 115

# Or just ask naturally
> Find me the best deals at the nearest Costco Business Center to my zip 90210
```

## Uninstall

```bash
rm ~/.claude/skills/costco
```

## License

MIT
