
#   directory: 
#       NixOS {
#           host/
#           pkgs/
#               ghostty.nix
#               editor/
#                   default.nix
#           flake.nix
#       }
#   flake.nix -> namespace ./pkgs/
#   would create attrSet: 
#   com.example = {
#       ghostty,
#       editor = { 
#           neovim-laptop
#           neovim-server
#       },
#   }
#   
#   so to call this package i would fetch from attrSet
#   environment.systemPackages = [
#       com.example.editor.neovim-laptop,
#       pkgs.net-tools
#   ]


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


  findNixFilesFn =
    dir:
    lib.concatMapAttrs (
      name: type:
      let
        fullPath = dir + "/${name}";
      in
      if type == "directory" then
        dirSet name (findNixFilesFn fullPath)
      else if type == "regular" && lib.hasSuffix ".nix" name then
        pkgSet name (import fullPath { inherit inputs pkgs; })
      else
        { }
    ) (builtins.readDir dir);
in
findNixFilesFn root
