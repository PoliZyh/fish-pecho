# fish-pecho-add: Add directory configuration
# Usage: pecho add <directory> <command> <description>

function fish_pecho_add
    if test (count $argv) -lt 3
        echo "Usage: pecho add <directory> <command> <description>"
        echo "Example: pecho add ~/projects/myapp 'git checkout main' 'Switch to main branch'"
        return 1
    end

    set -l dir (realpath $argv[1])
    set -l cmd $argv[2]
    set -l desc $argv[3]

    if not test -d "$dir"
        echo "Error: Directory does not exist: $dir"
        return 1
    end

    # Initialize if needed
    if not set -q fish_pecho_dirs
        set -g fish_pecho_dirs
    end

    # Store as: directory|||command|||description
    set -l full_entry "$dir|||$cmd|||$desc"

    set -g fish_pecho_dirs $fish_pecho_dirs "$full_entry"

    # Save to config file
    __fish_pecho_save_config

    echo "Added command to '$dir': $desc -> $cmd"
end

function __fish_pecho_save_config
    set -l config_file $fish_pecho_config_file

    # Backup existing file
    if test -f $config_file
        cp $config_file $config_file.bak
    end

    # Write new configuration
    echo "# fish-pecho configuration" > $config_file
    echo "# Auto-generated - edit with caution" >> $config_file
    echo "" >> $config_file
    echo "set -g fish_pecho_dirs \\" >> $config_file

    for entry in $fish_pecho_dirs
        echo "    '$entry' \\" >> $config_file
    end
end
