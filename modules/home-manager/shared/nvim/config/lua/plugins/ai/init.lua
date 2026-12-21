-- Talks to the ollama system service (services.ollama on 127.0.0.1:11434).
return {
  "nomnivore/ollama.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = { "Ollama", "OllamaModel" },
  keys = {
    { "<leader>oo", ":<c-u>lua require('ollama').prompt()<cr>", mode = { "n", "v" }, desc = "Ollama prompt" },
    { "<leader>oG", ":<c-u>lua require('ollama').prompt('Generate_Code')<cr>", mode = { "n", "v" }, desc = "Ollama generate code" },
  },
  opts = { url = "http://127.0.0.1:11434", serve = { on_start = false } },
}
