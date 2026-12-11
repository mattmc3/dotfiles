# shellcheck shell=bash source=/dev/null

# Zsh-style lazy functions. Files in fpath define a function of the same name,
# with an optional .bash/.sh extension.
declare -a fpath=("$BASH_HOME/functions")

##? Stub a function so its file is sourced on first call.
autoload() {
  local fn dir file
  for fn in "$@"; do
    for dir in "${fpath[@]}"; do
      for file in "$dir/$fn" "$dir/$fn.bash" "$dir/$fn.sh"; do
        [[ -r "$file" && -f "$file" ]] || continue
        eval "function $fn {
          unset -f $fn
          source ${file@Q} || return
          $fn \"\$@\"
        }"
        continue 3
      done
    done
    echo >&2 "autoload: function not found: $fn"
  done
}

##? Stub every function file in fpath, skipping names already defined.
autoload_all() {
  local dir file fn
  shopt -s nullglob
  for dir in "${fpath[@]}"; do
    [[ -d "$dir" ]] || continue
    for file in "$dir"/*; do
      [[ -f "$file" ]] || continue
      fn="${file##*/}"
      fn="${fn%.bash}"
      fn="${fn%.sh}"
      declare -F "$fn" >/dev/null || autoload "$fn"
    done
  done
  shopt -u nullglob
}

autoload_all
