return {
  settings = {
    ["nil"] = {
      formatting = { command = { "nixfmt" } },
      nix = { flake = { autoArchive = true } }, -- fetch flake inputs without prompting
    },
  },
}
