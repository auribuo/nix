{ ... }:
let
  codeIcons = {
    python = " ";
    dotnet = " ";
    go = " ﳑ ";
    haskell = "  ";
    java = "  ";
    julia = "  ";
    node = "  ";
    ocaml = "  ";
    rust = "  ";
  };
  mkSegment =
    {
      template,
      type,
      foreground ? "blue",
      foreground_templates ? [ ],
      background ? "transparent",
      style ? "plain",
      cache_duration ? "none",
      properties ? { },
    }:
    {
      inherit template;
      inherit type;
      inherit foreground;
      inherit foreground_templates;
      inherit background;
      inherit style;
      properties = properties // {
        inherit cache_duration;
      };
    };
  mkLangSegment =
    {
      type,
      extraTempPfx ? "",
      template ? "${codeIcons.${type}}${extraTempPfx}{{ .Full }}",
    }:
    mkSegment {
      inherit type;
      inherit template;
    };
in
{
  programs.oh-my-posh = {
    enable = true;
    enableFishIntegration = true;
    settings = {
      "$schema" = "https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/schema.json";
      version = 3;
      console_title_template = "{{ .Shell }}{{ if .Root }} (root) {{ end }} :: {{ .PWD }}";
      final_space = true;
      secondary_prompt = {
        template = "{{ if .Root }}(root){{ end }}❯❯ ";
        foreground = "magenta";
        background = "green";
      };
      transient_prompt = {
        template = "{{ if .Root }}(root){{ end }}❯ ";
        background = "transparent";
        foreground_templates = [
          "{{ if gt .Code 0 }}red{{ end }}"
          "{{ if eq .Code 0 }}green{{ end }}"
        ];
      };
      blocks = [
        {
          type = "prompt";
          alignment = "left";
          newline = true;
          segments = [
            (mkSegment {
              type = "path";
              template = "{{ .Path }}";
              properties.style = "full";
            })
            (mkSegment {
              type = "git";
              template = " {{ .HEAD }}{{ if or (.Working.Changed) (.Staging.Changed) }}*{{ end }} <cyan>{{ if gt .Behind 0 }}⇣{{ end }}{{ if gt .Ahead 0 }}⇡{{ end }}</>";
              foreground = "p:grey";
              properties = {
                branch_icon = "";
                commit_icon = "@";
                fetch_status = true;
              };
            })
            (mkSegment {
              type = "nix-shell";
              template = " (󱄅-{{ .Type }})";
            })
          ];
        }
        {
          type = "rprompt";
          overflow = "hidden";
          segments = [
            (mkSegment {
              type = "python";
              template = " {{ if .Venv }}{{ .Venv }} {{ end }}{{ .Full }} ";
              properties.display_mode = "context";
            })
            (mkLangSegment { type = "dotnet"; })
            (mkLangSegment { type = "go"; })
            (mkLangSegment { type = "haskell"; })
            (mkLangSegment { type = "java"; })
            (mkLangSegment { type = "julia"; })
            (mkLangSegment { type = "node"; })
            (mkLangSegment { type = "ocaml"; })
            (mkLangSegment { type = "rust"; })
            (mkSegment {
              type = "executiontime";
              template = "{{ .FormattedMs }}";
              foreground = "yellow";
              properties.threshold = 5000;
            })
          ];
        }
        {
          type = "prompt";
          alignment = "left";
          newline = true;
          segments = [
            (mkSegment {
              type = "text";
              template = "{{ if .Root }}(root){{ end }}❯";
              foreground_templates = [
                "{{ if gt .Code 0 }}red{{ end }}"
                "{{ if eq .Code 0 }}green{{ end }}"
              ];
            })
          ];
        }
      ];
    };
  };
}
