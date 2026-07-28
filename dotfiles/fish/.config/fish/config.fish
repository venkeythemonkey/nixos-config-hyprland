# Disable the default Fish greeting.
set -g fish_greeting ""

# Include user-installed command-line tools.
fish_add_path --global --prepend $HOME/.local/bin


# Added by Antigravity CLI installer
set -gx PATH "/home/venkatesh/.local/bin" $PATH
