{ inputs, lib, pkgs, root }:
let
    


    dirSet = name: nodes: {
        ${name} = nodes;
    };

    pkgSet =
        name: value:
        if name == "default.nix" || name == "module.nix" then
            value
        else
        {
            ${lib.removeSuffix ".nix" name} = value;
        };

    # 
    findNixFilesFn = dir: 
        lib.concatMapAttrs (name: type:
            let
                fullPath = dir + "/${name}";
            in
            if type == "directory" 
            then
                dirSet name (findNixFilesFn fullPath)
            else if type == "regular" && lib.hasSuffix ".nix" name 
            then
                pkgSet name (import fullPath { inherit inputs lib pkgs; })
            else
                { }
        ) (builtins.readDir dir);

in
findNixFilesFn root
