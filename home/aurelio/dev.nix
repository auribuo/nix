{ ... }:
{
  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      user = {
        name = "Aurelio Buonomo";
        email = "48835871+auribuo@users.noreply.github.com";
        signingKey = "~/.ssh/gitsign.pub";
      };
    };
  };
}
