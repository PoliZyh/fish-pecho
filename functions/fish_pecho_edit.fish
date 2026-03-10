# fish-pecho-edit: Edit directory configuration
# Usage: pecho edit [directory]
# Opens the config file in $EDITOR

function fish_pecho_edit
    set -l config_file $fish_pecho_config_file

    if test -n "$EDITOR"
        eval $EDITOR $config_file
    else if test -n "$VISUAL"
        eval $VISUAL $config_file
    else
        echo "No EDITOR or VISUAL set. Current config file: $config_file"
        return 1
    end

    # Reload configuration after editing
    if test -f $config_file
        source $config_file
        echo "Configuration reloaded."
    end
end
