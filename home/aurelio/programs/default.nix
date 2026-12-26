{ ... }:
{
  programs.firefox.enable = true;
  programs.thunderbird.enable = true;
  # TODO: move noctaliarc line to noctalia
  programs.zathura = {
    enable = true;
    extraConfig = ''
      include noctaliarc
      set recolor true
      # set recolor-lightcolor "#1e1e1e"
      # set recolor-darkcolor  "#ffffff"

      set synctex true 
      set synctex-editor-command "texlab inverse-search -i %{input} -l %{line}"

      set selection-clipboard clipboard

      set font "JetBrainsMono NerdFont Mono 10"

      map <A-r> feedkeys ":source<Return>"
    '';
  };
}
