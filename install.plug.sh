#!/usr/bin/env bash

cd "$(dirname $0)"

mkdir -p "${HOME}/.config/nvim"
mkdir -p "${HOME}/.local/share/nvim/site"

DIR=$(pwd)
echo $DIR

ln -sfn "${DIR}" ~/.vim
ln -sfn "${DIR}/plug.vimrc" ~/.vimrc
ln -sfn "${DIR}/plug.vimrc" ~/.config/nvim/init.vim
ln -sfn "${DIR}/linux.gvimrc" ~/.gvimrc
ln -sfn "${DIR}/pack" "${HOME}/.local/share/nvim/site/pack"

mkdir -p ~/.vim/tmp/backup ~/.vim/tmp/swap ~/.vim/tmp/undo

if [ ! -e ~/.vim/autoload/plug.vim ]; then
    # curl -fLo ~/.vim/autoload/plug.vim https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
    curl -fLo ~/.vim/autoload/plug.vim https://cdn.jsdelivr.net/gh/junegunn/vim-plug@master/plug.vim
    vim -c PlugInstall -c qa
else
    vim -c PlugUpdate -c qa
fi
