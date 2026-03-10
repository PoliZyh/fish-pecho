# fish-pecho-list: List all configured directories
# Usage: pecho list

function fish_pecho_list
    if not set -q fish_pecho_dirs
        echo "No directories configured. Use 'pecho add' to add one."
        return
    end

    if test (count $fish_pecho_dirs) -eq 0
        echo "No directories configured. Use 'pecho add' to add one."
        return
    end

    echo "Configured directories:"
    echo ""

    # Group entries by directory
    set -l current_dir ""

    for entry in $fish_pecho_dirs
        # Split: directory|||command|||description
        set -l parts (string split '|||' $entry 3)
        set -l dir $parts[1]

        if test "$dir" != "$current_dir"
            set current_dir $dir

            set -l is_current ""
            if test "$dir" = "$PWD"
                set is_current " (current)"
            end

            echo "  $dir$is_current"
        end

        if test (count $parts) -ge 3
            set -l cmd $parts[2]
            set -l desc $parts[3]

            printf "    -> %s: %s\n" "$desc" "$cmd"
        end
    end
    echo ""
end
