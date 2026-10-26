{ ... }:
{
  programs.fish = {
    enable = true;
    shellAliases = {
      l = "eza -l";
      ll = "eza -al";
      lg = "lazygit";
      cat = "bat";
      tree = "eza -T";
      fetch = "fastfetch";
      vim = "nvim";
      k = "kubectl";
    };

    shellAbbrs = {
      hms = "home-manager switch --flake ~/dotfiles";
      kcd = "kubectl config set-context --current --namespace";
    };
    functions = {
      # Function name
      watchdns = ''
        if test (count $argv) -eq 0
          echo "Usage: watchdns <hostname>"
          return 1
        end

        while true
          dig +short $argv[1]
          sleep 5
        end
      '';
    };
    interactiveShellInit = ''
      set fish_greeting
      set fish_color_param blue
      # macOS GUI apps don't inherit the shell PATH — ensure Nix paths are available
      fish_add_path --prepend ~/.nix-profile/bin /nix/var/nix/profiles/default/bin
    '';
  };
}
