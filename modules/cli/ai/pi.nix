{ ... }:
{
  # Use the cheap Mammouth model by default when a Mammouth key is available,
  # otherwise fall back to the default in ~/.pi/agent/settings.json.
  programs.zsh.initContent = ''
    pi() {
      case "$1" in
        install|remove|uninstall|update|list|config|auth|mcp)
          command pi "$@"
          return
          ;;
      esac
      if [[ -n "$MAMMOUTH_API_KEY" ]]; then
        command pi --model mammouth/glm-5.3-flash "$@"
      else
        command pi "$@"
      fi
    }
  '';
}
