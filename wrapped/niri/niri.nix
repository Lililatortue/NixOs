{
    self,
    ...
}: {        
    #-----------------------
    # wrapper modules
    #-----------------------         
    flake.wrappers.default = {pkgs, wlib, ...}: {
        imports = [wlib.wrapperModules.niri]; 
        
        runtimePkgs = [pkgs.swaybg];
    
        settings = {
            spawn-at-startup = [ [ "swaybg" "-i" "${./background.jpg}" "-m" "fill" ] ];
            binds = {
                "Mod+N".spawn-sh = "ghostty";
                "Mod+B".spawn-sh = "firefox";
                
                # move workspace
                "Mod+Q".focus-workspace-up   = _: {};
                "Mod+O".focus-workspace-down = _: {};
    
                # move between panels 
                "Mod+H".focus-column-left = _: {};
                "Mod+J".focus-window-down = _: {};
                "Mod+K".focus-window-up   = _: {};
                "Mod+L".focus-column-right= _: {};
            };
        };
    };
    
    
}
