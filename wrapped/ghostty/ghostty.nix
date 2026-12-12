{ ... }: {     
    flake.wrappers.ghostty = {wlib, ...}: {
        imports = [wlib.wrapperModules.ghostty];
        settings = {
            font-size = 14;
            window-decoration = false;
            background-opacity = 0.75;            

            theme = "${./themes/several-circles}";
            keybind = [
                "alt+o=new_split:right"
                "alt+shift+o=close_surface"
            ];
        };
    };
}
