#!/usr/bin/env bash

# getting the folders through declare and getopts
declare -a folders
while getopts 'd:' opt;
    do
        case "${opt}" in 
            d)
                folders+=("${OPTARG}")
                #echo "${opt} - ${OPTARG}"
                ;;
            *)
                break
        esac
 done

# Check for empty arguments/ folders
if [[ "${#folders[@]}" -eq 0 ]];
    then
        echo "No folders have been provided with -d" >&2
        exit 1
fi

# Lets define a threshold in megabytes
threshold=3

for folder in "${folders[@]}";
    do
        read -r size rest < <(du -sm "${folder}")

        if (( size >= threshold ));
            then
                echo "The size of the folder ${folder} is ${size}MB."
        fi

done