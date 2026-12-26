{inputs, pkgs, ... }:
inputs.wrappers.wrappers.niri.wrap {
    inherit pkgs; 

    runtimePkgs = [
        pkgs.xwayland-satellite
    ];

    settings = {
        spawn-at-startup = [ 
            ["xwayland-satellite"]
            [ "noctalia" ]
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
            "Mod+W".spawn-sh = "discord";
            "Mod+E".spawn-sh = "libreoffice";
            "Mod+Q".spawn-sh = "ghostty";
            "Mod+B".spawn-sh = "firefox";
            "Mod+I".spawn-sh = "intellij-idea";
                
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
}
