#!/usr/bin/env bash

load_question(){
    local contents
    local num_questions
    local question_index
    local question

    contents=$(cat ./trivia.json)
    num_questions=$(echo "${contents}" | jq '.results | length')

    # Lets select random questions
    (( question_index = RANDOM % num_questions ))
    
    # retrieving the random question
    question=$(echo "${contents}" | jq ".results[${question_index}]")

    echo "${question}" | jq -r '.question'
    echo "${question}" | jq -r '.correct_answer'
    echo "${question}" | jq -r '.incorrect_answers[0]'

    # handling null values
    local incorrect_answer_1
    incorrect_answer_1=$(echo "${question}" | jq -r '.incorrect_answers[1]')
    [[ "${incorrect_answer_1}" != 'null' ]] && echo "${incorrect_answer_1}";

    local incorrect_answer_2
    incorrect_answer_2=$(echo "${question}" | jq -r '.incorrect_answers[2]')
    [[ "${incorrect_answer_2}" != 'null' ]] && echo "${incorrect_answer_2}";

}


# Making the quiz interactive
ask_question(){
    local question="$1"
    local correct_answer="$2"
    local incorrect_answer_0="$3"
    local incorrect_answer_1="$4"
    local incorrect_answer_2="$5"
    local answers

    # randomising the answers
    answers=$(echo -e "${correct_answer}\n${incorrect_answer_0}"\
                       "\n${incorrect_answer_1}\n${incorrect_answer_2}"\
                        | sort -R)

    # replacing occurrences of '&quot;' with '"' in the question
    echo "${question//'&quot;'/'"'}"

    # Setting the IFS variable to '\n' to split answers so they don't appear together
    IFS=$'\n'
    # Answer options:
    select answer in ${answers};
    do
        if [[ "${answer}" == "${correct_answer}" ]];
            then 
                echo "${answer} is correct! Well done!"
                return 0
        else
                echo "${answer} is not correct. Unlucky!"
                return 1
        fi

    done

}


# Creating the main function to call multiple functions
main(){
    local question
    local correct_answer
    local incorrect_answer_0
    local incorrect_answer_1
    local incorrect_answer_2

    # Note the read command, reads a single line by default.
    # Thus we use multiple 'read' commands to read multiple lines
    {
    read -r question
    read -r correct_answer
    read -r incorrect_answer_0
    read -r incorrect_answer_1
    read -r incorrect_answer_2
    }< <(load_question)    # The '-r' here disables special meaning of '\' just incase the question ends with it

    # Passing arguments to the function
    ask_question "${question}"\
                 "${correct_answer}"\
                 "${incorrect_answer_0}"\
                 "${incorrect_answer_1}"\
                 "${incorrect_answer_2}"
}


# Invoking the main function
# the '@' argument takes all the arguments that our bash file has been invoked with
# and copies them over and passes them to the main function
# so if our bash script was called with an argument such as $1, it would still be available here
main "$@"
