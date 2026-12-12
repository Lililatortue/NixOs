{ config, pkgs, ... }: {
      
    virtualisation.vmVariant = {
      virtualisation.qemu.options = [
        "-device virtio-vga-gl"
        "-display gtk,gl=on"
      ];
    };

    # tools
    # ---------------
    environment.systemPackages = [
        pkgs.wl-clipboard
        pkgs.intellij-idea # sadly
        pkgs.git
        pkgs.kitty
        pkgs.firefox

        config.wrappers.neovim.wrapper
        config.wrappers.neovim
    ];

    environment.variables.EDITOR = "nvim";


    # desktop gui
    # ---------------
    programs.niri.enable = true;
    environment.etc."niri/config.kdl".source = ./config/niri/config.kdl;

    programs.noctalia = {
        enable = true;
        recommendedServices.enable = true;
    };

    services.greetd = {
        enable = true;
        settings = {
           default_session = {
                command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd ${pkgs.niri}/bin/niri --config /etc/niri/config.kdl";
                user = "greeter";
            };
        };
    };
    

    # misc packages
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
