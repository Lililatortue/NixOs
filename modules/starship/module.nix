{ inputs, pkgs, ... }: 
inputs.wrappers.wrappers.starship.wrap {
    inherit pkgs;
    
    settings = {

        format = "$directory$git_branch$fill$docker_context$line_break$character";

        fill.symbol = " ";        

        directory.format = "[\\[ $path \\] ]($style)";
        directory.truncation_length = 2;

        git_branch.format = "[$symbol$branch ]($style)";
        git_branch.style  = "bold red";

        character.success_symbol = "[❯](bold green)";
        character.error_symbol  = "[❯](bold red)";
        
        docker_context.disabled = true;
        gcloud.disabled = true;
    };
}
