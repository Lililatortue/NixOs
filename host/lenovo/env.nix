{ config, inputs, pkgs, ... }: let
    pkgNvim = import ../../modules/neovim/module.nix {inherit inputs pkgs; };
    pkgGhostty = import ../../modules/ghostty.nix {inherit inputs pkgs; };
    pkgStarship= import ../../modules/starship/module.nix {inherit inputs pkgs; };
in {

    environment.systemPackages = [
    # dev tools
    # ---------------
        pkgNvim.neovim-laptop 
        pkgGhostty
        pkgStarship
        pkgs.intellij-idea # sadly
        pkgs.git
 
    # misc tools
    # ---------------
        pkgs.wl-clipboard
        pkgs.net-tools
        pkgs.curl
        pkgs.jq

    # apps
    # ---------------
        pkgs.bitwarden-cli
        pkgs.discord
        pkgs.firefox 
        pkgs.libreoffice
        pkgs.zathura
        pkgs.anki-bin
        pkgs.ciscoPacketTracer9
        pkgs.bitwarden-cli
    ];

    programs.starship.enable=true;

    environment.variables = {
        EDITOR  = "nvim"; 
        BROWSER = "firefox"; 
    };
    

    # misc programs
    # ---------------
    programs.bash = {
        enable = true;
        shellAliases = {
            work    = "cd ~/Documents/dev/job/";
            project = "cd ~/Desktop/dev/";
            nixconf = "cd ~/NixOs/";
        };                      
    };

    programs.direnv = {
        enable = true;
        silent = true;
        nix-direnv.enable = true;
    };

    # misc services
    # ---------------
    services.tailscale = {
        enable = true;
        authKeyFile = config.sops.secrets.tailscale_auth_key.path;
    };

    services.openssh = {
        enable = true;
    };

}
