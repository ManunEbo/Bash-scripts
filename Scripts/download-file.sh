#!/usr/bin/env bash

if [[ -f './romeo.txt' ]]; then
	echo 'File romeo.txt already exists, skipping download'
else
	echo 'Downloading file (romeo and juliet)...'
	curl https://downloads.codingcoursestv.eu/055%20-%20bash/if/romeo.txt -o romeo.txt -s
	if [[ $? -eq 0 ]]; then
		echo 'Download completed successfully'
	else
		echo 'Download failed' >&2
		exit 1;
	fi
fi

num_lines=$(grep 'love' romeo.txt | wc -l)
echo "The word 'love' can be found in ${num_lines// /} lines."