#!/usr/bin/env bash
# Run inside this folder. Requires git and the GitHub CLI (gh), logged in with: gh auth login
set -e
REPO="dhannaura-website"
git init -b main
git add index.html CNAME
git commit -m "Dhannaura Wealth Solutions website"
gh repo create "$REPO" --public --source=. --push
# Turn on GitHub Pages from the main branch (root folder)
OWNER=$(gh api user --jq .login)
gh api -X POST "repos/$OWNER/$REPO/pages" -f "source[branch]=main" -f "source[path]=/" || true
gh api -X PUT "repos/$OWNER/$REPO/pages" -f cname="www.dhannaura.com" || true
echo "Done. Now add the DNS records, then enable HTTPS in Settings > Pages."
