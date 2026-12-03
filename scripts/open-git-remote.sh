#!/bin/bash
cd $(tmux run "echo #{pane_current_path}")
url=$(git remote get-url origin)

if [[ "$OSTYPE" == "darwin"* ]]; then
	open $url || echo "Couldn't fetch remote url"
else
	xdg-open $url || echo "Couldn't fetch remote url"
fi
