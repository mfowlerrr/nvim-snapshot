find ./local-start-nvim/ -name ".git" -type d -exec rm -rf {} +
find ./local-share-nvim/ -name ".git" -type d -exec rm -rf {} +
find ./local-state-nvim/ -name ".git" -type d -exec rm -rf {} +

find ./local-start-nvim/ -name ".gitignore" -type f -exec rm -f {} +
find ./local-share-nvim/ -name ".gitignore" -type f -exec rm -f {} +
find ./local-state-nvim/ -name ".gitignore" -type f -exec rm -f {} +

