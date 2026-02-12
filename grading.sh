#!/usr/bin/env bash
EXPECTED_OUTPUT=$1
STUDENT_OUTPUT=$2
EXPECTED_CONTENT=$(cat "$EXPECTED_OUTPUT")

REPO_URL="https://github.com/CSE2307SP26/assignment-3-bingzhu1"
while read line
do 

    echo "$line"
    git clone "https://github.com/CSE2307SP26/$line.git"
    cd "$line"
    git checkout cipher
    COMMIT_SHA=$(git rev-list -n 1 --before="2026-02-12-10:00:00" cipher)
    javac "Cipher.java"
    java Cipher > "$STUDENT_OUTPUT"
    cd ..
    if [[ "$(cat "$EXPECTED_OUTPUT")" == "$(cat "$STUDENT_OUTPUT")" ]]; then
        echo "Score is 1"
    else
        echo "Score is 0"
    fi

    cd ..
done


