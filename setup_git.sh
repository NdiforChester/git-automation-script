#!/bin/bash

# Ask for user input
read -p "Enter your GitHub  username: " GIT_USERNAME
read -p "Enter your GitHub email: " GIT_EMAIL

echo "Configuring Git..."


# set Git global config
git config --global user.name "$GIT_USERNAME"
git config --global user.email "$GTI_EMAIL"

echo "Gigt Configured successfully."

# Generate SSH key

echo "Generating SSH key..."
ssh-keygen -t ed25519 -C "$GIT_EMAIL" -f ~/.ssh/id_ed25519 -N ""

# Start SSH key agent
echo "Starting SSH key agent..."
eval "$(ssh-agent -s)"

# Add SSH key to agent
ssh-add ~/.ssh/id_ed25519

echo " SSH key generated and added to ssh-agent."

# Dislplay public key
echo "......................................................."
echo " Copy the SSH key below and add it to GitHub:"
echo " GitHub - Settings - SSH and GPG keys - New SSH key"
echo "......................................................."

cat ~/.ssh/id_ed25519.pub

echo "......................................................."
echo "Setup conplete!"
 
