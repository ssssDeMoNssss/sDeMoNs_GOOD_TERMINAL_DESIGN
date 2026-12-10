#!/usr/bin/env bash
# =============================================================================
#  sDeMoNs_GOOD_TERMINAL_DESIGN.sh
#  Версия: 3.1.0
#  Целевая система: Ubuntu 26.04.1 (совместимо с 24.04+)
#
#  Флаги:
#    --dry-run          Показать, что будет сделано, без изменений
#    --yes              Не задавать вопросов (принять все значения по умолчанию)
#    --minimal          Только Zsh + Oh My Zsh + базовое автодополнение
#    --no-tilix         Не устанавливать Tilix
#    --no-modern        Не устанавливать современные CLI-утилиты
#    --no-starship      Не устанавливать Starship
#    --with-atuin       Установить atuin (синхронизируемая история)
#    --fast-syntax      Использовать fast-syntax-highlighting
#    --zsh-autocomplete Использовать zsh-autocomplete
#    --fzf-tab          Использовать fzf-tab
#    --stow             Управлять dotfiles через GNU Stow
#    --force            Перезаписать ~/.zshrc
#    --uninstall        Частичный откат
#    --whiptail         Интерактивное меню whiptail (по умолчанию Y/n-вопросы)
#    --help             Справка
# =============================================================================

set -euo pipefail
IFS=$'\n\t'

# ---------- Константы ----------
SCRIPT_NAME="sDeMoNs_GOOD_TERMINAL_DESIGN"
SCRIPT_VERSION="3.1.0"
LOG_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/$SCRIPT_NAME"
LOG_FILE="$LOG_DIR/install.log"
ZSHRC="$HOME/.zshrc"
MARKER="# Managed by $SCRIPT_NAME"

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; BLUE='\033[0;34m'; NC='\033[0m'

# ---------- Флаги ----------
DRY_RUN=false; ASSUME_YES=false; MINIMAL=false; NO_TILIX=false; NO_MODERN=false
NO_STARSHIP=false; WITH_ATUIN=false; FAST_SYNTAX=false; USE_ZSH_AUTOCOMPLETE=false
USE_FZF_TAB=false; USE_STOW=false; FORCE_ZSHRC=false; UNINSTALL=false
WHIPTAIL_MENU=false; EXPLICIT_CONFIG=false; CHANGE_SHELL=true

# ---------- Трекинг установленного ----------
INSTALLED_PKGS=()
INSTALLED_PLUGINS=()
INSTALLED_CLI=()
CHANGES=()
OMZ_INSTALLED=false
ZSHRC_BACKUP=""
TILIX_THEME_CREATED=false
FONT_INSTALLED=false
STARSHIP_CFG_CREATED=false
SHELL_CHANGED=false

# ---------- Аргументы ----------
usage() { sed -n '2,27p' "$0" | sed 's/^# \{0,1\}//'; exit 0; }

while [[ $# -gt 0 ]]; do
    case "$1" in
        --dry-run)          DRY_RUN=true ;;
        --yes)              ASSUME_YES=true ;;
        --minimal)          MINIMAL=true; EXPLICIT_CONFIG=true ;;
        --no-tilix)         NO_TILIX=true; EXPLICIT_CONFIG=true ;;
        --no-modern)        NO_MODERN=true; EXPLICIT_CONFIG=true ;;
        --no-starship)      NO_STARSHIP=true; EXPLICIT_CONFIG=true ;;
        --with-atuin)       WITH_ATUIN=true; EXPLICIT_CONFIG=true ;;
        --fast-syntax)      FAST_SYNTAX=true; EXPLICIT_CONFIG=true ;;
        --zsh-autocomplete) USE_ZSH_AUTOCOMPLETE=true; EXPLICIT_CONFIG=true ;;
        --fzf-tab)          USE_FZF_TAB=true; EXPLICIT_CONFIG=true ;;
        --stow)             USE_STOW=true ;;
        --force)            FORCE_ZSHRC=true ;;
        --uninstall)        UNINSTALL=true ;;
        --whiptail)         WHIPTAIL_MENU=true ;;
        --help|-h)          usage ;;
        *) echo "Неизвестный флаг: $1" >&2; usage ;;
    esac
    shift
