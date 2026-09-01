fuck() {
  unfunction fuck
  eval "$(thefuck --alias)"
  eval 'fuck "$@"'
}
