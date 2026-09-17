{ 
    self,
    ...
}: {
    flake.wrapper-modules.terminal = { pkgs, ... }: let
        sp = self.packages.{};
    in {
        imports = [
            self.ghostty
        ];
        

    };
}
