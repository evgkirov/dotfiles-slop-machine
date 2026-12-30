PATH := /opt/homebrew/bin:$(PATH)

.PHONY: bootstrap install upgrade outdated edit

# Installs Homebrew if it is missing
bootstrap:
	@command -v brew >/dev/null 2>&1 || /bin/bash -c "$$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

install:
	brew bundle install
	brew bundle cleanup --force

upgrade:
	brew update
	brew upgrade
	$(MAKE) install

outdated:
	brew outdated

edit:
	vim .
