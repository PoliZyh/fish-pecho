# __fish_pecho_help: Show help message

function __fish_pecho_help
    echo "fish-pecho: Directory-aware command runner"
    echo ""
    echo "Usage: pecho <command> [options]"
    echo ""
    echo "Commands:"
    echo "  add <dir> <cmd> <desc>  - Add a command for a directory"
    echo "  list                     - List all configured directories"
    echo "  remove <dir>            - Remove directory configuration"
    echo "  edit                    - Edit configuration file"
    echo "  help                    - Show this help message"
    echo ""
    echo "When you enter a configured directory, fish-pecho will"
    echo "prompt you to select a command to run."
    echo ""
    echo "Examples:"
    echo "  pecho add ~/projects/myapp 'git checkout main' 'Switch to main'"
    echo "  pecho list"
    echo "  pecho remove ~/projects/myapp"
end
