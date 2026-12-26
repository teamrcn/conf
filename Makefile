sublimedir = "$(HOME)/Library/Application Support/Sublime Text/Packages/User"

.PHONY: install
install:
	cp -nv .gitconfig ~/
	cp -nv .gitignore ~/
	cp -nv .screenrc ~/
	cp -nv .vimrc ~/
	cp -nv .zshrc ~/
	cp -nv .tigrc ~/
	mkdir -p ~/.ssh
	cp -nv ssh.config ~/.ssh/config

	mkdir -p $(sublimedir)
	cp -nv subl/*       $(sublimedir)

	test -d ~/.vim/bundle/Vundle.vim || git clone https://github.com/gmarik/Vundle.vim.git ~/.vim/bundle/Vundle.vim
	vim +PluginInstall +qall
	diff -w .gitconfig ~/.gitconfig || true
	diff -w .gitignore ~/.gitignore || true
	diff -w .screenrc ~/.screenrc || true
	diff -w .vimrc ~/.vimrc || true
	diff -w .zshrc ~/.zshrc || true
	diff -w .tigrc ~/.tigrc || true


	mkdir -p ~/.vim/syntax
	cp vim/text.vim ~/.vim/syntax


.PHONY: utc
utc:
	sudo ln -sf /usr/share/zoneinfo/UTC /etc/localtime

.PHONY: est
est:
	# sudo systemsetup -listtimezones
	sudo systemsetup -settimezone America/New_York
