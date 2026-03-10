# fish-pecho-remove: Remove directory configuration
# Usage: pecho remove <directory>

function fish_pecho_remove
    if test (count $argv) -lt 1
        echo "Usage: pecho remove <directory>"
        echo "Example: pecho remove ~/projects/myapp"
        return 1
    end

    set -l dir (realpath $argv[1])
    set -l found false

    # Check if any entry exists for this directory
    for entry in $fish_pecho_dirs
        set -l parts (string split '|||' $entry 3)
        set -l entry_dir $parts[1]

        if test "$entry_dir" = "$dir"
            set found true
            break
        end
    end

    if test "$found" = "false"
        echo "No configuration found for directory: $dir"
        return 1
    end

    # Show what will be removed
    echo "Removing configuration for: $dir"

    # Filter out entries for this directory
    set -l new_dirs
    for entry in $fish_pecho_dirs
        set -l parts (string split '|||' $entry 3)
        set -l entry_dir $parts[1]

        if test "$entry_dir" != "$dir"
            set -a new_dirs $entry
        end
    end

    # Update the array
    set -g fish_pecho_dirs $new_dirs

    # Save to config file
    __fish_pecho_save_config

    echo "Removed configuration for '$dir'"
end
