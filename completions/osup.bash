# Bash completion for osup

_osup() {
    local cur="${COMP_WORDS[COMP_CWORD]}"
    local opts="-y --yes --non-interactive -d --dry-run --hold --no-zypper --no-gearlever --no-appimage-installer --no-flatpak -h --help -v --version"

    if [[ "$cur" == -* ]]; then
        mapfile -t COMPREPLY < <(compgen -W "$opts" -- "$cur")
    fi
}

complete -F _osup osup
