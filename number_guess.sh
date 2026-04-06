#!/bin/bash

PSQL="psql -X --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME
USER_SEARCH=$($PSQL "SELECT username FROM users WHERE username='$USERNAME'")
if [[ -z $USER_SEARCH ]]
then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  INSERT_NEW_USERNAME=$($PSQL "INSERT INTO users(username, games_played) VALUES('$USERNAME', 0)")
else
  GAMES_PLAYED=$($PSQL "SELECT games_played FROM users WHERE username='$USERNAME'")
  BEST_GAME=$($PSQL "SELECT best_game FROM users WHERE username='$USERNAME'")
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
GUESSES=0
echo "Guess the secret number between 1 and 1000:"
GUESS_PROMPT() {
read GUESS
if [[ ! $GUESS =~ ^[0-9]+$ ]]
then
  echo "That is not an integer, guess again:"
  GUESS_PROMPT
  return
else
  if [[ $GUESS -lt $SECRET_NUMBER ]]
  then
    (( GUESSES += 1 ))
    echo "It's higher than that, guess again:"
    GUESS_PROMPT
    return
  elif [[ $GUESS -gt $SECRET_NUMBER ]]
  then
    (( GUESSES += 1 ))
    echo "It's lower than that, guess again:"
    GUESS_PROMPT
    return
  else
    (( GUESSES += 1 ))
    echo "You guessed it in $GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
  fi
fi
CURR_GAMES_PLAYED=$($PSQL "SELECT games_played FROM users WHERE username='$USERNAME'")
CURR_BEST=$($PSQL "SELECT best_game FROM users WHERE username='$USERNAME'")
if [[ -z $CURR_BEST ]]
then
  #INSERT_NEW_BEST=$($PSQL "INSERT INTO users(best_game) VALUES($GUESSES)")
  UPDATE_NEW_BEST=$($PSQL "UPDATE users SET best_game=$GUESSES WHERE username='$USERNAME'")
elif [[ $GUESSES -lt $CURR_BEST ]]
then
  UPDATE_NEW_BEST=$($PSQL "UPDATE users SET best_game=$GUESSES WHERE username='$USERNAME'")
fi
UPDATE_GAMES_PLAYED=$($PSQL "UPDATE users SET games_played=($CURR_GAMES_PLAYED+1) WHERE username='$USERNAME'")
}
GUESS_PROMPT