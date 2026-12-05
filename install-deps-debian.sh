#!/usr/bin/env bash
# Install everything the AstroNvim config in nvim/ needs, on Debian trixie (13).
# Run as root:
#   sudo ./install-deps-debian.sh
#
# Safe to re-run. Options (environment variables):
#   UPDATE=1        reinstall Neovim and the tree-sitter CLI at their latest releases
#   NO_FONT=1       skip installing the JetBrainsMono Nerd Font (e.g. on a headless server;
#                   the font only matters on the machine running your terminal)
#
# Then, as your normal user: ./install.sh   (symlinks the config into ~/.config/nvim)
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
    echo "This script must run as root: sudo $0" >&2
    exit 1
fi

if ! grep -q '^ID=debian' /etc/os-release; then
    echo "warning: this script targets Debian; continuing anyway" >&2
elif ! grep -q 'VERSION_CODENAME=trixie' /etc/os-release; then
    echo "warning: written for Debian trixie; your release may have different package versions" >&2
fi

export DEBIAN_FRONTEND=noninteractive
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

ARCH=$(dpkg --print-architecture)
case "$ARCH" in
    amd64) NVIM_ARCH=x86_64; TS_ARCH=x64;   LG_ARCH=x86_64 ;;
    arm64) NVIM_ARCH=arm64;  TS_ARCH=arm64; LG_ARCH=arm64 ;;
    *) echo "unsupported architecture: $ARCH" >&2; exit 1 ;;
esac

# Print the browser_download_url of the latest GitHub release asset matching a regex.
gh_latest_asset(){
    local repo=$1 pattern=$2
    curl -fsSL "https://api.github.com/repos/$repo/releases/latest" |
        grep -o '"browser_download_url": *"[^"]*"' | cut -d'"' -f4 | grep -E "$pattern" | head -n1
}

# ── apt packages ───────────────────────────────────────────────────────────
echo "==> apt packages"
apt-get update
PKGS=(
    ca-certificates curl wget git unzip tar gzip xz-utils fontconfig
    build-essential                    # C compiler + make: treesitter parsers, some mason tools
    cmake                              # cpp pack (cmake-tools) + ctest for neotest-ctest
    ripgrep fd-find                    # pickers: live grep / find files
    xdg-utils                          # gx: open file/URL with system opener
    xclip wl-clipboard                 # system clipboard on X11 / Wayland
    python3 python3-pip python3-venv   # python pack (mason installs python tools in venvs)
    python3-pytest                     # neotest-python
    nodejs npm                         # typescript pack LSPs, markdown-preview, node REPL
    golang-go                          # go pack: gopls & friends are built with go
    gdu                                # disk usage TUI (<Leader>tu)
)
apt-get install -y --no-install-recommends "${PKGS[@]}"

# Debian names fd's binary `fdfind`; plugins look for `fd`.
if ! command -v fd >/dev/null && command -v fdfind >/dev/null; then
    ln -sf "$(command -v fdfind)" /usr/local/bin/fd
fi

# lazygit (<Leader>gg): apt if available, otherwise the upstream release.
if ! command -v lazygit >/dev/null; then
    echo "==> lazygit"
    if ! apt-get install -y lazygit; then
        url=$(gh_latest_asset jesseduffield/lazygit "_Linux_${LG_ARCH}\.tar\.gz$")
        curl -fsSL "$url" -o "$TMP/lazygit.tar.gz"
        tar -xzf "$TMP/lazygit.tar.gz" -C "$TMP" lazygit
        install -m 0755 "$TMP/lazygit" /usr/local/bin/lazygit
    fi
fi

# bottom / btm (system monitor TUI, <Leader>tt): not packaged in Debian; upstream .deb.
if ! command -v btm >/dev/null; then
    echo "==> bottom"
    url=$(gh_latest_asset ClementTsang/bottom "/bottom_[0-9.]+(-[0-9]+)?_${ARCH}\.deb$")
    curl -fsSL "$url" -o "$TMP/bottom.deb"
    apt-get install -y "$TMP/bottom.deb"
fi

# ── Neovim ─────────────────────────────────────────────────────────────────
# AstroNvim needs Neovim >= 0.11; trixie ships 0.10.x, so install the upstream
# release to /opt/nvim and link it into /usr/local/bin (ahead of /usr/bin on PATH).
nvim_ok(){
    [ -x /usr/local/bin/nvim ] &&
        /usr/local/bin/nvim --headless -c 'if has("nvim-0.11") | qa | else | cq | endif' >/dev/null 2>&1
}
if [ "${UPDATE:-0}" = 1 ] || ! nvim_ok; then
    echo "==> neovim (latest stable)"
    curl -fsSL "https://github.com/neovim/neovim/releases/latest/download/nvim-linux-${NVIM_ARCH}.tar.gz" \
        -o "$TMP/nvim.tar.gz"
    rm -rf /opt/nvim
    mkdir -p /opt/nvim
    tar -xzf "$TMP/nvim.tar.gz" -C /opt/nvim --strip-components=1
    ln -sf /opt/nvim/bin/nvim /usr/local/bin/nvim
fi
if dpkg -s neovim >/dev/null 2>&1; then
    echo "note: Debian's old 'neovim' package is also installed; /usr/local/bin/nvim takes precedence." \
         "Remove it with 'apt remove neovim' if you like."
fi

# ── tree-sitter CLI ────────────────────────────────────────────────────────
# Newer nvim-treesitter compiles parsers with the tree-sitter CLI and needs a
# recent one, newer than Debian's package.
if [ "${UPDATE:-0}" = 1 ] || [ ! -x /usr/local/bin/tree-sitter ]; then
    echo "==> tree-sitter CLI (latest)"
    curl -fsSL "https://github.com/tree-sitter/tree-sitter/releases/latest/download/tree-sitter-linux-${TS_ARCH}.gz" \
        -o "$TMP/tree-sitter.gz"
    gunzip -f "$TMP/tree-sitter.gz"
    install -m 0755 "$TMP/tree-sitter" /usr/local/bin/tree-sitter
fi

# ── Nerd Font (icons) ──────────────────────────────────────────────────────
if [ "${NO_FONT:-0}" != 1 ] && ! fc-list : family | grep -i 'JetBrainsMono Nerd' >/dev/null; then
    echo "==> JetBrainsMono Nerd Font"
    curl -fsSL "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz" \
        -o "$TMP/font.tar.xz"
    mkdir -p /usr/local/share/fonts/JetBrainsMonoNerd
    tar -xJf "$TMP/font.tar.xz" -C /usr/local/share/fonts/JetBrainsMonoNerd
    fc-cache -f >/dev/null
fi

echo
echo "Done. $(/usr/local/bin/nvim --version | head -n1)"
echo "Next, as your normal user (not root):"
echo "  ./install.sh                 # link the config into ~/.config/nvim"
echo "  nvim                         # first start installs plugins, LSPs, parsers"
echo "  :checkhealth astronvim       # confirm everything is found"
echo "Set your terminal's font to 'JetBrainsMono Nerd Font' for icons."
