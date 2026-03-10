# pecho: Main entry point for fish-pecho plugin
# Delegates to subcommands

# Source the main functions
source $HOME/.config/fish/functions/fish_pecho.fish
source $HOME/.config/fish/functions/fish_pecho_add.fish
source $HOME/.config/fish/functions/fish_pecho_list.fish
source $HOME/.config/fish/functions/fish_pecho_remove.fish

function pecho
    if test (count $argv) -eq 0
        # No arguments - trigger manual check
        __fish_pecho_check_and_prompt
        return
    end

    set -l subcommand $argv[1]

    switch $subcommand
        case add
            fish_pecho_add $argv[2..]
        case list ls
            fish_pecho_list
        case remove rm delete
            fish_pecho_remove $argv[2..]
        case edit
            fish_pecho_edit
        case help
            __fish_pecho_help
        case '*'
            echo "Unknown subcommand: $subcommand"
            echo "Usage: pecho <add|list|remove|edit> [args]"
            echo ""
            echo "Commands:"
            echo "  add <dir> <cmd> <desc>  - Add a command for a directory"
            echo "  list                     - List all configured directories"
            echo "  remove <dir>             - Remove directory configuration"
            echo "  edit                     - Edit configuration file"
            echo "  help                     - Show this help message"
            return 1
    end
end
