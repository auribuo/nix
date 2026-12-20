{ pkgs, config, ... }: {
  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix/home/aurelio/nvim";

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    sideloadInitLua = true;
    extraPackages = with pkgs; [
      # LSPs
      lua-language-server
      pyright
      ols
      jdt-language-server
      glsl_analyzer
      texlab
      typescript-language-server
      biome
      vtsls
      vue-language-server
      tailwindcss-language-server
      nil
      rust-analyzer
      ocamlPackages.ocaml-lsp
      vimPlugins.none-ls-nvim
      vscode-langservers-extracted
      just-lsp
      ltex-ls-plus
      oxfmt
      ruff
      asm-lsp

      # Formatters
      ocamlformat
      nixfmt
      black

      # Others
      clang
      clang-tools
      tree-sitter
      wakatime-cli
      fzf
    ];
  };
}
