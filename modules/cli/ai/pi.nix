{ ... }:
{
  # Model selection:
  #  - inside ~/code/verti (or a subdirectory): github-copilot/gpt-6-luna
  #  - inside ~/code/fcb (or any subdirectory): Mammouth; without a key, warn
  #    and only start pi after explicit confirmation (default model)
  #  - otherwise the cheap Mammouth model when a Mammouth key is available
  #  - otherwise the default in ~/.pi/agent/settings.json
  programs.zsh.initContent = ''
    pi() {
      case "$1" in
        install|remove|uninstall|update|list|config|auth|mcp)
          command pi "$@"
          return
          ;;
      esac
      if [[ "$PWD" == "$HOME/code/fcb" || "$PWD" == "$HOME/code/fcb/"* ]]; then
        if [[ -z "$MAMMOUTH_API_KEY" ]]; then
          print -u2 "WARNING: MAMMOUTH_API_KEY is not set (required in ~/code/fcb)."
          print -u2 "pi would start with the default model instead of Mammouth."
          if ! read -q "REPLY?Start pi anyway? [y/N] "; then
            print -u2 ""
            return 1
          fi
          print -u2 ""
          command pi "$@"
          return
        fi
        command pi --model mammouth/glm-5.3-flash "$@"
      elif [[ "$PWD" == "$HOME/code/verti" || "$PWD" == "$HOME/code/verti/"* ]]; then
        command pi --model github-copilot/gpt-6-luna "$@"
      elif [[ -n "$MAMMOUTH_API_KEY" ]]; then
        command pi --model mammouth/glm-5.3-flash "$@"
      else
        command pi "$@"
      fi
    }
  '';
}
