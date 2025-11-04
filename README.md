# **My Ultimate macOS Terminal Setup**

This repository contains all the configuration files ("dotfiles") to build a modern, powerful, and beautiful terminal environment on **Apple Silicon (M1, M2, M3, etc.) Macs**.

This setup is based on the "Devops Toolbox" videos and our extensive troubleshooting. It is designed to be lightweight, fast, and entirely portable.

It uses **Homebrew** (via a Brewfile) to install all software and **Stow** to manage all configuration symlinks.

### **The Stack**

This will install and configure the following setup:

* **Terminal Emulator:** [Ghostty](https://ghostty.org/)  
* **Shell:** Zsh (the macOS default)  
* **Prompt:** [Starship](https://starship.rs/) (themed with the "Catppuccin Powerline" preset)  
* **Multiplexer:** [Tmux](https://github.com/tmux/tmux/wiki) (themed with Catppuccin and using Ctrl+a as the prefix)  
* **Core Tools:**  
  * eza: A modern replacement for ls  
  * zoxide: A "smart cd" that learns your habits  
  * atuin: A searchable, synced shell history  
  * fzf: A command-line fuzzy finder  
  * carapace: A modern completion system  
* **Config Management:** [GNU Stow](https://www.gnu.org/software/stow/)

## **Installation**

Follow these steps on a fresh Apple Silicon Mac to deploy this entire configuration.

### **Prerequisites**

1. An Apple Silicon Mac (M1, M2, M3, etc.).  
2. Administrator (sudo) privileges to install Homebrew.  
3. An active internet connection.

### **Step 1: Install Homebrew**

Open the default Terminal.app. Copy and paste this command to install Homebrew.

/bin/bash \-c "$(curl \-fsSL \[https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh\](https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh))"

You will be prompted for your password. This is normal.

### **Step 2: Configure Homebrew Path (Critical)**

After the installer finishes, it will give you **"Next steps"** with two commands. You **must** run these to add Homebrew to your PATH. They will look like this:

(echo; echo 'eval "$(/opt/homebrew/bin/brew shellenv)"') \>\> \~/.zprofile  
eval "$(/opt/homebrew/bin/brew shellenv)"

### **Step 3: Install Git and Stow**

Now that brew is working, install the core tools we need to deploy the dotfiles.

brew install git stow

### **Step 4: Clone This Repository**

Use git to clone this dotfiles repository into a folder named my-dotfiles in your home directory.

**Important:** You must authenticate with GitHub. The recommended way is to [create a new SSH key for your new Mac](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account) and use the **SSH clone URL**.

\# Replace this with your repository's SSH URL  
git clone git@github.com:Jmcassociates/JMcGit.git \~/my-dotfiles

### **Step 5: Install All Software**

Go into the new dotfiles directory and use the Brewfile to install everything else (Ghostty, Starship, Tmux, etc.). This will take a few minutes.

cd \~/my-dotfiles  
brew bundle install

### **Step 6: "Stow" (Link) Your Configs**

This is the final magic step. This command tells stow to create symlinks for all your configurations from this repository to their correct locations on your system.

\# Make sure you are still in the \~/my-dotfiles directory  
stow zsh  
stow ghostty  
stow tmux  
stow starship

## **Post-Installation**

Your setup is 99% complete. You just need to do two things:

1. Restart Your Terminal:  
   Close Terminal.app and open your new Ghostty terminal. It will now load your new .zshrc file, and you will see your beautiful Starship prompt.  
2. **Install Tmux Plugins:**  
   * In Ghostty, type tmux to start a new session.  
   * Press **Control \+ a** (your new prefix key).  
   * Let go, and press **Shift \+ i** (a capital I).  
   * This will install all the Tmux plugins. Your status bar will reload with the full Catppuccin theme.

Your "Ultimate Terminal" setup is now complete and identical to your other machine.

## **Customization**

### **How to Add Local/Secret Variables (e.g., for Google Cloud)**

This setup is designed to be public-safe. All your private API keys and environment variables should go in a local file that is **not** tracked by Git.

1. On the machine where you need the secrets, create this file:  
   nano \~/.zshrc.local

2. Add your export commands:  
   \# Example for Google Cloud  
   export GOOGLE\_VERTEX\_PROJECT="your-project-id"  
   export GOOGLE\_VERTEX\_LOCATION="your-region"

3. Save the file.

Your main .zshrc file (from this repo) will automatically find and load these variables on your next terminal start. The .gitignore file ensures \~/.zshrc.local is never committed.

### **How to Change the Font Size in Ghostty**

1. Go to your dotfiles directory: cd \~/my-dotfiles  
2. Edit the ghostty config file:  
   nano ghostty/.config/ghostty/config

3. Add or edit the font-size line:  
   theme \= "Catppuccin Mocha"  
   font-size \= 16

4. Save and exit.  
5. **Restart the Ghostty app** (Cmd \+ Q) to see the change. (No stow command is needed if you edit the file in place, but running stow ghostty will ensure the link is correct if you ever move things).