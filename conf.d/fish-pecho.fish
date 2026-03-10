# fish-pecho initialization
# This file is sourced when fish starts

# Load fzf key-bindings for better terminal support
if test -f /opt/homebrew/opt/fzf/shell/key-bindings.fish
    source /opt/homebrew/opt/fzf/shell/key-bindings.fish
end

# Set config directory
set -g fish_pecho_config_dir $HOME/.config/fish/pecho
set -g fish_pecho_config_file $fish_pecho_config_dir/config.fish

# Create config directory if not exists
if not test -d $fish_pecho_config_dir
    mkdir -p $fish_pecho_config_dir
end

# Load configuration if exists
if test -f $fish_pecho_config_file
    source $fish_pecho_config_file
end

# Initialize the dirs array if not exists
if not set -q fish_pecho_dirs
    set -g fish_pecho_dirs
end

# Determine plugin directory
# When sourced from conf.d, status filename gives the full path
set -l confd_path (status filename)
set -l confd_dir (string replace -r '/conf.d/.*' '' -- $confd_path)
set -g fish_pecho_plugin_dir $confd_dir

# Load the main functions
source $fish_pecho_plugin_dir/functions/fish_pecho.fish

# Register PWD change handler
function __fish_pecho_watch_pwd --on-variable=PWD
    # Skip if not in interactive mode
    if not status is-interactive
        return
    end

    # Skip if no configuration loaded
    if not set -q fish_pecho_dirs
        return
    end

    if test (count $fish_pecho_dirs) -eq 0
        return
    end

    # Check if current directory has configuration
    set -l current_dir $PWD
    set -l matched false

    for entry in $fish_pecho_dirs
        set -l parts (string split '|||' $entry 3)
        set -l dir $parts[1]

        if test "$current_dir" = "$dir"
            set matched true
            break
        end
    end

    if test "$matched" = "true"
        # Small delay to ensure prompt is ready
        set -l sleep_duration (random 50 200)
        sleep (math $sleep_duration / 1000)

        # Check again after delay (directory might have changed)
        if test "$PWD" = "$current_dir"
            __fish_pecho_check_and_prompt
        end
    end
end
