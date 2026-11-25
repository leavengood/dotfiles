# Hydro prompt config
set -l triple (printf "%s❱%s❱%s❱%s" (set_color red) (set_color yellow) (set_color green) (set_color normal))
set -g hydro_symbol_prompt $triple
set -g hydro_color_pwd yellow
set -g hydro_color_git brcyan
# set -g hydro_color_duration red

set -g fish_prompt_pwd_dir_length 10

## JJ Abbreviations
abbr jb "jj bookmark"
abbr jba "jj bookmark advance"
abbr jc "jj commit"
abbr jd "jj describe"
abbr je "jj edit"
abbr jf "jj git fetch"
abbr jla "jj log -r .."
abbr jn "jj new"
abbr jp "jj git push"
abbr jr "jj rebase"
abbr js "jj show"
abbr jsq "jj squash -k"
abbr jst "jj status"

alias ... "cd ../.."
alias .... "cd ../../.."

# TODO: Consider private.fish file like on work MacBook
