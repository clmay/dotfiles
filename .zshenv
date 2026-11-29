export CLICOLOR=1
export GOPATH=$HOME/.go
export HOMEBREW_BUNDLE_NO_LOCK=true
if [[ $(uname -n) == L4DHJ6NQ* ]]; then
	export HOMEBREW_BUNDLE_FILE=~/.config/homebrew/Brewfile.work
else
	export HOMEBREW_BUNDLE_FILE=~/.config/homebrew/Brewfile.personal
fi
export HOMEBREW_NO_ANALYTICS=1
export VISUAL="/usr/local/bin/code --wait"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
