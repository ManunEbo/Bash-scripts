#!/bin/bash

for filename in *.jpg *.png *.gif; do
	if [[ "${filename}" == *.thumbnail.* ]]; then
		continue
	fi
	echo "${filename}"
	if [[ ! -f "${filename}" ]]; then
		continue
	fi
	extension="${filename##*.}"
	filename_no_extension="${filename%.*}"

	thumbnail_filename="${filename_no_extension}.thumbnail.jpg"
	if [[ -f "${thumbnail_filename}" ]]; then
		continue
	fi
	
	width=$(identify -format '%w' "${filename}")
	height=$(identify -format '%h' "${filename}")

	if (( width > 100 || height > 100 )); then
		convert "${filename}" -resize 100x100 "${thumbnail_filename}"
	fi
done