#!/usr/bin/env bash

# for future implementation of my own ncat
# clang++ my_ncat/my_ncat.cpp -o my_ncat/my_ncat

INDEX_PAGE='src/index.html'
NOT_FOUND_PAGE='src/404.html'

handel_request(){
  read -r method path protocol

  if [ "$path" = "/" ]; then
    file="$INDEX_PAGE"
  else
    file="src/${path}"
  fi

if ls "$file" >/dev/null 2>&1; then
    printf "HTTP/1.1 200 OK\n\n"
    cat "$file"
  else
    printf "HTTP/1.1 200 OK\n\n"
    cat "$NOT_FOUND_PAGE"
  fi
}

export INDEX_PAGE NOT_FOUND_PAGE
export -f handel_request

while true; do
  ncat -l 8080 -c'handel_request'
done

# ./my_ncat/my_ncat