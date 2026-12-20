bindkey '^?' backward-delete-char
bindkey '^[[3~' delete-char
bindkey '^[[5C' end-of-line
bindkey '^[[5D' beginning-of-line
bindkey '^[^[[C' forward-word
bindkey '^[^[[D' backward-word

autoload -U up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
