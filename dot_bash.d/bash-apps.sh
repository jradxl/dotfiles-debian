echo ""
echo "Showing versions of all installed Apps..."

#20261218c

[[ $(command -v g ) ]] && echo "Installed G (voidint Goland Version Manager version: $(g --version | grep version | tr '\n' ' ')"
[[ -s "${HOME}/.g/env" ]] && \. "${HOME}/.g/env"  # g shell setup

echo ""

NVM_DIR="$HOME/.nvm"
export NVM_DIR="$HOME/.nvm"

if [[ -s "$NVM_DIR/nvm.sh" ]]; then
	\. "$NVM_DIR/nvm.sh"  # This loads nvm
fi

if [[ -s "$NVM_DIR/bash_completion" ]]; then
    \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
fi

if [[ $(command -v nvm) ]]; then
    echo "NVM already installed"
	
	if [[ $(command -v node) ]]; then
		echo "NODE already installed"
	else
		echo "Installing NODEjs"
		nvm install node --latest-npm
	fi
	echo "Installed NODE version: $(node --version)"
	echo "Installed NPM version:  $(npm --version)"
else
    echo "NVM is not installed."
fi

