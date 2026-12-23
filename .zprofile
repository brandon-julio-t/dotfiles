# mise tools first, followed by binaries from mise's native bottle backend.
export PATH="$HOME/.local/share/mise/shims:/opt/homebrew/bin:$PATH"

# Codex CLI bundled with the ChatGPT desktop app.
export PATH="/Applications/ChatGPT.app/Contents/Resources/codex-cli/CodexCLI.app/Contents/MacOS:$PATH"

# >>> Codex installer >>>
export PATH="/Users/bjt/.local/bin:$PATH"
# <<< Codex installer <<<

# OpenCode CLI for non-interactive login shells
if [[ ! -o interactive && -x "$HOME/.opencode/bin/opencode" ]]; then
  export PATH="$HOME/.opencode/bin:$PATH"
fi
