if (( RANDOM % 4096 == 0 )); then
    echo -e "\033[33momg omg omg u got a shiny pokemon aaaa\033[0m"
    pokeget random --shiny
else
    pokeget random
fi

alias rb='sudo nixos-rebuild switch --flake /home/larry/.config/nixos#nixos'
alias nc='cd ~/.config/nixos'

anime() {
  cd ~/projects/animpv
  nix develop --command npm run dev
  exit
}
. "$HOME/.local/share/../bin/env"