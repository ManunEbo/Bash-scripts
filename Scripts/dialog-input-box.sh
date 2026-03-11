#!/usr/bin/env bash

while true;
    do
        name=$(dialog --keep-tite --title 'Important input' --backtitle 'Course signup'  --inputbox 'Please enter the name: ' 0 0 2>&1 >/dev/tty)

        # breaking if the exit code is not 0
        if [[ $? -ne 0 ]];
            then
                break
        fi

        # alternative application of exit codes
        # dialog_success=$?
        # if (( dialog_success != 0 ));
        #     then
        #         break
        # fi

        #skip empty name variables
        if [[ -n "${name}" ]];
            then
                echo "${name}" >> students.txt
                echo "The list of students consists of:"
                cat students.txt
        fi

        dialog --keep-tite --yesno 'Do you want to continue?' 0 0
        yesno_success=$?

        if (( yesno_success != 0 ));
            then
            break
        fi
done