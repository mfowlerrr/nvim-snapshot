echo "Getting ~/.config/nvim"
rm -rf config-nvim 
cp -r ~/.config/nvim config-nvim 

echo "Getting ~/.local/start/nvim"
rm -rf local-start-nvim 
cp -r ~/.local/start/nvim local-start-nvim

echo "Getting ~/.local/share/nvim"
rm -rf local-share-nvim 
cp -r ~/.local/share/nvim local-share-nvim

echo "Getting ~/.local/state/nvim"
rm -rf local-state-nvim 
cp -r ~/.local/state/nvim local-state-nvim

./remove-submodule-git-folder.sh