done

# ---------- Логирование ----------
mkdir -p "$LOG_DIR"
exec > >(tee -a "$LOG_FILE") 2>&1

log()   { echo -e "${GREEN}[+]${NC} $*"; }
warn()  { echo -e "${YELLOW}[!]${NC} $*"; }
error() { echo -e "${RED}[✗]${NC} $*" >&2; exit 1; }
dry()   { echo -e "${BLUE}[DRY-RUN]${NC} $*"; }

trap 'error "Ошибка в строке $LINENO: \"$BASH_COMMAND\" вернула код $?"' ERR

# ---------- Проверки ----------
[[ $EUID -eq 0 ]] && error "Не запускайте от root. Используйте обычного пользователя."
if [[ -f /etc/os-release ]]; then
    . /etc/os-release
    [[ "${ID:-}" != "ubuntu" ]] && warn "Обнаружена ${PRETTY_NAME:-неизвестно}, ожидалась Ubuntu."
fi

# ---------- Утилиты ----------
pkg_installed() { dpkg -s "$1" &>/dev/null; }
command_exists() { command -v "$1" &>/dev/null; }

apt_install() {
    local pkg="$1"
    if pkg_installed "$pkg"; then
        warn "Пакет $pkg уже установлен, пропускаем."
        return 0
    fi
    if $DRY_RUN; then dry "sudo apt install -y $pkg"; return 0; fi
    log "Установка $pkg..."
    sudo apt install -y "$pkg" || error "Не удалось установить $pkg"
    INSTALLED_PKGS+=("$pkg")
}

run_cmd() { if $DRY_RUN; then dry "$*"; else eval "$@"; fi; }

confirm() {
    local prompt="$1" default="${2:-Y}"
    if $ASSUME_YES; then [[ "$default" =~ ^[Yy]$ ]]; return $?; fi
    local hint="[Y/n]"; [[ "$default" =~ ^[Nn]$ ]] && hint="[y/N]"
    local answer; read -r -p "$prompt $hint " answer
    [[ -z "$answer" ]] && { [[ "$default" =~ ^[Yy]$ ]]; return $?; }
    [[ "$answer" =~ ^[Yy]$ ]]
}

# ---------- Интерактивный режим (Y/n) ----------
text_prompts() {
    echo ""
    echo -e "${BLUE}=== Интерактивная настройка $SCRIPT_NAME v$SCRIPT_VERSION ===${NC}"
    echo "Ответьте Y (да) или n (нет). Нажмите Enter для значения по умолчанию."
    echo ""
    confirm "Устанавливать Tilix (терминал) и тему Kali?"         && NO_TILIX=false || NO_TILIX=true
    confirm "Устанавливать современные CLI (zoxide, eza, bat, ripgrep, fzf, thefuck, tldr)?" \
        && NO_MODERN=false || NO_MODERN=true
    if ! $NO_MODERN; then
        confirm "Устанавливать Starship (современный промпт)?"   && NO_STARSHIP=false || NO_STARSHIP=true
    fi
    confirm "Устанавливать Atuin (синхронизируемая история)?" "N" && WITH_ATUIN=true
    confirm "Использовать fast-syntax-highlighting?" "N"          && FAST_SYNTAX=true
    if ! $NO_TILIX || ! $NO_MODERN; then
        confirm "Сменить оболочку по умолчанию на Zsh?"           && CHANGE_SHELL=true || CHANGE_SHELL=false
    fi
    echo ""
    echo "Движок автодополнения:"
    echo "  1) zsh-autosuggestions (стандарт, призрачный текст) — рекомендуется"
    echo "  2) zsh-autocomplete (as-you-type, может конфликтовать)"
    echo "  3) fzf-tab (нечёткий поиск по Tab)"
    local comp; read -r -p "Выбор [1]: " comp
    case "${comp:-1}" in
        2) USE_ZSH_AUTOCOMPLETE=true ;;
        3) USE_FZF_TAB=true ;;
    esac
    echo ""
}

