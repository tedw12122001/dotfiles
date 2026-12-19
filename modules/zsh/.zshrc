export EDITOR="nvim"
export FZF_DEFAULT_OPTS="--style full"
export FZF_CTRL_T_OPTS="--preview 'bat -n --color=always {}'"
export FZF_DEFAULT_COMMAND="fd . $HOME"

alias de="trans de:"
alias nixrb="sudo nixos-rebuild switch --flake ~/dotfiles"
alias wn="tmux new-session -d -s whitenoise 'whitenoise --volume 10'"
alias plat="nvim ~/Documents/TeX/Platitudes/Platitudes.tex"
alias nocupdate="rm .local/state/noctalia/settings.toml"
alias zshreload="source ~/dotfiles/modules/zsh/.zshrc"

# Loading Functions
fpath=(~/dotfiles/modules/zsh/functions $fpath)
autoload -Uz ${fpath[1]}/*(:t)

# Enable fzf
if [ -n "${commands[fzf-share]}" ]; then
  source "$(fzf-share)/key-bindings.zsh"
  source "$(fzf-share)/completion.zsh"
fi

PROMPT='%/: '

