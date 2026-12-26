{ config, inputs, pkgs, ... }: let
    pkgNvim = import ../../modules/neovim/module.nix {inherit inputs pkgs; };
in {
    environment.systemPackages = [
    # network
    # ---------------
        pkgs.net-tools
        pkgs.dnsutils
        pkgs.nmap

    # storage
    # ---------------
        pkgs.btop
        pkgs.pciutils


    # dev
    # ---------------
        pkgs.ansible
        pkgs.fd
        pkgs.tmux
        pkgNvim.server
        pkgs.ripgrep
    ];
}
