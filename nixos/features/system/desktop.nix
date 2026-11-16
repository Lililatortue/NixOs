{   
    self,
    ...
}: {
    
    flake.nixosModules.desktop = { pkgs, ... }: let
          sp = self.packages."${pkgs.stdenv.hostPlatform.system}";
    in {            
        imports = [
            self.nixosModules.bash
            self.nixosModules.firefox
            self.nixosModules.direnv
            self.nixosModules.starship
        ];

        programs.niri.enable = true;
        programs.niri.package= sp.niri;
        
        services.greetd = {
            enable = true;
            settings = {
               default_session = {
                    command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd niri-session";
                    user = "greeter";
                };
            };
        };

        environment.systemPackages = [
            sp.neovim
            sp.neovim-dev
            sp.ghostty
            sp.noctalia
            sp.git
            pkgs.wl-clipboard
        ];

        services.pipewire = {
            enable       = true;
            alsa.enable  = true;
            pulse.enable = true;
        };

        hardware.bluetooth = { 
            enable       = true;
            powerOnBoot  = true;
            settings.General = {
                ControllerMode  = "bredr";  
                FastConnectable = true;
            };
        };
    };
}
