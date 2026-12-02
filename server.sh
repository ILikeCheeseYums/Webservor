#!/usr/bin/env bash

# for future implementation of my own ncat(the future is the present now muhahaha)
 clang++ -std=c++17 -Wall -Wextra my_ncat/my_ncat.cpp -o my_ncat/my_ncat

INDEX_PAGE='src/index.html'
NOT_FOUND_PAGE='src/404.html'

handel_request() {
  read -r method path protocol
  path="${path%$'\r'}"
  path="${path%%\?*}"

  if [ "$path" = "/" ]; then
    file="$INDEX_PAGE"
  else
    file="src${path}"
  fi

  if [ -f "$file" ]; then
    case "$file" in
      *.html) mime="text/html" ;;
      *.css)  mime="text/css" ;;
      *.js)   mime="application/javascript" ;;
      *.webm) mime="video/webm" ;;
      *.mp4)  mime="video/mp4" ;;
      *.gif)  mime="image/gif" ;;
      *.png)  mime="image/png" ;;
      *)      mime="application/octet-stream" ;;
    esac

    size=$(wc -c < "$file" | tr -d ' ')
    printf "HTTP/1.1 200 OK\r\nContent-Type: %s\r\nContent-Length: %s\r\nConnection: close\r\n\r\n" "$mime" "$size"
    cat "$file"
  else
    size=$(wc -c < "$NOT_FOUND_PAGE" | tr -d ' ')
    printf "HTTP/1.1 404 Not Found\r\nContent-Type: text/html\r\nContent-Length: %s\r\nConnection: close\r\n\r\n" "$size"
    cat "$NOT_FOUND_PAGE"
  fi
}

export INDEX_PAGE NOT_FOUND_PAGE
export -f handel_request

# while true; do
#   ncat -l 8080 -c'handel_request'
# done

#MY own ncat!!
   ./my_ncat/my_ncat