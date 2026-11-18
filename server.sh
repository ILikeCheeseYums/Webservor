#!/bin/bash
INDEX_PAGE='src/index.html'
while true; do
(echo -e "HTTP/1.1 200 OK\\n";cat $INDEX_PAGE)|nc -l 8080
done