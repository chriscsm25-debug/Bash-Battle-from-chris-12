# Bash Battle

Play Rock, Paper, Scissors against the computer in your Linux terminal.

## How to run

```bash
chmod +x rps.sh
./rps.sh
```

Enter `1` for Rock, `2` for Paper, or `3` for Scissors. The computer picks a move at random. The game shows both moves, the result, and the running score. If you enter an invalid choice, the game asks you to try again. Enter `Q` to quit and see the final score.

## Bonus feature

The game tracks total rounds, wins, losses, ties, and win percentage.

## What I learned

I learned how to use Bash's `RANDOM` variable and `% 3` to pick one of three moves.
