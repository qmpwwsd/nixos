{ config, inputs, ... }:

# Encrypted secrets (sops-nix): secrets/dws.yaml, readable only with the age
# key in ~/.config/sops/age/keys.txt (.sops.yaml lists the public key).
#   Edit:    sops secrets/dws.yaml
#   Declare: sops.secrets."github/token" = { };   -> decrypted at login to
#            config.sops.secrets."github/token".path (in $XDG_RUNTIME_DIR)
{
  imports = [ inputs.sops-nix.homeManagerModules.sops ];

  sops = {
    age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
    defaultSopsFile = ../../../../secrets/dws.yaml;
    # secrets = { };
  };
}
