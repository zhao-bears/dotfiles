# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export LC_ALL="en_SG.UTF-8"
export LANG="en_SG.UTF-8"
export LC_CTYPE="en_SG.UTF-8"

source ~/.bash_profile

OS=`uname -s`
# DIST=`lsb_release -sd`
# DIST=cat /etc/*-release | grep "Distributor ID:" | sed 's/Distributor ID://g' | sed 's/"//g'
DIST=$(grep 'PRETTY_NAME=' /etc/*-release)

plugins=(alias-finder
          asdf
          docker
          dotenv
          git
          zsh-autosuggestions
          zsh-completions
          zsh-syntax-highlighting
          )

if [[ "$OSTYPE" == "linux-gnu" ]]; then
  export ZSH="/home/zhao/.oh-my-zsh"
elif [[ "$OSTYPE" == "linux-android" ]]; then
  export ZSH="/data/data/com.termux/files/home/.oh-my-zsh"
fi

# change theme when ssh
if [[ -n "$SSH_CONNECTION" ]]; then
  ZSH_THEME="agnoster"
  # ZSH_THEME="powerlevel10k/powerlevel10k"
else
  ZSH_THEME="agnoster"
  # ZSH_THEME="powerlevel10k/powerlevel10k"
  # other settings
  # . "$HOME/.cargo/env"
  # eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)" # brew
  # eval "$(bw completion --shell zsh); compdef _bw bw;" # bitwarden zsh-completions
fi
# source ~/powerlevel10k/powerlevel10k.zsh-theme
# source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme # arch linux

source $ZSH/oh-my-zsh.sh
autoload -U compinit && compinit

# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


eval "$(zoxide init zsh --cmd j)"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"

# Starting Tailscale daemon automatically if not running...
# RUNNING=`ps aux | grep tailscaled | grep -v grep`
# if [ -z "$RUNNING" ]; then
#     sudo tailscaled > /dev/null 2>&1 &
#     disown
# fi

# # >>> conda initialize >>>
# # !! Contents within this block are managed by 'conda init' !!
# __conda_setup="$('/usr/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
# if [ $? -eq 0 ]; then
#     eval "$__conda_setup"
# else
#     if [ -f "/usr/etc/profile.d/conda.sh" ]; then
#         . "/usr/etc/profile.d/conda.sh"
#     else
#         export PATH="/usr/bin:$PATH"
#     fi
# fi
# unset __conda_setup
# # <<< conda initialize <<<

# pyenv
#
# export PYENV_ROOT="$HOME/.pyenv"
# eval "$(pyenv init -)"
# [[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"


# Display Pokemon-colorscripts
# Project page: https://gitlab.com/phoneybadger/pokemon-colorscripts#on-other-distros-and-macos
#pokemon-colorscripts --no-title -s -r #without fastfetch
#pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config-pokemon.jsonc --logo-type file-raw --logo-height 10 --logo-width 5 --logo -

# fastfetch. Will be disabled if above colorscript was chosen to install
fastfetch -c $HOME/.config/fastfetch/config-compact.jsonc

# Set-up FZF key bindings (CTRL R for fuzzy history finder)
source <(fzf --zsh)

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory

# Hermes Agent command
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac


# Added by Antigravity CLI installer
export PATH="/home/zhao/.local/bin:$PATH"
