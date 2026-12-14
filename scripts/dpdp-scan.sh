#!/usr/bin/env bash
# Sitekraft.dev — Lightweight DPDP Act Codebase Pre-Scanner
# Usage: ./scripts/dpdp-scan.sh [target_dir]
# Zero dependencies (uses rg if available, falls back to grep). Read-only.

set -euo pipefail

TARGET="${1:-.}"

if [ ! -d "$TARGET" ]; then
  echo "Error: directory '$TARGET' not found." >&2
  exit 1
fi

search_files() {
  local pattern="$1"
  if command -v rg >/dev/null 2>&1; then
    rg -n -i --no-heading \
      -g '!node_modules' -g '!.git' -g '!.next' -g '!dist' -g '!build' -g '!vendor' \
      -g '!*.lock' -g '!*.tsbuildinfo' -g '!*.min.js' -g '!*.min.css' -g '!*.map' \
      "$pattern" "$TARGET" 2>/dev/null | head -n 25 || true
  else
    grep -rnE -i \
      --exclude-dir=node_modules --exclude-dir=.git --exclude-dir=.next \
      --exclude-dir=dist --exclude-dir=build --exclude-dir=vendor \
      --exclude='*.lock' --exclude='*.tsbuildinfo' --exclude='*.min.js' --exclude='*.min.css' --exclude='*.map' \
      "$pattern" "$TARGET" 2>/dev/null | head -n 25 || true
  fi
}

find_paths() {
  local name_pattern="$1"
  find "$TARGET" \
    \( -name node_modules -o -name .git -o -name .next -o -name dist -o -name build -o -name vendor \) -prune \
    -o -iname "$name_pattern" -print 2>/dev/null | head -n 25 || true
}

echo "=== Sitekraft.dev DPDP Codebase Pre-Scan: $TARGET ==="
echo ""

echo "[1/5] Privacy Policy Routes & Links:"
find_paths "*privacy*"
search_files "privacy[-_ ]?policy|/privacy"
echo ""

echo "[2/5] Consent Banner & Third-Party Trackers:"
search_files "cookie[-_ ]?banner|consent[-_ ]?banner|CookieConsent|useConsent"
search_files "googletagmanager|gtag\(|fbq\(|posthog|mixpanel|hotjar|clarity\.ms|plausible"
echo ""

echo "[3/5] Forms & Personal Data Inputs:"
search_files "<form|onSubmit=|react-hook-form|useActionState"
echo ""

echo "[4/5] Data Deletion / Erasure Routes:"
find_paths "*delete*"
search_files "delete[-_ ]?account|data[-_ ]?deletion|privacy[-_ ]?request|eraseData|deleteUser"
echo ""

echo "[5/5] Grievance Officer / Privacy Contact:"
search_files "grievance|data protection officer|nodal officer|grievance@|dpo@|privacy@"
echo ""

echo "=== Scan complete. Inspect matched files before reporting PASS/FAIL. ==="
echo "Verify your live website with the free DPDP checker: https://sitekraft.dev/dpdp"
