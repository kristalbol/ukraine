#!/bin/bash
# Initial GitHub setup for the Russia-Ukraine dashboards repo.
# Run this from inside the "ukraine (1)" folder on your Mac.
#
# Prerequisites:
#   - You have created an empty GitHub repo named "ukraine" under kristalbol
#     (see instructions in the chat for the GitHub UI steps).
#   - git is installed (xcode-select --install if not).
#
# Usage:
#   chmod +x setup-github.sh
#   ./setup-github.sh

set -e

cd "$(dirname "$0")"

# 1. Clean any partial git state from prior attempts
if [ -d .git ]; then
  echo "→ Removing partial .git from sandbox attempt..."
  rm -rf .git
fi

# 2. Initialize a fresh repo on main
echo "→ git init"
git init -b main

git config user.email "jvkasal@gmail.com"
git config user.name "Jan"

# 3. Optional: remove the flat ukraine_*.html duplicates so the repo only
#    contains the subfolder layout. Comment these out if you want to keep both.
echo "→ Removing flat-layout duplicates (subfolder layout is canonical)"
rm -f ukraine_game_theory.html ukraine_economic_impact.html ukraine_info_warfare.html ukraine_humanitarian.html

# 4. Stage + commit
echo "→ git add + commit"
git add -A
git commit -m "Day 1547 initial build · Russia-Ukraine intelligence dashboards"

# 5. Wire up the remote
echo "→ Adding remote origin"
git remote add origin git@github.com:kristalbol/ukraine.git
# If you use HTTPS instead of SSH, swap the line above for:
# git remote add origin https://github.com/kristalbol/ukraine.git

# 6. Push
echo "→ git push -u origin main"
git push -u origin main

echo ""
echo "✓ Done. Now enable GitHub Pages:"
echo "  1. Open https://github.com/kristalbol/ukraine/settings/pages"
echo "  2. Source: Deploy from a branch"
echo "  3. Branch: main / (root) → Save"
echo ""
echo "Site will be live at https://kristalbol.github.io/ukraine/ in ~1 minute."
