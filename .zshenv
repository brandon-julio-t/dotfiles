# User executables must also be available to non-interactive shells.
typeset -U path PATH
path=("$HOME/.local/bin" $path)
# gog (Gmail, Sheets) sign-ins; the values stay outside this repo.
[[ -r "$HOME/.config/gogcli/gateway.env" ]] && source "$HOME/.config/gogcli/gateway.env"
