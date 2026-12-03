#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="deep-research"

echo "==> Cài đặt Deep Research Skill cho Gemini / Antigravity..."

# 1. Cài đặt vào ~/.agents/skills (Nơi lưu trữ skills gốc)
AGENTS_SKILLS_DIR="$HOME/.agents/skills"
mkdir -p "$AGENTS_SKILLS_DIR"
if [ -L "$AGENTS_SKILLS_DIR/$SKILL_NAME" ] || [ -d "$AGENTS_SKILLS_DIR/$SKILL_NAME" ]; then
    echo "  - Cập nhật liên kết tại $AGENTS_SKILLS_DIR/$SKILL_NAME"
    rm -rf "$AGENTS_SKILLS_DIR/$SKILL_NAME"
fi
ln -s "$SCRIPT_DIR" "$AGENTS_SKILLS_DIR/$SKILL_NAME"
echo "  ✓ Đã liên kết vào $AGENTS_SKILLS_DIR/$SKILL_NAME"

# 2. Cài đặt vào ~/.gemini/config/skills (Global config nếu không phải symlink)
GEMINI_SKILLS_DIR="$HOME/.gemini/config/skills"
if [ -d "$HOME/.gemini/config" ] && [ ! -L "$GEMINI_SKILLS_DIR" ]; then
    mkdir -p "$GEMINI_SKILLS_DIR"
    if [ -L "$GEMINI_SKILLS_DIR/$SKILL_NAME" ] || [ -d "$GEMINI_SKILLS_DIR/$SKILL_NAME" ]; then
        rm -rf "$GEMINI_SKILLS_DIR/$SKILL_NAME"
    fi
    ln -s "$SCRIPT_DIR" "$GEMINI_SKILLS_DIR/$SKILL_NAME"
    echo "  ✓ Đã liên kết vào $GEMINI_SKILLS_DIR/$SKILL_NAME"
fi

# 3. Cài đặt subagents vào ~/.agents/agents
AGENTS_DIR="$HOME/.agents/agents"
if [ -d "$SCRIPT_DIR/agents" ]; then
    mkdir -p "$AGENTS_DIR"
    for agent_file in "$SCRIPT_DIR"/agents/*.md; do
        [ -e "$agent_file" ] || continue
        agent_name="$(basename "$agent_file")"
        rm -f "$AGENTS_DIR/$agent_name"
        ln -s "$agent_file" "$AGENTS_DIR/$agent_name"
        echo "  ✓ Đã liên kết agent $agent_name vào $AGENTS_DIR/$agent_name"
    done
fi

echo "==> Hoàn tất! Bạn có thể sử dụng skill '/deep-research' ngay bây giờ."
