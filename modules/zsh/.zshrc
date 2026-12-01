export EDITOR="nvim"
export MANPAGER="nvim -c 'runtime ftplugin/man.lua' +Man!'"
export PATH="$HOME/.emacs.d/bin:$PATH"

alias de="trans de:"
alias nixrb="sudo nixos-rebuild switch --flake ~/dotfiles"
alias wn="tmux new-session -d -s whitenoise 'whitenoise --volume 10'"
alias refreshusb="find Documents/Lessons -iname '*.pdf' -exec cp -n {} /run/media/ted/0067-EDB6/ \\;"
alias plat="nvim ~/Documents/TeX/Platitudes/Platitudes.tex"
alias nocupdate="rm .local/state/noctalia/settings.toml"
alias doomsync="cd .doom.d && doom sync"

newbeamer() {
    mkdir "$1" && cd "$1" && mkdir Images && cp ~/Documents/TeX/Defaults/Beamer.tex "$1".tex && nvim "$1".tex
}

newdoc() {
    mkdir "$1" && 
    cp ~/Documents/TeX/Defaults/Doc.tex ./"$1"/"$1".tex && 
    nvim ./"$1"/"$1".tex
}

# Enable fzf
if [ -n "${commands[fzf-share]}" ]; then
  source "$(fzf-share)/key-bindings.zsh"
  source "$(fzf-share)/completion.zsh"
fi
export PATH="/home/ted/.local/bin:$PATH"

PROMPT='%/: '

