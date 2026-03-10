# fish-pecho command completions

# Main pecho command completions
complete -c pecho -f -a "add" -d "Add a command for a directory"
complete -c pecho -f -a "list" -d "List all configured directories"
complete -c pecho -f -a "remove" -d "Remove directory configuration"
complete -c pecho -f -a "edit" -d "Edit configuration file"
complete -c pecho -f -a "help" -d "Show help message"

# pecho add completions
complete -c pecho -n "__fish_seen_subcommand_from add" -f -a "(command ls -d */ 2>/dev/null | string replace '//$/' '' | string replace -r '^' '$HOME/')" -d "Directory"

# pecho remove completions
complete -c pecho -n "__fish_seen_subcommand_from remove" -f -a "(fish_pecho_list 2>/dev/null | string replace -r '^  ' '' | string replace -r ' \(current\)$' '')" -d "Configured directory"
