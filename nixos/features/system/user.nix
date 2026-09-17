{ 
    self, 
    inputs, 
    ...
}: {
      flake.nixosModules.user = {...}:{
            users.users.lililatortue = {
                  isNormalUser = true;     
                  extraGroups = [ "docker" "wheel" "networkmanager" "dialout" ];                   
                  initialPassword = "123";
            };
            users.groups.lililatortue = {};            
            virtualisation.docker.enable = true;
      };
}
