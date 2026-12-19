#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -q -c"

MAIN_MENU(){
  echo "Enter your username:"
  read USERNAME

  USER_ID="$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME';")"

  if [[ -z $USER_ID ]]
  then
    echo "Welcome, $USERNAME! It looks like this is your first time here."
    $PSQL "INSERT INTO users(username) VALUES('$USERNAME');"
    USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME';")
  else
    GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id=$USER_ID;")
    BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM games WHERE user_id=$USER_ID;")

    if [[ -z $BEST_GAME ]]
    then
      BEST_GAME=0
    fi

    echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  fi

  RANDOM_NUMBER=$(( RANDOM % 1000 + 1 ))

  echo "Guess the secret number between 1 and 1000:"
  read NUMBER
  NUMBER_OF_GUESSES=0

  while true
  do
    
    if ! [[ "$NUMBER" =~ ^[0-9]+$ ]]
    then
      echo "That is not an integer, guess again:"
      read NUMBER
      continue
    fi

    NUMBER_OF_GUESSES=$((NUMBER_OF_GUESSES + 1))
    
    if [[ $NUMBER -gt $RANDOM_NUMBER ]]
    then
        echo "It's lower than that, guess again:"
    elif [[ $NUMBER -lt $RANDOM_NUMBER ]]
    then
        echo "It's higher than that, guess again:"
    else
        echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $RANDOM_NUMBER. Nice job!"
        $PSQL "INSERT INTO games(user_id, guesses) VALUES($USER_ID, $NUMBER_OF_GUESSES);"
        break
    fi

    read NUMBER
  done

}

MAIN_MENU