{ username, ... }:

{
  # Needs its NixOS module for the polkit and setuid integration.
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = [ username ];
  };

  # Local LLM server on 127.0.0.1:11434 (CPU; see services.ollama.acceleration).
  services.ollama.enable = true;
}
