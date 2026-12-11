#!/bin/zsh
#
# Clears every Rectangle shortcut that isn't listed in config.json.
#
# Run this AFTER importing config.json. On import, Rectangle removes any
# shortcut missing from the file, and a removed shortcut falls back to
# Rectangle's built-in default. A cleared shortcut has to be stored as an
# empty value instead, which the config file can't express.

set -euo pipefail

config=${0:A:h}/config.json
domain=com.knollsoft.Rectangle

# Every action that has a built-in default shortcut, plus the Todo mode keys.
actions=(
	bottomHalf bottomLeft bottomRight center centerThird centerTwoThirds
	firstThird firstTwoThirds larger lastThird lastTwoThirds leftHalf maximize
	maximizeHeight nextDisplay previousDisplay reflowTodo restore rightHalf
	smaller toggleTodo topHalf topLeft topRight
)

# Quit first, so Rectangle doesn't overwrite these changes on its way out.
if pgrep -xq Rectangle; then
	osascript -e 'quit app "Rectangle"'
	while pgrep -xq Rectangle; do sleep 0.2; done
fi

for action in $actions; do
	if ! plutil -extract "shortcuts.$action" json -o /dev/null "$config" 2>/dev/null; then
		defaults write $domain $action -dict
		print "Cleared $action"
	fi
done

open -a Rectangle
