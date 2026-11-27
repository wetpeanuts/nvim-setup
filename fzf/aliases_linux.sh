#!/usr/bin/env bash

ff() {
    fdfind --type f --hidden --exclude .git | fzf --multi \
        --bind 'enter:become(${EDITOR:-nvim} {+})'
}

fgs() {
    git ls-files -m -o --exclude-standard | fzf --multi \
        --bind 'enter:become(${EDITOR:-nvim} {+})'
}

fgch() {
    local branch
    branch=$(git branch --format='%(refname:short)' | fzf) || return
    [[ -n $branch ]] && git checkout "$branch"
}

fgbd() {
    local branch answer
    branch=$(git branch --format='%(refname:short)' | fzf) || return
    [[ -n $branch ]] || return

    printf "Delete branch '%s'? [y/N] " "$branch"
    read -r answer || return
    [[ $answer == [yY] || $answer == [yY][eE][sS] ]] || return

    git branch -D "$branch"
}
