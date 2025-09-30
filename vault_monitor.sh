#!/bin/bash

#These lines of code are to create a variable for teh directory and the report file
VAULT="$HOME/secure_vault"
REPORT="$VAULT/vault_report.txt"

# This command is to create or clear the report file in the direcory
> "$REPORT"

echo "Vault Report" >> "$REPORT"
echo "Generated on: $(date)" >> "$REPORT"
echo

#This loop is used to go through all the files in the  directory and display the size, last modified dat and permissions

for file in "$VAULT"/*; do
fname=$(basename "$file")
size=$(stat -c %s "$file")
mtime=$(stat -c %y "$file")
perms=$(stat -c %a "$file")
humanperms=$(ls -l "$file" | awk '{print $1}')

echo "File name: $fname" >> "$REPORT"
echo "Size in bytes: $size bytes" >> "$REPORT"
echo "Last modified date: $mtime" >> "$REPORT"
echo "Permissions: $perms ($humanperms)" >> "$REPORT"

#This if statement is to check for security risks mainly permissions more open than 644

if [ "$perms" -gt 644 ]; then
echo "ECURITY RISK DETECTED" >> "$REPORT"
fi

echo
done

echo "The vault monitoring process has been completed, The report has also been saved to $REPORT"
