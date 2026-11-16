{
    ...
}: {
      flake.nixosModules.bash = {...}:
      {
            programs.bash = {
                  enable = true;
                  shellAliases = {
                        work    = "cd ~/Documents/dev/job/";
                        project = "cd ~/Desktop/dev/";
                  };    
                  
            };
      };
}
