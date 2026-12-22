#!/usr/bin/env bash

# Count regular files in the current directory.
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Store the number of files that the user must guess.
number_of_files=$(count_files)

echo "How many files are in the current directory?"

while true
do
    read -r -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid positive number."
    elif [[ "$guess" -lt "$number_of_files" ]]
    then
        echo "Your guess is too low. Try again."
    elif [[ "$guess" -gt "$number_of_files" ]]
    then
        echo "Your guess is too high. Try again."
    else
        echo "Congratulations! You guessed the correct number of files."
        break
    fi
done
