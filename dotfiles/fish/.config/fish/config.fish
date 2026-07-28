# Disable the default Fish greeting.
set -g fish_greeting ""

# Include user-installed command-line tools.
fish_add_path --global --prepend $HOME/.local/bin
