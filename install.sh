#!/bin/bash

echo ""
echo "Installing AI Builders Free Skills by @tenfoldmarc..."
echo ""

SKILLS_DIR="$HOME/.claude/commands"

# Create directory if it doesn't exist
mkdir -p "$SKILLS_DIR"

# Get the directory this script is running from
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Install skills
cp "$SCRIPT_DIR/skills/script.md" "$SKILLS_DIR/script.md"
cp "$SCRIPT_DIR/skills/viral.md" "$SKILLS_DIR/viral.md"
cp "$SCRIPT_DIR/skills/repurpose.md" "$SKILLS_DIR/repurpose.md"
cp "$SCRIPT_DIR/skills/copy.md" "$SKILLS_DIR/copy.md"
cp "$SCRIPT_DIR/skills/scraper.md" "$SKILLS_DIR/scraper.md"

echo "✓ /script     — Content Script Generator"
echo "✓ /viral      — 10 Viral Video Ideas"
echo "✓ /repurpose  — Content Repurposing Engine"
echo "✓ /copy       — Direct-Response Copywriter"
echo "✓ /scraper    — Lead Discovery Pipeline"
echo ""
echo "5 skills installed. Open Claude Code and run any skill with its slash command."
echo ""
echo "Get the full system → https://skool.com/ten-fold"
echo ""
