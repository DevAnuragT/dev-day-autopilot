#!/usr/bin/env bash
# ==============================================================================
# Setup Test Downloads - Creates a realistic messy ~/Downloads folder for demo
# Run this before recording the demo video to simulate the "before" state.
# Usage: chmod +x setup-test-downloads.sh && ./setup-test-downloads.sh
# ==============================================================================

set -euo pipefail

DOWNLOADS="$HOME/Downloads"
echo "🗑️  Populating $DOWNLOADS with test files..."

# --- Documents (PDFs, docs, text) ---
echo "%PDF-1.4 fake pdf content for demo" > "$DOWNLOADS/final_report_v3_FINAL(1).pdf"
echo "%PDF-1.4 quarterly review" > "$DOWNLOADS/Q1-2026-Review-Draft.pdf"
echo "%PDF-1.4 invoice" > "$DOWNLOADS/invoice_feb2026_acme_corp.pdf"
echo "meeting notes from standup" > "$DOWNLOADS/meeting-notes-feb14.txt"
echo "name,email,role" > "$DOWNLOADS/team-contacts-export.csv"
cat <<'EOF' > "$DOWNLOADS/TODO-urgent.md"
# Urgent TODOs
- Fix login bug
- Review PR #42
- Update deployment docs
EOF

# --- Images (screenshots, photos) ---
# Create minimal valid-ish files (just need the names to look real)
printf '\x89PNG\r\n\x1a\n' > "$DOWNLOADS/Screenshot 2026-02-10 at 3.45.12 PM.png"
printf '\x89PNG\r\n\x1a\n' > "$DOWNLOADS/Screenshot 2026-02-14 at 11.22.05 AM.png"
printf '\xFF\xD8\xFF' > "$DOWNLOADS/IMG_20260215_coffee.jpg"
printf '\x89PNG\r\n\x1a\n' > "$DOWNLOADS/ui-mockup-v2-final-FINAL.png"
echo '<svg></svg>' > "$DOWNLOADS/logo-dark-mode.svg"

# --- Code / Archives ---
# Create small zip-like files (just headers for realism)
printf 'PK\x03\x04' > "$DOWNLOADS/project-starter-kit.zip"
printf '\x1f\x8b' > "$DOWNLOADS/node-v20.11.0-linux-x64.tar.gz"
echo '{"name": "test", "version": "1.0.0"}' > "$DOWNLOADS/package.json"
echo 'console.log("hello world")' > "$DOWNLOADS/scratch-test.js"

# --- Installers ---
echo "fake deb package" > "$DOWNLOADS/slack-desktop-4.36.140-amd64.deb"
echo "fake appimage" > "$DOWNLOADS/Obsidian-1.5.8.AppImage"

# --- Videos ---
printf '\x00\x00\x00\x1cftyp' > "$DOWNLOADS/screen-recording-2026-02-12.mp4"

# --- Old files (>30 days old, should get archived) ---
echo "old design spec" > "$DOWNLOADS/design-spec-january.pdf"
touch -d "2026-01-05" "$DOWNLOADS/design-spec-january.pdf"

echo "old data dump" > "$DOWNLOADS/db-export-jan8.csv"
touch -d "2026-01-08" "$DOWNLOADS/db-export-jan8.csv"

echo "ancient screenshot" > "$DOWNLOADS/Screenshot 2025-12-20 at 9.00.00 AM.png"
touch -d "2025-12-20" "$DOWNLOADS/Screenshot 2025-12-20 at 9.00.00 AM.png"

# --- Summary ---
FILE_COUNT=$(find "$DOWNLOADS" -maxdepth 1 -type f | wc -l)
echo ""
echo "✅ Done! Created test files in $DOWNLOADS"
echo "📂 Total files in Downloads: $FILE_COUNT"
echo ""
echo "File breakdown:"
echo "  📄 Documents:  6 (pdf, txt, csv, md)"
echo "  🖼️  Images:     5 (png, jpg, svg)"
echo "  💻 Code:       4 (zip, tar.gz, json, js)"
echo "  📦 Installers: 2 (deb, AppImage)"
echo "  🎬 Videos:     1 (mp4)"
echo "  🗄️  Old files:  3 (will be archived)"
echo ""
echo "Ready for demo! Open ~/Downloads to see the chaos 💥"
