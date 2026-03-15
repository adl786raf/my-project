#!/bin/bash

# 1. Fix Yarn GPG Error & Upgrade System Packages
sudo rm -f /etc/apt/sources.list.d/yarn.list
sudo apt update && sudo apt upgrade -y

# 2. Install Zsh Plugins (Safe Check to avoid clone errors)
ZSH_CUSTOM="$HOME/.oh-my-zsh/custom"
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

# 3. Configure Theme and Enable Plugins
sed -i 's/ZSH_THEME="robbyrussell"/ZSH_THEME="ys"/g' ~/.zshrc
sed -i 's/plugins=(git)/plugins=(git zsh-autosuggestions zsh-syntax-highlighting)/g' ~/.zshrc

# 4. Add Custom Aliases (Safe check to avoid duplicates)
if ! grep -q "alias ll=" ~/.zshrc; then
cat << 'ALIAS_EOF' >> ~/.zshrc

# --- Custom Aliases ---
alias c="clear"
alias ll="ls -lah --color=auto"
alias gs="git status"
alias ga="git add ."
alias gc="git commit -m"
alias gp="git push"
alias py="python3"
ALIAS_EOF
fi

# 5. Set Zsh as the default shell for the codespace user
sudo chsh -s $(which zsh) codespace
