function fish_vcs_prompt
  fish_jj_prompt $argv
  or fish_git_prompt $argv
#  or fish_hg_prompt $argv
#  or fish_fossil_prompt $argv
end