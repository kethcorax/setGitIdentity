#!/usr/bin/env bash

service=$1
content=$2

if [[ $# -ne 2 ]]; then
    echo "Codeberg only needs username, but Github need id+name"
    exit 1
fi

if [[ $service == "codeberg" ]]; then
    git config --local user.name "$content"
    git config --local user.email "$content@noreply.codeberg.org"

elif [[ $service == "github" ]]; then
    if [[ $content != *"+"* ]]; then
        echo "For Github you need: ID+NAME" >&2
        exit 1
    fi


    IFS='+' read -r id name <<< "$content"
    git config --local user.name "$name"
    git config --local user.email "${id}+${name}@users.noreply.github.com"

else
    echo "Service not found: $service" >&2
    exit 1
fi
