#!/bin/bash

backup_dir="backup_$(date +%Y-%m-%d_%H-%M)"

read -p "Enter source directory: " directory

if [[ ! -d "$directory" ]]; then
	
	echo "Directory doesn't exist"
	exit 1
fi

if [[ ! -d "$backup_dir" ]]; then

	mkdir "$backup_dir"
	echo "Backup directory created: $backup_dir"
else
	echo "Backup directory already exists."
fi

echo "Copying .txt files..."
cp "$directory"/*.txt "$backup_dir"


count="$(ls "$backup_dir" | wc -l)"
echo "Backup complete! Files backed up: $count"
