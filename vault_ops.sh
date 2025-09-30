#!/bin/bash

#This line is to assign a variable to the vault directory
VAULT="$HOME/secure_vault"

#This is the code il use to create teh loop
#i chose to use the while loop
while true; do

echo
echo "******Secure Vault Menu *******"
echo "1. Add Secret"
echo "2. Update Secret"
echo "3. Add Log Entry"
echo "4. Access Keys"
echo "5. Exit"
echo
read -p "Choose an option from [1-5]: " choice

if [ "$choice" -eq 1 ]; then
#This specific if statement adds a asecret into the secret txt file
read -p "Whats the the new secret: " secret
echo "$secret" >> "$VAULT/secrets.txt"
echo "Your secret is safe with me"

elif [ "$choice" -eq 2 ]; then
#This specific if statement repalces an existing if statement update secret
read -p "Whats the secret you want to update: " old_secret
read -p "Whats the new secret you want to replace it with: " new_secret
if grep -q "$old_secret" "$VAULT/secrets.txt"; then
sed -i "s/$old_secret/$new_secret/" "$VAULT/secrets.txt"
echo "Your new secret has been updated successfully."
else
echo "No match found for your current secret"
fi

elif [ "$choice" -eq 3 ]; then
#This specific if statement helps to add a timestamped log into the log txt file
read -p "Enter your log message: " log_msg
echo "$(date '+%Y-%m-%d %H:%M:%S') - $log_msg" >> "$VAULT/logs.txt"
echo "The new log entry has been added."

elif [ "$choice" -eq 4 ]; then
#This if statement always prints acces denied 🚫 to the usser
echo "ACCESS DENIED🚫"

elif [ "$choice" -eq 5 ]; then
#this final if statement is used to exit the loop and leave the interface
echo "Exiting Secure Vault. Goodbyeeee!"
exit 0

else
#This else statement is there in case the user  diesnt pick an option between 1 and 5 
echo "Invalid choice, please select an number from 1-5."
fi
done

