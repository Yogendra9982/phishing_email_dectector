#!/bin/bash

# ======================================
# PHISHING EMAIL DETECTOR
# ======================================

RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
CYAN="\e[36m"
RESET="\e[0m"

echo -e "${CYAN}"
echo "================================="
echo "   PHISHING EMAIL DETECTOR"
echo "================================="
echo -e "${RESET}"

echo "Paste Email Content:"
echo "Press CTRL+D when finished."
echo

email=$(cat)

score=0

# --------------------------------
# Suspicious Keywords
# --------------------------------

keywords=(
"verify"
"password"
"login"
"bank"
"urgent"
"click"
"account"
"suspended"
"security"
"payment"
"update"
"winner"
"prize"
)

echo
echo "Checking Keywords..."

for word in "${keywords[@]}"
do
    if echo "$email" | grep -iq "$word"
    then
        echo "[!] Found: $word"
        ((score++))
    fi
done

# --------------------------------
# URL Detection
# --------------------------------

echo
echo "Checking URLs..."

if echo "$email" | grep -Eiq "http://|https://|www\."
then
    echo "[!] URL Found"
    ((score+=2))
fi

# --------------------------------
# Email Address Detection
# --------------------------------

if echo "$email" | grep -Eiq "[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}"
then
    echo "[+] Email Address Found"
fi

# --------------------------------
# Result
# --------------------------------

echo
echo "Phishing Score: $score"

if [ "$score" -ge 4 ]
then
    echo -e "${RED}Result: PHISHING EMAIL${RESET}"
else
    echo -e "${GREEN}Result: SAFE EMAIL${RESET}"
fi

# --------------------------------
# Report
# --------------------------------

echo
echo "Generating Report..."

{
echo "========== REPORT =========="
echo "Date: $(date)"
echo "Phishing Score: $score"

if [ "$score" -ge 4 ]
then
    echo "Classification: PHISHING"
else
    echo "Classification: SAFE"
fi

} > phishing_report.txt

echo "Report Saved: phishing_report.txt"
