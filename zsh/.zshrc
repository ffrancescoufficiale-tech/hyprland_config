# --- PATH ---
# Mettiamo questo in cima così tutti i programmi vedono i tuoi script
export PATH="$HOME/.local/bin:$PATH"
export XDG_MENU_PREFIX=arch- kbuildsycoca6
export EDITOR='nano'
# --- ALIAS ---
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias theme='wallset.sh'

# --- TOOLS ---
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

# --- WALLUST COLORS ---
# Carica i colori nel terminale ogni volta che lo apri
if [ -f "$HOME/.cache/wallust/sequences" ]; then
    cat "$HOME/.cache/wallust/sequences"
fi
# Dove salvare i comandi
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

# 1. Scrive il comando nel file non appena viene eseguito (non alla chiusura)
setopt INC_APPEND_HISTORY 

# 2. Quando cerchi nella cronologia, rileggi il file per vedere i nuovi comandi
setopt SHARE_HISTORY      

# 3. Non salvare duplicati (opzionale ma utile)
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

