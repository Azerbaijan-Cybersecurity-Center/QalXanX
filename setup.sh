#!/usr/bin/env bash
set -euo pipefail

PROJECT_NAME="QalxanX"
INSTALL_ROOT="/opt/qalxanx"
BIN_LINK="/bin/qalxanx"
REPO_ROOT="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

if command -v tput >/dev/null 2>&1 && [[ "$(tput colors)" -ge 8 ]]; then
    BOLD="$(tput bold)"
    GREEN="$(tput setaf 2)"
    BLUE="$(tput setaf 6)"
    YELLOW="$(tput setaf 3)"
    RED="$(tput setaf 1)"
    RESET="$(tput sgr0)"
else
    BOLD=""
    GREEN=""
    BLUE=""
    YELLOW=""
    RED=""
    RESET=""
fi

log_info() {
    printf "%s[INFO]%s %s\n" "$BLUE" "$RESET" "$1"
}

log_success() {
    printf "%s[SUCCESS]%s %s\n" "$GREEN" "$RESET" "$1"
}

log_warn() {
    printf "%s[WARNING]%s %s\n" "$YELLOW" "$RESET" "$1"
}

log_error() {
    printf "%s[ERROR]%s %s\n" "$RED" "$RESET" "$1"
    exit 1
}

if [[ $EUID -ne 0 ]]; then
    log_error "Zəhmət olmasa setup.sh skriptini sudo ilə və ya root istifadəçisi kimi işə salın. | Please run setup.sh with sudo or as root."
fi

if ! command -v python3 >/dev/null 2>&1; then
    log_error "python3 tapılmadı. Əvvəlcə Python 3 quraşdırın. | python3 not found; install Python 3 first."
fi

log_info "Quraşdırma kataloqu hazırlanır: ${INSTALL_ROOT} | Preparing installation directory at ${INSTALL_ROOT}"
mkdir -p "$INSTALL_ROOT"

if command -v rsync >/dev/null 2>&1; then
    log_info "Proyekt faylları ${INSTALL_ROOT} ünvanına sinxronlaşdırılır | Syncing project files to ${INSTALL_ROOT}"
    rsync -a --delete \
        --exclude ".git" \
        --exclude ".venv" \
        --exclude "__pycache__" \
        --exclude ".pytest_cache" \
        --exclude "*.pyc" \
        "$REPO_ROOT/" "$INSTALL_ROOT/"
else
    log_warn "rsync yoxdur, əvəzinə cp -a istifadə olunur (bir qədər yavaşdır) | rsync not available; falling back to cp -a (slightly slower)"
    rm -rf "${INSTALL_ROOT:?}/"*
    cp -a "$REPO_ROOT/." "$INSTALL_ROOT/"
    rm -rf "$INSTALL_ROOT/.git" "$INSTALL_ROOT/__pycache__" "$INSTALL_ROOT/.pytest_cache" "$INSTALL_ROOT/.venv"
fi

chmod +x "$INSTALL_ROOT/.qalxanx" "$INSTALL_ROOT/qalxanx"

if [[ ! -d "$INSTALL_ROOT/.venv" ]]; then
    log_info "Virtual mühit yaradılır (.venv) | Creating dedicated virtual environment (.venv)"
    python3 -m venv "$INSTALL_ROOT/.venv"
fi

log_info "Python asılılıqları quraşdırılır | Installing Python dependencies"
"$INSTALL_ROOT/.venv/bin/python" -m pip install --upgrade pip
"$INSTALL_ROOT/.venv/bin/python" -m pip install --upgrade -r "$INSTALL_ROOT/requirements.txt"
touch "$INSTALL_ROOT/.venv/.qalxanx_bootstrapped"

log_info "İcra faylı /bin qovluğuna link edilir | Linking executable into /bin"
ln -sfn "$INSTALL_ROOT/.qalxanx" "$BIN_LINK"

log_success "${PROJECT_NAME} hazırdır! İstənilən yerdən 'qalxanx example.com' əmri ilə işə salın. | ${PROJECT_NAME} is ready! Launch it anywhere with 'qalxanx example.com'."