# ---------- Интерактивный режим (whiptail) ----------
whiptail_menu() {
    local choices
    choices=$(whiptail --title "$SCRIPT_NAME v$SCRIPT_VERSION" \
        --checklist "Выберите компоненты:" 20 78 10 \
        "TILIX"    "Tilix + тема Kali"                     ON  \
        "MODERN"   "Современные CLI (zoxide, eza, bat, ...)" ON \
        "STARSHIP" "Промпт Starship"                       ON  \
        "ATUIN"    "Синхронизируемая история (atuin)"      OFF \
        "FASTSYN"  "Быстрая подсветка синтаксиса"          OFF \
        3>&1 1>&2 2>&3) || { warn "Отменено."; exit 0; }
    [[ "$choices" == *"TILIX"* ]]    || NO_TILIX=true
    [[ "$choices" == *"MODERN"* ]]   || NO_MODERN=true
    [[ "$choices" == *"STARSHIP"* ]] || NO_STARSHIP=true
    [[ "$choices" == *"ATUIN"* ]]    && WITH_ATUIN=true
    [[ "$choices" == *"FASTSYN"* ]]  && FAST_SYNTAX=true
}

if ! $ASSUME_YES && ! $DRY_RUN && ! $UNINSTALL && ! $EXPLICIT_CONFIG; then
    if $WHIPTAIL_MENU && command_exists whiptail; then
        whiptail_menu
    else
        $WHIPTAIL_MENU && warn "whiptail не найден, используем Y/n-вопросы."
        text_prompts
    fi
fi

# =============================================================================
#  UNINSTALL
# =============================================================================
if $UNINSTALL; then
    log "Режим частичного удаления..."
    warn "Пакеты (tilix, zsh, CLI) не удаляются автоматически — чтобы не сломать систему."

    if [[ -f "$ZSHRC" ]]; then
        local_bak=$(ls -t "${ZSHRC}.bak."* 2>/dev/null | head -n1 || true)
        if [[ -n "$local_bak" ]]; then
            run_cmd "cp \"$local_bak\" \"$ZSHRC\""
            log "Восстановлен ~/.zshrc из $local_bak"
        else
            warn "Резервная копия ~/.zshrc не найдена."
        fi
    fi
    [[ -d "$HOME/.oh-my-zsh" ]] && { run_cmd "rm -rf \"$HOME/.oh-my-zsh\""; log "Удалён ~/.oh-my-zsh"; }
    run_cmd "rm -f \"$HOME/.local/share/fonts/FiraCode\"* 2>/dev/null || true"
    run_cmd "fc-cache -f \"$HOME/.local/share/fonts\" >/dev/null 2>&1 || true"
    run_cmd "rm -f \"$HOME/.config/tilix/schemes/kali-dark.json\""
    $USE_STOW && run_cmd "rm -f \"$HOME/.zshrc\" \"$HOME/.config/tilix/schemes/kali-dark.json\""
    log "Частичное удаление завершено. Возврат Bash: chsh -s /bin/bash"
    exit 0
fi

# =============================================================================
#  ОСНОВНОЙ ПРОЦЕСС
# =============================================================================
log "Запуск $SCRIPT_NAME v$SCRIPT_VERSION"
log "Лог: $LOG_FILE"
$DRY_RUN && warn "DRY-RUN: реальные изменения не вносятся."

log "Обновление списка пакетов..."
run_cmd "sudo apt update -qq"

# Tilix
if ! $NO_TILIX; then
    log "Установка Tilix..."
    apt_install "tilix"
fi

# Zsh + база
log "Установка Zsh, Git, Curl, Wget, Fontconfig, Unzip..."
for p in zsh git curl wget fontconfig unzip; do apt_install "$p"; done

# Oh My Zsh
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    log "Установка Oh My Zsh..."
    if $DRY_RUN; then
        dry "RUNZSH=no CHSH=no sh -c \"\$(curl -fsSL .../install.sh)\""
    else
        RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" \
            || error "Ошибка установки Oh My Zsh."
        OMZ_INSTALLED=true
    fi
else
    warn "Oh My Zsh уже установлен."
fi

# Плагины Zsh
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
mkdir -p "$ZSH_CUSTOM/plugins"

install_zsh_plugin() {
    local name="$1" repo="$2" dest="$ZSH_CUSTOM/plugins/$1"
    if [[ -d "$dest" ]]; then warn "Плагин $name уже установлен."; return 0; fi
    log "Установка плагина: $name..."
    run_cmd "git clone --depth=1 \"$repo\" \"$dest\""
    INSTALLED_PLUGINS+=("$name")
}

