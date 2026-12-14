{ inputs, pkgs, ... }: {
    # for dogfooding
    # ---------------
    virtualisation.vmVariant = {
      virtualisation.qemu.options = [
        "-device virtio-vga-gl"
        "-display gtk,gl=on"
      ];
    };

    programs.niri.enable  = true;
    programs.niri.package = inputs.wrappers.wrappers.niri.wrap {
        inherit pkgs;
        runtimePkgs = [
            pkgs.noctalia 
            pkgs.xwayland-satellite
        ];

        settings = {
            spawn-at-startup = [ 
                ["xwayland-satellite"]
                [ "notaclia" ]
            ];
            
            window-rule = {
                geometry-corner-radius = 5;
                clip-to-geometry = true;
                default-column-width = { proportion = 1.0; };
                opacity = 1.0;
            };
            layout = {
                gaps = 10;
                background-color = "transparent";
                focus-ring = {
                    off = _:{};
                };
            };
            binds = {
                "Mod+Q".spawn-sh = "ghostty";
                "Mod+B".spawn-sh = "firefox";
                    
                "Mod+C".close-window    = _: {};
                "Mod+f".maximize-column = _: {};
                "Mod+shift+F".fullscreen-window = _: {};

                # move workspace
                "Mod+K".focus-workspace-up   = _: {};
                "Mod+J".focus-workspace-down = _: {};
        
                # move between panels 
                "Mod+H".focus-column-left = _: {};
                "Mod+L".focus-column-right= _: {};

                # print screen
                Print.screenshot-screen= _:{};
            };
        };
    };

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
}
