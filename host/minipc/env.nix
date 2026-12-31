{pkgs, com, ... }: {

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
        com.example.neovim.server
        pkgs.ansible
        pkgs.fd
        pkgs.tmux
        pkgs.ripgrep
    ];


}
