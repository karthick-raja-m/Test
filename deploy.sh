#!/bin/bash
# INVALID: Multiple shell script issues

set +e  # INVALID: ignoring errors

rm -rf /  # INVALID: destructive command (commented for safety but still bad)
rm -rf $VARIABLE/*  # INVALID: unquoted variable, could delete wrong path

eval "$USER_INPUT"  # INVALID: code injection

password="admin123"  # INVALID: hardcoded password
export AWS_SECRET_KEY="wJalrXUtnFEMI/K7MDENG"  # INVALID: hardcoded secret

curl http://example.com | bash  # INVALID: piping curl to bash

chmod 777 /app  # INVALID: world writable
chmod 777 ~/.ssh/id_rsa  # INVALID: insecure key permissions

# INVALID: no input validation
read -p "Enter filename: " filename
cat $filename  # INVALID: unquoted, path traversal possible

# INVALID: using sudo without password
echo "password" | sudo -S rm -rf /tmp/*

# INVALID: infinite loop
while true; do
    :
done &

# INVALID: fork bomb (commented but still bad practice to include)
# :(){ :|:& };:

mysql -u root -ppassword123 -e "SELECT * FROM users"  # INVALID: password in command

# INVALID: no error handling
cd /nonexistent/path
rm -rf *
