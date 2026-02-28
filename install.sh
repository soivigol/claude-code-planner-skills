#!/bin/bash

# Claude Code Planner Skills — Installer
# Copies project-planner and improvement-planner to ~/.claude/skills/

set -e

SKILLS_DIR="$HOME/.claude/skills"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Create skills directory if it doesn't exist
mkdir -p "$SKILLS_DIR"

# Copy skills
cp -r "$SCRIPT_DIR/project-planner" "$SKILLS_DIR/"
cp -r "$SCRIPT_DIR/improvement-planner" "$SKILLS_DIR/"

echo "Installed successfully:"
echo "  - $SKILLS_DIR/project-planner"
echo "  - $SKILLS_DIR/improvement-planner"
echo ""
echo "Usage:"
echo "  Open Claude Code and type /project-planner or /improvement-planner"
