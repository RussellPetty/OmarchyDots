if status is-interactive
    # Commands to run in interactive sessions can go here
    
    # Disable fish greeting message
    set -g fish_greeting
    
    # Set VSCode as default editor
    set -x EDITOR code
    
    # Initialize zoxide
    zoxide init fish | source
    
    # Simple prompt that shows working directory
    function fish_prompt
        echo (pwd) '$ '
    end



# Define prompt function OUTSIDE the if block
# This mimics your bash PS1="\w \$ "
function fish_prompt
    # Use prompt_pwd for abbreviated path (~/R/P2-1.0 instead of /home/archbtw/Repos/P2-1.0)
    echo (prompt_pwd) '$ '
    # Or use pwd for full path like you had in bash
    # echo (pwd) '$ '
end



end


eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

