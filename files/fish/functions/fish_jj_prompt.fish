function fish_jj_prompt
  # jj root is also a fast, quiet check for whether this is a JJ workspace.
  if not jj root --quiet --ignore-working-copy &>/dev/null
    return 1
  end

  set -l cyan (set_color cyan)
  set -l normal (set_color normal)

  printf " %s[%s " $cyan $normal

  jj log --ignore-working-copy --no-pager --no-graph --color always -r @ -T '
      separate(" ",
        bookmarks.join(", "),
        coalesce(
          surround("\"", "\"",
            description.first_line().substr(0, 24)
          ),
          "(no desc set)",
        ),
        change_id.shortest(),
        commit_id.shortest(),
        if(empty, "(empty)"),
        if(conflict, "(conflicted)"),
        if(divergent, "(divergent)")
      )
  '
  printf " %s]%s" $cyan $normal
end