install_zsh_plugin "zsh-autosuggestions" "https://github.com/zsh-users/zsh-autosuggestions.git"
install_zsh_plugin "zsh-completions"     "https://github.com/zsh-users/zsh-completions.git"
if $FAST_SYNTAX; then
    install_zsh_plugin "fast-syntax-highlighting" "https://github.com/zdharma-continuum/fast-syntax-highlighting.git"
else
    install_zsh_plugin "zsh-syntax-highlighting"  "https://github.com/zsh-users/zsh-syntax-highlighting.git"
fi
$USE_ZSH_AUTOCOMPLETE && install_zsh_plugin "zsh-autocomplete" "https://github.com/marlonrichert/zsh-autocomplete.git"
$USE_FZF_TAB          && install_zsh_plugin "fzf-tab"          "https://github.com/Aloxaf/fzf-tab.git"
$WITH_ATUIN           && apt_install "atuin"

# Шрифт
FONT_DIR="$HOME/.local/share/fonts"; mkdir -p "$FONT_DIR"
if ! fc-list 2>/dev/null | grep -qi "FiraCode Nerd Font"; then
    log "Загрузка FiraCode Nerd Font..."
    TMP_ZIP=$(mktemp)
    if $DRY_RUN; then
        dry "curl ... | unzip -d $FONT_DIR && fc-cache -f"
    elif curl -fsSL -o "$TMP_ZIP" "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/FiraCode.zip"; then
        unzip -qo "$TMP_ZIP" -d "$FONT_DIR" && rm -f "$TMP_ZIP"
        fc-cache -f "$FONT_DIR" >/dev/null 2>&1
        FONT_INSTALLED=true
        log "Шрифт установлен."
    else
        warn "Не удалось скачать шрифт."
    fi
else
    warn "FiraCode Nerd Font уже установлен."
fi

# Современные CLI
if ! $MINIMAL && ! $NO_MODERN; then
    log "Установка современных CLI-инструментов..."
    for p in zoxide eza bat ripgrep fzf thefuck tealdeer; do
        apt_install "$p" && INSTALLED_CLI+=("$p")
    done
    apt_install "fd-find" && INSTALLED_CLI+=("fd-find") || true
    if ! $NO_STARSHIP; then
        apt_install "starship" && INSTALLED_CLI+=("starship")
    fi
fi

# JSON-тема Tilix
if ! $NO_TILIX; then
    log "Создание JSON-темы Tilix (kali-dark)..."
    TILIX_SCHEMES_DIR="$HOME/.config/tilix/schemes"
    run_cmd "mkdir -p \"$TILIX_SCHEMES_DIR\""
    KALI_JSON="$TILIX_SCHEMES_DIR/kali-dark.json"
    if [[ ! -f "$KALI_JSON" ]] || $DRY_RUN; then
        if $DRY_RUN; then
            dry "Создание $KALI_JSON"
        else
            cat > "$KALI_JSON" <<'JSON'
{
  "name": "Kali Dark",
  "comment": "Kali-like dark theme for Tilix",
  "use-theme-colors": false,
  "foreground-color": "#00ff00",
  "background-color": "#000000",
  "cursor-color": "#00ff00",
  "cursor-foreground-color": "#000000",
  "bold-color-same-as-fg": true,
  "palette": ["#000000","#CC0000","#4D9A05","#C3A000","#3464A3","#754F7B","#05979A","#D3D6CF","#545652","#EF2828","#89E234","#FBE84F","#729ECF","#AC7EA8","#34E2E2","#EDEDEB"]
}
JSON
            TILIX_THEME_CREATED=true
            log "JSON-тема сохранена."
        fi
    else
        warn "JSON-тема уже существует."
    fi
    if command_exists gsettings; then
        log "Применение настроек Tilix через gsettings..."
        for cmd in \
            "theme-variant 'dark'" \
            "use-system-font false" \
            "font 'FiraCode Nerd Font 11'" \
            "use-theme-colors false" \
            "background-color '#000000'" \
            "foreground-color '#00ff00'" \
            "cursor-color '#00ff00'" \
            "cursor-foreground-color '#000000'" \
            "bold-color-same-as-fg true" \
            "background-transparency-percent 10"; do
            run_cmd "gsettings set com.gexperts.Tilix.Profile $cmd 2>/dev/null || true"
        done
    fi
