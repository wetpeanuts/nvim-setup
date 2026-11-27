#!/bin/bash

SESSION="$(basename "$PWD")"

# Check if session already exists
tmux has-session -t "$SESSION" 2>/dev/null

if [ $? != 0 ]; then
    tmux new-session -d -s "$SESSION" -n dev -x "$(tput cols)" -y "$(tput lines)"
fi

# Attach to session
tmux attach-session -t "$SESSION"
