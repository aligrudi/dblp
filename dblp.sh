#!/bin/sh
# Query the DBLP database
curl "https://api.dblp.org/v1/search/publ/api?q=$(echo $1 | sed 's/ /+/g')&format=json" >dblp.out
# Convert the search results to refer records
./dblp <dblp.out
