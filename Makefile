.PHONY: deploy init clean

DOTFILES := config local/bin zshenv

deploy:
	@$(foreach val, $(DOTFILES), mkdir -p $(dir $(HOME)/.$(val)) && ln -sFfnv $(abspath $(val)) $(HOME)/.$(val) &&) true

init: deploy
	@local/bin/init-macos
	@local/bin/init-homebrew
	@local/bin/init-mackup
	@local/bin/init-zsh
	@local/bin/init-mise
	@local/bin/init-nvim

clean:
	@-find $(addprefix $(HOME)/.,$(DOTFILES)) -maxdepth 0 -type l -print -delete
