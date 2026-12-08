#!/bin/bash

# Define colors using ANSI escape codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
MAGENTA='\033[0;35m'
WHITE='\033[0;37m'
BOLD='\033[1m'
RESET='\033[0m'

# Maximum wrong attempts per question
MAX_ATTEMPTS=3

# Function to generate format hint from answer
generate_format_hint() {
    local answer="$1"
    local hint=""
    local char
    
    for (( i=0; i<${#answer}; i++ )); do
        char="${answer:$i:1}"
        case "$char" in
            [0-9]) hint+="*" ;;
            [a-zA-Z]) hint+="*" ;;
            " ") hint+=" " ;;
            *) hint+="$char" ;;
        esac
    done
    
    echo "$hint"
}

# Define a list of questions, expected answers, and responses
questions=(
    "What is the SHA-256 of this file?"
    "What malware family is it?"
    "What type of malware is it?"
    "What legitimate Windows tool’s name does the file claim as its original filename?"
    "What file extension is appended to the encrypted files?"
    "What is the name of the ransom note text file dropped on the victim’s machine?"
    "What is the MITRE ATT&CK technique ID for the main action of this malware?"

)

answers=(
    "ed01ebfbc9eb5bbea545af4d01bf5f1071661840480439c6e5babe8e080e41aa"    
    "WannaCry"
    "Ransomware"
    "diskpart.exe"
    ".WNCRY"
    "@Please_Read_Me@.txt"
    "T1486"





)

# Function to ask a question and verify the answer
ask_question() {
    local question="$1"
    local correct_answer="$2"
    local question_num="$3"
    local total_questions="$4"
    local user_answer
    local attempts=0
    local format_hint=$(generate_format_hint "$correct_answer")

    while [ $attempts -lt $MAX_ATTEMPTS ]; do
        echo -e "${MAGENTA}[Question $question_num/$total_questions] ${question}${WHITE}${RESET}"
        echo -e "${YELLOW}Format: ${format_hint}${RESET}"
        echo -e "${WHITE}> \c"
        read -r user_answer
        user_answer="${user_answer//$'\r'/}"                              # strip CR (Windows/some clients)
        user_answer="${user_answer#"${user_answer%%[![:space:]]*}"}"      # trim leading spaces
        user_answer="${user_answer%"${user_answer##*[![:space:]]}"}"      # trim trailing spaces

        # Convert both answers to lowercase for case-insensitive comparison
        if [ "${user_answer,,}" == "${correct_answer,,}" ]; then
            echo -e "${GREEN}[+] Correct!${RESET}\n"
            return 0
        else
            attempts=$((attempts + 1))
            if [ $attempts -lt $MAX_ATTEMPTS ]; then
                echo -e "${RED}[-] Wrong Answer. Attempt $attempts/$MAX_ATTEMPTS${RESET}\n"
            else
                echo -e "${RED}[-] Too many wrong attempts. Connection closing...${RESET}"
                exit 1
            fi
        fi
    done
}

# Main function
main() {
    local total_questions=${#questions[@]}
    
    echo -e "\n${YELLOW}Answer all the questions and you'll get the flag. Good Luck !! :3\n${RESET}"

    # Loop through each question and answer it
    for i in "${!questions[@]}"; do
        local question_num=$((i + 1))
        ask_question "${questions[$i]}" "${answers[$i]}" "$question_num" "$total_questions"
    done

    # Once all questions are answered correctly, display the flag
    echo -e "${BLUE}${BOLD}cr4ckout{g00d_J0B_l1ttl3_thr34t_4n4ly5t!!}${RESET}"
}

# Call the main function
main
