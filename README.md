# Number Guessing Game

Guess a secret number between 1 and 1000. The Bash game saves completed rounds in PostgreSQL and shows returning players their game count and best score.

## Run in the freeCodeCamp Codespace

Run these commands in the folder containing both project files. Use the freecodecamp database role for setup and gameplay.

```bash
psql -X -v ON_ERROR_STOP=1 -U freecodecamp -d postgres -f number_guess.sql
chmod +x number_guess.sh
./number_guess.sh
```

The supplied SQL creates the database and missing tables. Running this setup again preserves existing scores. If your existing tables were created under another role, their owner must grant the freecodecamp role access to the tables and their sequences.

## Check the game

Enter a username of up to 22 characters. Try a word, then use the higher and lower hints until you win. Start again with the same username and check the game count and best score. Each submitted guess counts as a try.

## Submit

Run the CodeRoad tests in the original project repository. After they pass, replace the setup SQL with a dump of your completed database. The two commands below update the file only if the export succeeds.

```bash
pg_dump -U freecodecamp --clean --if-exists --create --inserts number_guess > number_guess.sql.tmp &&
  mv number_guess.sql.tmp number_guess.sql
```

The exported dump recreates the database when restored. Commit the final SQL and executable script, push the project to your public GitHub repository, and submit its URL on freeCodeCamp.
