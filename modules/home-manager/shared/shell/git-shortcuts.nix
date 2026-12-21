# Git shortcuts: aliases in zsh, abbreviations in fish (they expand as you type).
# forgit adds the interactive ones (fzf): ga add, gd diff, glo log, gco checkout,
# gcb branch, gcf file, gss stash, grb rebase, gbl blame, ...
{
  g = "git";
  gs = "git status -sb";
  gaa = "git add --all";
  gc = "git commit";
  gcm = "git commit -m";
  gca = "git commit --amend";
  gsw = "git switch";
  gb = "git branch";
  gds = "git diff --staged";
  gl = "git pull";
  gp = "git push";
  glog = "git log --oneline --graph --decorate -20";
}
