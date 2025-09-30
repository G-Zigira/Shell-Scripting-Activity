#! /bin/bash

#This is a variable i made for the directory check

Check="$HOME/secure_vault"
if [ ! -d "$Check" ]; then
echo "Error the directory ($Check) does not exist, Please run vault_setup.sh script"
exit 1
fi

#This is a function to update the text file permissions

updateperm() {
local file=$1
local default_perm=$2
local choice
local newp

echo
echo "These are the current permissions for $file:"
ls -l "$Check/$file"

read -p "Would you like  to update permissions for $file? (y/n): " choice
if [[ "$choice" =~ ^[Yy]$ ]]; then
read -p "Please enter the new permissions for the file (e.g., 600): " newp

if [[ -z "$newp" ]]; then
echo "No input was given Hence applying default permissions: $default_perm"
chmod "$default_perm" "$Check/$file"
chmod "$newp" "$Check/$file"

fi
else
echo "Skipping update for $file."
fi
}

#These codes are to run the functino on each text file to help with the permission change

updateperm "keys.txt" 600
updateperm "secrets.txt" 640
updateperm "logs.txt" 644

#These scripts are to dispaly the final permisions 

echo
echo "Final permissions for Secure Vault files:"
ls -l "$Check"
