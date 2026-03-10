# fish-pecho main function
# Handles directory change detection and interactive command selection

function __fish_pecho_check_and_prompt
    set -l current_dir $PWD
    set -l entries

    # Find all commands for current directory
    for entry in $fish_pecho_dirs
        set -l parts (string split '|||' $entry 3)
        if test "$parts[1]" = "$current_dir"
            set -a entries $parts
        end
    end

    if test (count $entries) -eq 0
        return
    end

    # Loop until user exits
    while true
        echo ""
        set -l i 1
        set -l cmds
        set -l descs

        # Display options
        for entry in $fish_pecho_dirs
            set -l parts (string split '|||' $entry 3)
            if test "$parts[1]" = "$current_dir"
                if test (count $parts) -ge 3
                    set -l cmd "$parts[2]"
                    set -l desc "$parts[3]"
                    echo "  $i) $desc"
                    set -a cmds "$cmd"
                    set -a descs "$desc"
                    set i (math $i + 1)
                end
            end
        end

        echo "  0) 退出"
        echo ""
        printf '选择 [0-%d]: ' (math $i - 1) >&2

        read -l choice

        # Handle empty input
        if test -z "$choice"
            continue
        end

        # Parse number
        set -l num (string match -r '^[0-9]+$' "$choice")
        if test -z "$num"
            echo "无效选择" >&2
            continue
        end

        # Exit option
        if test "$num" = "0"
            echo "退出"
            break
        end

        # Execute selected command
        if test "$num" -ge 1 -a "$num" -le (count $cmds)
            set -l cmd_to_run "$cmds[$num]"
            echo "执行: $cmd_to_run"
            eval "$cmd_to_run"
            echo ""
        else
            echo "无效选择" >&2
        end
    end
end
