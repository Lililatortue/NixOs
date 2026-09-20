{
    ...
}: {     

    flake.wrappers.ghostty = {wlib, ...}: {
        imports = [wlib.wrapperModules.ghostty];
        settings = {
            font-size = 14;
            window-decoration = false;

            theme = "${./themes/several-circles}";
        };
    };
}
