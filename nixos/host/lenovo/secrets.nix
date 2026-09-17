let
    lililatortue = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDn+GzL/9/FpGStu3mpzLk11uTtaL+QfFEDmFkPT1EKL will.descoteaux@gmail.com";
    root         = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHKe3uU/H9BV+O9jHFRN3s7TkXefa707fTeD5AvfOQxQ root@nixos";
in {
    
#    "secrets/git.age".publicKeys          = [ lililatortue root ]; # git
     "secrets/ssh-remote-key.age".publicKeys = [ lililatortue root ];
#    "secrets/ssh-macmini.age".publicKeys  = [ lililatortue root]; # server
#    "secrets/ssh-minipcs.age".publicKeys  = [ lililatortue root]; # webserver
}
