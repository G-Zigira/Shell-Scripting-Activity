#!/bin/bash

#This code is for creating the secure vault directory in the user's home directoryu

mkdir -p "$HOME/secure_vault"

#These codes are for creating the text files with the welcome messages using I/O redirection

echo "Welcome to the keys file" > "$HOME/secure_vault/keys.txt"
echo "Welcome to the secrets file." > "$HOME/secure_vault/secrets.txt"
echo "Welcome to the logs file." > "$HOME/secure_vault/logs.txt"

#This code is for  displaying the sucess message

echo "The secure vault setup has been  completed successfully."

#This code is for listing all files in long format

ls -l "$HOME/secure_vault"
