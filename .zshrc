for rc in $HOME/.zshrc.d/**/*.zsh; do
  source $rc
done

HISTFILE=${XDG_DATA_HOME:-$HOME}/.zhistory
export HISTSIZE=50000
export SAVEHIST=50000
setopt EXTENDED_HISTORY          # Record timestamps and command durations
setopt SHARE_HISTORY             # Share history across all open terminal tabs/windows
setopt HIST_EXPIRE_DUPS_FIRST    # Trim duplicates first when hitting HISTSIZE
setopt HIST_IGNORE_DUPS          # Don't record an entry that was just recorded
setopt HIST_IGNORE_ALL_DUPS      # Delete old duplicate entries when a new one is added
setopt HIST_FIND_NO_DUPS         # Skip duplicates when searching history
setopt HIST_IGNORE_SPACE         # Prefix a command with a space to keep it out of history
setopt HIST_REDUCE_BLANKS        # Strip superfluous blanks from commands
setopt HIST_VERIFY               # Expand history (e.g., !!) into the prompt before executing

# Up/Down arrows search history matching what you've already typed
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search

#bindkey '^[[A' history-search-backward
#bindkey '^[[B' history-search-forward

autoload -Uz compinit; compinit
# Completion sees hidden files
_comp_options+=(globdots)
# Use arrow keys to navigate options in the completion menu
zstyle ':completion:*' menu select

_source_plugin() {
  local name=$1
  for base in /usr/share/zsh/plugins /opt/homebrew/share /usr/local/share; do
    if [[ -r "$base/$name/$name.zsh" ]]; then
      source "$base/$name/$name.zsh"
      return 0
    fi
  done
}

_source_plugin zsh-autosuggestions
# _source_plugin zsh-syntax-highlighting

eval "$(fzf --zsh)"

alias dots='/usr/bin/git --git-dir=$HOME/.dots/ --work-tree=$HOME'
alias vim=nvim
