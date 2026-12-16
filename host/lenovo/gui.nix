{ config, inputs, pkgs, ... }: let
    pkgNiri = import ../../modules/niri.nix {inherit inputs pkgs; };
    niriPkg = config.programs.niri.package;
in { 

    programs.niri.enable  = true;
    programs.niri.package = pkgNiri;

    programs.noctalia = {
        enable = true;
        recommendedServices.enable = true;
    };

    services.greetd = {
        enable = true;
        settings = {
           default_session = {
                command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd ${niriPkg}/bin/niri --config /etc/niri/config.kdl";
                user = "greeter";
            };
        };
    };
}
