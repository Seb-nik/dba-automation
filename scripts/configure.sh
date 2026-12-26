#!/usr/bin/env bash

config="${1:-config/database.conf}"

printf "%s\n" "$config"


if [[ ! -f "$config" || ! -r "$config" ]]; then
	echo "File not readable" >&2
	exit 1
fi


if [[ -f "$config" && -r "$config" ]]; then

	echo "Config change started..."
	mkdir -p backups || exit 1

	sed -i.bak 's/^log_level=.*/log_level=WARNING/' "$config" || exit 1
	mv "$config.bak" backups/database-before.conf || exit 1
	echo "Config change finished"
	grep '^log_level=' "$config"
fi
