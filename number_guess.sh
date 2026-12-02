#!/bin/bash

db=(psql -X -qAt -v ON_ERROR_STOP=1 -U freecodecamp -d number_guess)

echo "Enter your username:"
IFS= read -r username || exit 1

user_id=$("${db[@]}" -v name="$username" <<'SQL'
INSERT INTO users (username) VALUES (:'name')
ON CONFLICT (username) DO NOTHING;
SELECT user_id FROM users WHERE username = :'name';
SQL
) || exit 1

stats=$("${db[@]}" -c "SELECT COUNT(*), MIN(number_of_guesses) FROM games WHERE user_id = $user_id;") || exit 1
IFS='|' read -r games_played best_game <<< "$stats"

if (( games_played == 0 )); then
  echo "Welcome, $username! It looks like this is your first time here."
else
  echo "Welcome back, $username! You have played $games_played games, and your best game took $best_game guesses."
fi

secret=$((RANDOM % 1000 + 1))
tries=0
echo "Guess the secret number between 1 and 1000:"
while IFS= read -r guess; do
  ((tries += 1))
  if [[ ! $guess =~ ^-?[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
    continue
  fi

  if [[ $guess == -* ]]; then
    echo "It's higher than that, guess again:"
    continue
  fi

  # Strip leading zeros before comparing. Long guesses exceed any possible secret.
  digits=${guess#"${guess%%[!0]*}"}
  if (( ${#digits} > 4 )) || (( ${digits:-0} > secret )); then
    echo "It's lower than that, guess again:"
  elif (( ${digits:-0} < secret )); then
    echo "It's higher than that, guess again:"
  else
    "${db[@]}" -c "INSERT INTO games (user_id, number_of_guesses) VALUES ($user_id, $tries);" || exit 1
    echo "You guessed it in $tries tries. The secret number was $secret. Nice job!"
    exit 0
  fi
done
