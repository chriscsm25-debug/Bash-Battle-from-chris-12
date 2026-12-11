#!/usr/bin/env bash

player_score=0
computer_score=0
ties=0
moves=(Rock Paper Scissors)

printf '================================\n'
printf '  🪨 📄 ✂️  Welcome to Bash Battle!\n'
printf '================================\n'

while true; do
	printf '\nChoose your move!\n1) Rock\n2) Paper\n3) Scissors\nQ) Quit\n'
	printf 'Your choice: '

	# End-of-input also exits the game and prints the final score.
	if ! read -r choice; then
		break
	fi

	# Validate input before using it to pick a move.
	case "$choice" in
		1|2|3) player_move=${moves[choice - 1]} ;;
		q|Q) break ;;
		*)
			printf 'Please enter 1, 2, 3, or Q. Try again!\n'
			continue
			;;
	esac

	# RANDOM % 3 gives an array index of 0, 1, or 2.
	computer_move=${moves[RANDOM % 3]}
	printf '\nYou chose: %s\nComputer chose: %s\n' "$player_move" "$computer_move"

	# Check for a tie, then check the three ways the player can win.
	if [[ "$player_move" == "$computer_move" ]]; then
		((ties += 1))
		printf '🤝 It’s a tie! The terminal read your mind.\n'
	elif [[ "$player_move/$computer_move" == Rock/Scissors ||
			"$player_move/$computer_move" == Paper/Rock ||
			"$player_move/$computer_move" == Scissors/Paper ]]; then
		((player_score += 1))
		printf '🏆 %s beats %s. You win this round!\n' "$player_move" "$computer_move"
	else
		((computer_score += 1))
		printf '🤖 %s beats %s. The computer wins this round!\n' "$computer_move" "$player_move"
	fi

	printf 'Score — You: %d | Computer: %d\n' "$player_score" "$computer_score"
done

# Include ties in the total and avoid dividing by zero if no rounds were played.
rounds=$((player_score + computer_score + ties))
win_percentage='0.0'
if ((rounds > 0)); then
	# Calculate tenths of a percent and capture the formatted result.
	win_tenths=$((player_score * 1000 / rounds))
	win_percentage=$(printf '%d.%d' "$((win_tenths / 10))" "$((win_tenths % 10))")
fi

printf '\nFinal score — You: %d | Computer: %d\n' "$player_score" "$computer_score"
printf 'Rounds: %d | Wins: %d | Losses: %d | Ties: %d | Win rate: %s%%\n' \
	"$rounds" "$player_score" "$computer_score" "$ties" "$win_percentage"
printf 'Thanks for playing Bash Battle!\n'
