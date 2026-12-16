{ self, pkgs, ... }: {
    imports = [
        ./hardware.nix
        ./env.nix
        ./gui.nix
    ];

    nix.settings.experimental-features = ["nix-command" "flakes"];  


    time.timeZone = "America/Montreal";

    # secrets
    # ---------------
    sops = {
        defaultSopsFile = ../../secrets/secret.yaml;
        age.keyFile = "/home/lililatortue/.config/sops/age/keys.txt";

        secrets.tailscale_auth_key = {};
    };
    
    
    # user
    # ---------------
    users.users.lililatortue = {
          isNormalUser = true;     
          extraGroups = [ "docker" "wheel" "networkmanager" "dialout" ];                   
          initialPassword = "123";
    };
    users.groups.lililatortue = {};            


    # network
    # ---------------
    networking.networkmanager.enable = true;
    networking.firewall = {

    };

    hardware.bluetooth = { 
        enable       = true;
        powerOnBoot  = true;
        settings.General = {
            ControllerMode  = "bredr";  
            FastConnectable = true;
        };
    };

    # audio
    # ---------------
    services.pipewire = {
        enable       = true;
        alsa.enable  = true;
        pulse.enable = true;
    };


    # hygiene
    # ---------------
    programs.nh = {
        enable = true;
        clean = {
            enable = true;
            dates = "weekly";
            extraArgs = "--keep-since 7d --keep 3";
        };
    };
    
    # virutalisation
    # ---------------     
    virtualisation.docker.enable = true;

    virtualisation.vmVariant = {
        virtualisation.qemu.options = [
            "-device virtio-vga-gl"
            "-display gtk,gl=on"
        ];
    };



    # misc
    # ---------------     
    services.upower.enable = true;

    programs.nix-ld = {
        enable = true;
        libraries = [
            pkgs.stdenv.cc.cc
            pkgs.zlib
            pkgs.fuse3
            pkgs.icu
            pkgs.nss
            pkgs.openssl
            pkgs.curl                    
            pkgs.expat
        ];
    };

    boot.loader = {
        grub.enable = false;
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
    };

    system.stateVersion = "25.11"; # Do not change this ffs
}