fi

# Starship config
if ! $MINIMAL && ! $NO_MODERN && ! $NO_STARSHIP && command_exists starship; then
    STARSHIP_CFG="$HOME/.config/starship.toml"
    if [[ ! -f "$STARSHIP_CFG" ]] || $DRY_RUN; then
        run_cmd "mkdir -p \"$HOME/.config\""
        if $DRY_RUN; then
            dry "Создание $STARSHIP_CFG"
        else
            starship preset nerd-font-symbols -o "$STARSHIP_CFG" 2>/dev/null \
              || starship preset plain-text-symbols -o "$STARSHIP_CFG" 2>/dev/null \
              || echo '# Starship config' > "$STARSHIP_CFG"
            STARSHIP_CFG_CREATED=true
            log "Конфигурация Starship создана: $STARSHIP_CFG"
        fi
    else
        warn "Конфигурация Starship уже существует."
    fi
fi

# ~/.zshrc
log "Настройка ~/.zshrc..."
if [[ -f "$ZSHRC" ]] && grep -qF "$MARKER" "$ZSHRC" && ! $FORCE_ZSHRC; then
    warn "~/.zshrc уже управляется скриптом (используйте --force для перезаписи)."
elif $USE_STOW && [[ -d "$(pwd)/zsh" ]]; then
    log "Режим Stow: создание симлинка..."
    run_cmd "stow -v -t \"$HOME\" zsh"
else
    if [[ -f "$ZSHRC" ]]; then
        ZSHRC_BACKUP="${ZSHRC}.bak.$(date +%Y-%m-%d_%H-%M-%S)"
        run_cmd "cp \"$ZSHRC\" \"$ZSHRC_BACKUP\""
        log "Бэкап: $ZSHRC_BACKUP"
    fi
    if $FAST_SYNTAX; then
        SYNTAX_PLUGIN="fast-syntax-highlighting"
        SYNTAX_SOURCE='source "$ZSH_CUSTOM/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh"'
    else
        SYNTAX_PLUGIN="zsh-syntax-highlighting"
        SYNTAX_SOURCE='source "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"'
    fi
    PLUGINS="git zsh-autosuggestions zsh-completions $SYNTAX_PLUGIN"
    $WITH_ATUIN           && PLUGINS="$PLUGINS atuin"
    $USE_ZSH_AUTOCOMPLETE && PLUGINS="$PLUGINS zsh-autocomplete"
    $USE_FZF_TAB          && PLUGINS="$PLUGINS fzf-tab"

    MODERN_CLI=""
    if ! $MINIMAL && ! $NO_MODERN; then
        MODERN_CLI=$(cat <<'MODERN'
# ---------- Современные CLI ----------
eval "$(zoxide init zsh)"
alias ll='eza -lag --icons --group-directories-first'
alias la='eza -a --icons'
alias l='eza -CF --icons'
alias cat='batcat --paging=never'
alias grep='rg'
alias fd='fdfind'
eval "$(thefuck --alias)"
MODERN
)
    fi
    ATUIN_BLOCK=""; $WITH_ATUIN && ATUIN_BLOCK='eval "$(atuin init zsh)"'
    STARSHIP_BLOCK=""
    if ! $MINIMAL && ! $NO_MODERN && ! $NO_STARSHIP; then
        STARSHIP_BLOCK='eval "$(starship init zsh)"'
    fi

    if $DRY_RUN; then
        dry "Запись ~/.zshrc"
    else
        cat > "$ZSHRC" <<EOF
$MARKER
# Версия: $SCRIPT_VERSION
# =============================================================================

export ZSH="\$HOME/.oh-my-zsh"
plugins=(
$(for p in $PLUGINS; do echo "  $p"; done)
)
source "\$ZSH/oh-my-zsh.sh"

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#666666"
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
bindkey '^ ' autosuggest-accept
bindkey '^[[C' forward-char

$SYNTAX_SOURCE

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' verbose yes
autoload -Uz compinit && compinit

HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY
setopt autocd interactivecomments extendedglob no_beep

$MODERN_CLI
$ATUIN_BLOCK
$STARSHIP_BLOCK

if ! command -v starship &>/dev/null; then
    PROMPT='%F{green}%n@%m%f:%F{blue}%~%f$ '
fi

alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'
EOF
        log "~/.zshrc записан."
    fi
fi

# Смена оболочки
if $CHANGE_SHELL && [[ "$SHELL" != *"/zsh" ]]; then
    log "Смена оболочки по умолчанию на Zsh..."
    run_cmd "chsh -s \"$(command -v zsh)\"" && SHELL_CHANGED=true \
        || warn "Не удалось сменить оболочку. Выполните: chsh -s $(command -v zsh)"
elif [[ "$SHELL" == *"/zsh" ]]; then
    warn "Zsh уже используется по умолчанию."
fi

# Tilix по умолчанию
if ! $NO_TILIX && command_exists update-alternatives; then
    if update-alternatives --list x-terminal-emulator 2>/dev/null | grep -q tilix; then
        warn "Сделать Tilix терминалом по умолчанию:"
        echo "    sudo update-alternatives --set x-terminal-emulator /usr/bin/tilix"
    fi
fi

# =============================================================================
#  СВОДКА «ЧТО ИЗМЕНИЛОСЬ»
# =============================================================================
print_summary() {
    local n_pkgs=${#INSTALLED_PKGS[@]}
    local n_plugins=${#INSTALLED_PLUGINS[@]}
    local n_cli=${#INSTALLED_CLI[@]}

    echo ""
    echo -e "${GREEN}============================================================${NC}"
    echo -e "${GREEN} Установка и настройка завершены (v$SCRIPT_VERSION)${NC}"
    echo -e "${GREEN}============================================================${NC}"

    if $OMZ_INSTALLED || [[ $n_pkgs -gt 0 || $n_plugins -gt 0 || $n_cli -gt 0 ]]; then
        local line=" Установлено:"
        [[ $n_pkgs -gt 0 ]]    && line+=" $n_pkgs пакет(ов)"
        $OMZ_INSTALLED         && line+=", Oh My Zsh"
        [[ $n_plugins -gt 0 ]] && line+=", $n_plugins плагин(ов)"
        [[ $n_cli -gt 0 ]]     && line+=", $n_cli CLI-инструмент(ов)"
        echo -e "${BLUE}${line}${NC}"

        [[ $n_pkgs -gt 0 ]]    && echo "   Пакеты:   ${INSTALLED_PKGS[*]}"
        [[ $n_plugins -gt 0 ]] && echo "   Плагины:  ${INSTALLED_PLUGINS[*]}"
        [[ $n_cli -gt 0 ]]     && echo "   CLI:      ${INSTALLED_CLI[*]}"
        echo ""
    fi

    local has_changes=false
    $SHELL_CHANGED   && has_changes=true
    $FONT_INSTALLED  && has_changes=true
    $TILIX_THEME_CREATED && has_changes=true
    $STARSHIP_CFG_CREATED && has_changes=true
    [[ -n "$ZSHRC_BACKUP" ]] && has_changes=true

    if $has_changes; then
        echo -e "${BLUE} Изменения:${NC}"
        $SHELL_CHANGED        && echo "   • Оболочка по умолчанию изменена на Zsh"
        $FONT_INSTALLED       && echo "   • Установлен шрифт FiraCode Nerd Font"
        $TILIX_THEME_CREATED  && echo "   • Создана тема Tilix: ~/.config/tilix/schemes/kali-dark.json"
        $STARSHIP_CFG_CREATED && echo "   • Настроен Starship: ~/.config/starship.toml"
        if [[ -n "$ZSHRC_BACKUP" ]]; then
            echo "   • Записан ~/.zshrc (бэкап: $(basename "$ZSHRC_BACKUP"))"
        fi
        echo ""
    fi

    echo -e " Лог:        $LOG_FILE"
    echo -e " Конфиг:     $ZSHRC"
    echo ""
    echo -e "${GREEN}============================================================${NC}"
    echo -e " Для отката: ./$(basename "$0") --uninstall"
    echo -e "${GREEN}============================================================${NC}"
}

print_summary