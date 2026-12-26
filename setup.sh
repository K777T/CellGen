#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

# Auto-detect existing build dir (supports both ~/CellGen/callgen-build and ~/callgen-build)
if [ -d "$HOME/CellGen/callgen-build" ]; then
    BUILD_DIR="$HOME/CellGen/callgen-build"
elif [ -d "$HOME/callgen-build" ]; then
    BUILD_DIR="$HOME/callgen-build"
else
    BUILD_DIR="$HOME/callgen-build"
fi

BIN_PATH="$BUILD_DIR/callgen"
LAUNCHER_PATH="$HOME/callgen.sh"
REQ_PATH="$HOME/requirement.txt"
RESET_SCRIPT_PATH="$HOME/reset_call_ts.sh"
CALL_DATA_DIR="/data/data/com.termux/files/home/storage/downloads/Mis/Termux"

echo "[1/6] Updating Termux packages..."
pkg update -y
pkg upgrade -y

echo "[2/6] Requesting Termux storage permission..."
termux-setup-storage || true

echo "[3/6] Creating requirement.txt and reset_call_ts.sh..."
cat > "$REQ_PATH" << 'EOF'
# Termux CLI packages (install via pkg / apt)
termux-api
neofetch
fastfetch
golang
openssl-tool

# Manual / external requirements
# - Termux:API APK from F-Droid (required for termux-call-log)
# - Storage permission grant (via termux-setup-storage)
# - Compiled binary at callgen-build/callgen
# - Launcher script at ~/callgen.sh
# - Reset helper at ~/reset_call_ts.sh
EOF
chmod 644 "$REQ_PATH"

cat > "$RESET_SCRIPT_PATH" << EOF
#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
BASE="$CALL_DATA_DIR"

rm -f "\$BASE/.last_call_ts"
: > "\$BASE/time.log"

echo "Reset done: .last_call_ts removed, time.log truncated."
EOF
chmod 755 "$RESET_SCRIPT_PATH"

echo "[4/6] Installing required Termux packages..."
pkg install -y openssl-tool termux-api fastfetch golang

if ! pkg install -y neofetch 2>/dev/null; then
    echo "[!] neofetch repo mein nahi mila; fastfetch -> neofetch fallback bana rahe hain..."
    PREFIX_BIN="${PREFIX:-/data/data/com.termux/files/usr}/bin"
    if command -v fastfetch >/dev/null 2>&1 && [ ! -e "$PREFIX_BIN/neofetch" ]; then
        cat > "$PREFIX_BIN/neofetch" << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
exec fastfetch "$@"
EOF
        chmod 755 "$PREFIX_BIN/neofetch"
    fi
fi

if command -v go >/dev/null 2>&1; then
    go version
fi

echo "[5/6] Building/verifying binary and creating launcher..."
mkdir -p "$BUILD_DIR"

if [ ! -f "$BIN_PATH" ] && [ -f "$BUILD_DIR/main.go" ]; then
    (cd "$BUILD_DIR" && go build -o callgen .)
fi

if [ ! -f "$BIN_PATH" ]; then
    echo "[ERROR] Binary not found: $BIN_PATH"
    exit 1
fi

chmod 700 "$BIN_PATH"

cat > "$LAUNCHER_PATH" << EOF
#!/data/data/com.termux/files/usr/bin/bash
cd "$BUILD_DIR" || exit 1
exec env -u LD_PRELOAD env TZ=Asia/Kolkata ./callgen "\$@"
EOF
chmod 755 "$LAUNCHER_PATH"

echo "[6/6] Setup completed successfully!"
echo "  - requirement.txt : $REQ_PATH"
echo "  - reset script    : $RESET_SCRIPT_PATH"
echo "  - launcher        : $LAUNCHER_PATH"
echo "Reminder: Install Termux:API from F-Droid."
echo "Run: ~/callgen.sh"
