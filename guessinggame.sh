#!/usr/bin/env bash

function count_files {
  local nb_files=$(ls -1 | wc -l)
  echo $nb_files
}

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"
echo "Try to guess!"

correct=$(count_files)
guess=-1

while [[ $guess -ne $correct ]]
do
  read -p "Enter your guess: " guess
  if [[ ! $guess =~ ^[0-9]+$ ]]; then
    echo "Please enter a valid number."
  elif [[ $guess -lt $correct ]]; then
    echo "Too low! Try again."
  elif [[ $guess -gt $correct ]]; then
    echo "Too high! Try again."
  else
    echo "Congratulations! You guessed right: $correct files."
  fi
done