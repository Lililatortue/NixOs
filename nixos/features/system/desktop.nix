{   
    self,
    ...
}: {
    
    flake.nixosModules.desktop = { pkgs, ... }: let
          sp = self.packages."${pkgs.stdenv.hostPlatform.system}";
    in {            
        imports = [
            self.nixosModules.firefox
            self.nixosModules.direnv
        ];

        programs.niri.enable = true;
        programs.niri.package= sp.niriDynamic;

        environment.systemPackages = [
            sp.terminal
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
