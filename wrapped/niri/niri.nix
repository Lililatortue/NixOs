{
    ...
}: {        
    #-----------------------
    # wrapper modules
    #-----------------------         
    flake.wrappers.niri = {pkgs, wlib, ...}: {
        imports = [wlib.wrapperModules.niri]; 
        
        runtimePkgs = [
            pkgs.swaybg
        ];

        settings = {
            spawn-at-startup = [ [ "swaybg" "-i" "${./background.jpg}" "-m" "fill" ] ];
            layer-rules = [
                {
                  match.namespace = "^wallpaper$";
                  place-within-backdrop = true;
                }
            ];

            layout = {
                gaps = 10;
                background = "transparent";
                focus-ring = {
                    width = 1;
                    active-color = "#444444";
                    inactive-color = "#111111";
                };
            };
            
            window-rule = {
               geometry-corner-radius = 10;
               clip-to-geometry=true;
            };

            binds = {
                "Mod+Q".spawn-sh = "ghostty";
                "Mod+B".spawn-sh = "firefox";
                    
                "Mod+C".close-window    = _: {};
                "Mod+f".maximize-column = _: {};
                "Mod+shift+F".fullscreen-window = _: {};
                # move workspace
                "Mod+U".focus-workspace-up   = _: {};
                "Mod+O".focus-workspace-down = _: {};
    
                # move between panels 
                "Mod+H".focus-column-left = _: {};
                "Mod+J".focus-window-down = _: {};
                "Mod+K".focus-window-up   = _: {};
                "Mod+L".focus-column-right= _: {};

                # print screen
                Print.screenshot-screen= _:{};
            };
        };
    };
     
}
