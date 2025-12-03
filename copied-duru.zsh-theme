# Copied-Duru Theme for Oh-My-Zsh
# Inspirado en "Sexy" y "Duru" themes de oh-my-bash

# Configuración de colores para zsh
autoload -U colors && colors

# Definición de colores exactos del theme sexy de oh-my-bash
# GREEN = tput setaf 190
# PURPLE = tput setaf 141
# MAGENTA = bold red
# WHITE = bold silver
GREEN="%B%F{190}"
PURPLE="%B%F{141}"
MAGENTA="%B%F{red}"
WHITE="%B%F{white}"
RESET="%b%f"

# Función para obtener la rama de git
function git_prompt_info_custom() {
  local branch=$(git symbolic-ref --short HEAD 2>/dev/null)
  if [[ -n $branch ]]; then
    echo "$branch"
  fi
}

# Función para detectar entorno virtual de Python
function python_venv_prompt() {
  local venv_name=""
  if [[ -n $VIRTUAL_ENV ]]; then
    venv_name="${VIRTUAL_ENV##*/}"
  elif [[ -n $CONDA_DEFAULT_ENV ]]; then
    venv_name="$CONDA_DEFAULT_ENV"
  fi
  
  if [[ -n $venv_name ]]; then
    echo " ${MAGENTA}($venv_name)${RESET}"
  fi
}

# Función para el prefijo de git
function git_prefix() {
  if [[ -n $(git_prompt_info_custom) ]]; then
    echo " on "
  fi
}

# Construcción del prompt
PROMPT='${GREEN}#${RESET}$(python_venv_prompt) ${PURPLE}%n@${RESET}${WHITE}%m${RESET}${GREEN} %D{%H:%M:%S}>${RESET} ${PURPLE}<%~${RESET}${WHITE}$(git_prefix)${RESET}${MAGENTA}$(git_prompt_info_custom)${RESET}${PURPLE}>${RESET}
${GREEN}$ ${RESET}'

# Prompt de la derecha (opcional, puedes dejarlo vacío)
RPROMPT=''

# Configuración adicional para compatibilidad con terminales de 256 colores
if [[ $COLORTERM == gnome-* && $TERM == xterm ]] && infocmp gnome-256color &>/dev/null 2>&1; then
  export TERM=gnome-256color
elif [[ $TERM != dumb ]] && infocmp xterm-256color &>/dev/null 2>&1; then
  export TERM=xterm-256color
fi
