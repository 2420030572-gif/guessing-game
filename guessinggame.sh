#!/bin/bash

# Function to count files in the current directory
function count_files {
    echo $(ls -1 | wc -l)
}

# Store the actual number of files
target=$(count_files)

echo "Welcome to the guessing game!"
echo "How many files are in the current directory?"

# Loop until the correct guess
while true; do
    read -p "Enter your guess: " guess
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
        continue
    fi

    if [ "$guess" -lt "$target" ]; then
        echo "Too low. Try again."
    elif [ "$guess" -gt "$target" ]; then
        echo "Too high. Try again."
    else
        echo "Congratulations! You guessed correctly."
        break
    fi
done