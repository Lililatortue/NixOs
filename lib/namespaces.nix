{ inputs, ... }: {

    # auto discovery and returning attribut sets
    # ./<root> 
    # |-<dir/>
    #     |- <1.nix>
    # |
    # |-<2.nix>
    #
    # would return
    # namespaces.<root>.<dir>.<attrset <- 1.nix>
    # namespaces.<root>.<attrset <- 2.nix>

    

}
