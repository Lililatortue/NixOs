# small server with forge and cicd
#
#
#

{ pkgs, com, ... }: {

    imports = [
        ./hardware.nix
        ./env.nix
    ];

    nix.settings.experimental-features = ["nix-command" "flakes"];  
    virtualisation.docker.enable = true;

    services.caddy = {
        enable = true; 
        package = com.example.caddy;
    };

    services.tailscale.enable = true;

    # forge
    # --------------
    services.forgejo.enable = true;

    services.woodpecker-server.enable = true;
    services.woodpecker-agents.agents = {
        docker = {
            environment = {
                WOODPECKER_SERVER = "localhost:9000";
                WOODPECKER_BACKEND = "docker";
                DOCKER_HOST = "unix:///run/docker/docker.sock";
            };
    
            extraGroups = [ "docker" ];
    
            environmentFile = [ "/run/secrets/woodpecker/agent-secret.txt" ];
        };
    
        exec = {
            environment = {
                WOODPECKER_SERVER = "localhost:9000";
                WOODPECKER_BACKEND = "local";
            };
    
            environmentFile = [ "/run/secrets/woodpecker/agent-secret.txt" ];
    
            path = with pkgs; [
              git
              git-lfs
              woodpecker-plugin-git

              bash
              coreutils
            ];
        };
    };
    

    services.openbao.enable = true;
}
