SSH_AGENT_ENV="${XDG_RUNTIME_DIR:-$HOME/.cache}/ssh-agent.env"

if [[ -z "${SSH_AUTH_SOCK:-}" ]]; then
  [[ -r "$SSH_AGENT_ENV" ]] && source "$SSH_AGENT_ENV" >/dev/null

  if [[ -z "${SSH_AGENT_PID:-}" || ! -S "${SSH_AUTH_SOCK:-}" ]] || \
      ! kill -0 "$SSH_AGENT_PID" 2>/dev/null; then
    mkdir -p "${SSH_AGENT_ENV:h}"
    ssh-agent -s | sed '/^echo /d' >| "$SSH_AGENT_ENV"
    chmod 600 "$SSH_AGENT_ENV"
    source "$SSH_AGENT_ENV" >/dev/null
  fi
fi

unset SSH_AGENT_ENV
