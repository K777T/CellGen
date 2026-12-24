#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

BUILD_DIR="$HOME/callgen-build"
BIN_PATH="$BUILD_DIR/callgen"
LAUNCHER_PATH="$HOME/callgen.sh"

echo "[1/5] Updating Termux packages..."
pkg update -y && pkg upgrade -y

echo "[2/5] Requesting Termux storage permission..."
termux-setup-storage || true

echo "[3/5] Installing required Termux packages..."
pkg install -y termux-api fastfetch golang

if command -v go >/dev/null 2>&1; then
  go version
fi

echo "[4/5] Applying permissions to callgen binary and launcher..."
mkdir -p "$BUILD_DIR"

if [ -f "$BIN_PATH" ]; then
  chmod 700 "$BIN_PATH"
  echo "Permissions 700 set on $BIN_PATH"
else
  echo "[!] Warning: $BIN_PATH not found yet. Place the compiled binary there and re-run setup.sh."
fi

cat << 'EOF' > "$LAUNCHER_PATH"
#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/callgen-build || exit 1
exec env -u LD_PRELOAD ./callgen "$@"
EOF

chmod 755 "$LAUNCHER_PATH"
chmod +x "$LAUNCHER_PATH"

echo "[5/5] Reminder: Install Termux:API from F-Droid for termux-call-log."
echo "Setup complete. Run: ~/callgen.sh"
