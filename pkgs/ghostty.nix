{ inputs, pkgs, ... }:
inputs.wrappers.wrappers.ghostty.wrap {
    inherit pkgs;   

    settings = {
        font-size = 14;
        window-decoration = false;
        background-opacity = 0.75;
        theme= "Gruvbox Dark Hard";
        keybind = [
            "alt+o=new_split:right"
            "alt+shift+o=close_surface"
        ];
    };
}
