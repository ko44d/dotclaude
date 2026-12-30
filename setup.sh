#!/bin/zsh

DOTCLAUDE_DIR="$(cd "$(dirname "$0")" && pwd)"

link() {
  local src="$DOTCLAUDE_DIR/$1"
  local dest="$HOME/$1"

  mkdir -p "$(dirname "$dest")"

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "already linked: $dest"
  elif [ -L "$dest" ]; then
    # dotfiles から移した環境では、古いリンクが別のリポジトリを指したまま残るため張り直す
    echo "relinking: $dest ($(readlink "$dest") -> $src)"
    ln -sfn "$src" "$dest"
  elif [ -e "$dest" ]; then
    echo "backing up: $dest -> $dest.bak"
    mv "$dest" "$dest.bak"
    ln -s "$src" "$dest"
    echo "linked: $dest"
  else
    ln -s "$src" "$dest"
    echo "linked: $dest"
  fi
}

link ".claude/CLAUDE.md"
link ".claude/rules/user-spec.md"
link ".claude/rules/development.md"
link ".claude/rules/go.md"
