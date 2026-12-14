{ pkgs, ... }: let

    pkgNvim = import ../../modules/neovim/module.nix;
    pkgStartship = import ../../modules/noctalia.nix;
    pkgPacketTracer = import ../../modules/packet_tracer;

in {

    environment.systemPackages = [
    # dev tools
    # ---------------
        pkgNvim.laptop
        pkgs.intellij-idea # sadly
        pkgs.git
        pkgs.ghostty
    
    # misc tools
    # ---------------
        pkgs.wl-clipboard
        pkgs.net-tools

    # misc
    # ---------------
        pkgs.libre-office
        pkgs.firefox 
        pkgs.libre-office
        pkgs.anki-bin
    ];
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
    };
}
