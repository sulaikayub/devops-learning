#!/bin/bash

# Check if bash_demo directory exists, if not, create directory

if [[ ! -d "bash_demo" ]]; then
	mkdir "bash_demo"
	echo "Directory 'bash_demo' created."
fi

cd "bash_demo"

# Write a file called demo.txt with the current date, then display contents

if [[ ! -f "demo.txt" ]];
then
	echo "File 'demo.txt' created."
	echo "This file was created by a Bash script on $(date +%Y-%m-%d)" > demo.txt

fi

echo -n "File contents: "
cat "demo.txt"
