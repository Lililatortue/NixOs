{ self, inputs, ...}:
{
      flake.nixosModules.lenovoConfiguration = { pkgs, ... }:
      {
            imports = [
                  self.nixosModules.lenovoHardware 
                  self.nixosModules.user
                  self.nixosModules.desktop
                  # self.nixosModules.agenix
            ];

            nix.settings.experimental-features = ["nix-command" "flakes"]; 

            environment.systemPackages = [
                inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
            ];

            age.secrets.ssh-remote-key ={
                file = ./secrets/ssh-remote-key.age;
                mode = "0400";
            };
            
            networking.networkmanager.enable = true;
            time.timeZone = "America/Montreal";

            # cronjob
            # ---------------
            programs.nh = {
                enable = true;
                clean = {
                    enable = true;
                    dates = "weekly";
                    extraArgs = "--keep-since 7d --keep 3";
                };
            };

            services.openssh = {
                enable = true;
                settings.PermitRootLogin = "no"; 
            };
            services.upower.enable = true;

            boot.loader = {
                grub.enable = false;
                systemd-boot.enable = true;
                efi.canTouchEfiVariables = true;
            };

            system.stateVersion = "25.11"; # Do not change this ffs
      };
}
