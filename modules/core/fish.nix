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
      watchdns = ''
        if test (count $argv) -eq 0
          echo "Usage: watchdns <hostname>"
          return 1
        end

        set -l target $argv[1]
        set -l old (dig +short $target | string join ' ')

        echo "Watching DNS for $target (checking every 5s)..."
        echo ""

        while true
            set -l ts (date +%T)
            set -l ip (dig +short $target | string join ' ')

            if test -z "$ip"
                set_color red
                echo "[$ts] $target -> No record"
                set_color normal
            else if test "$ip" != "$old"
                set_color -o green
                echo "[$ts] $target -> $ip (CHANGED!)"
                set_color normal
                set old "$ip"
            else
                set_color cyan
                echo "[$ts] $target -> $ip"
                set_color normal
            end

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
