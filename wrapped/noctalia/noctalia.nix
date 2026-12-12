{
    ...
}: {     
    flake.wrappers.noctalia = {wlib, ...}: {
        imports = [wlib.wrapperModules.noctalia]; 
        settings = {
            theme = {
              custom_palette = "custom"; # Required to activate `colors` below
            };
            wallpaper="./background.jpg";
        };

    };
}
