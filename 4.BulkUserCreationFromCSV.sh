#Reads a CSV of usernames/groups and provisions Linux users in bulk. Great for showing scripting + Linux admin knowledge together.

#!/bin/bash
# CSV format: username,group,password
CSV_FILE="users.csv"

while IFS=',' read -r username group password; do
  [[ "$username" == "username" ]] && continue  # skip header
  if id "$username" &>/dev/null; then
    echo "User $username already exists. Skipping."
  else
    groupadd -f "$group"
    useradd -m -G "$group" "$username"
    echo "$username:$password" | chpasswd
    passwd -e "$username"  # force password change on login
    echo "Created user: $username in group: $group"
    echo "      "
  fi
done < "$CSV_FILE"
