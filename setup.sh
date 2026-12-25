#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

BUILD_DIR="$HOME/CellGen/callgen-build"
BIN_PATH="$BUILD_DIR/callgen"
LAUNCHER_PATH="$HOME/callgen.sh"

echo "[1/5] Updating Termux packages..."
pkg update -y
pkg upgrade -y

echo "[2/5] Requesting Termux storage permission..."
termux-setup-storage || true

echo "[3/5] Installing required Termux packages..."
pkg install -y openssl-tool termux-api fastfetch golang

if command -v go >/dev/null 2>&1; then
    go version
fi

echo "[4/5] Applying binary permissions and creating launcher..."

if [ ! -f "$BIN_PATH" ]; then
    echo "[ERROR] Binary not found: $BIN_PATH"
    exit 1
fi

chmod 700 "$BIN_PATH"

cat > "$LAUNCHER_PATH" << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
cd "$HOME/CellGen/callgen-build" || exit 1
exec env -u LD_PRELOAD ./callgen "$@"
EOF

chmod 755 "$LAUNCHER_PATH"

echo "[5/5] Setup completed successfully!"
echo "Reminder: Install Termux:API from F-Droid."
echo "Run: ~/callgen.sh"
