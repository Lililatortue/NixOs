{ inputs, self, ... }: {
    flake.nixosModules.starship = {pkgs, ...}: {
          programs.starship = {
                enable = true;
                settings = builtins.fromTOML (builtins.readFile ./starship/starship.toml);
          };
    };
}
