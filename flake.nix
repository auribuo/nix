{
  description = "auribuo's nixos config";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    umbriel = {
      url = "github:noctalia-dev/umbriel";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    luciole = {
      url = "github:noctalia-dev/luciole";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    qtengine = {
      url = "github:kossLAN/qtengine";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    foundryvtt = {
      url = "github:DjLeChuck/nixos-foundryvtt";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    whatly = {
      url = "path:./thirdparty/whatly";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    xmclib = {
      url = "path:./thirdparty/XMClib/";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    pob-redux = {
      url = "path:./thirdparty/pob-redux/";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      umbriel,
      whatly,
      luciole,
      qtengine,
      xmclib,
      sops-nix,
      foundryvtt,
      pob-redux,
      ...
    }@inputs:
    let
      mkHost =
        {
          hostname,
          system ? "x86_64-linux",
          extraModules ? [ ],
        }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs hostname; };
          modules = [
            ./hosts/common.nix
            ./hosts/${hostname}/configuration.nix
            ({ ... }: { networking.hostName = hostname; })

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                users.aurelio = import ./home/aurelio;
                backupFileExtension = "backup";
                extraSpecialArgs = { inherit inputs; };
              };
            }
            sops-nix.nixosModules.sops
          ]
          ++ extraModules;
        };
    in
    {
      nixosConfigurations = {
        VINCI = mkHost {
          hostname = "VINCI";
          extraModules = [
            umbriel.nixosModules.default
            luciole.nixosModules.default
            qtengine.nixosModules.default
            xmclib.nixosModules.default
            foundryvtt.nixosModules.default
            pob-redux.nixosModules.default
          ];
        };
        FRANKY = mkHost {
          hostname = "FRANKY";
          extraModules = [
            umbriel.nixosModules.default
            luciole.nixosModules.default
            qtengine.nixosModules.default
            pob-redux.nixosModules.default
            xmclib.nixosModules.default
          ];
        };
      };
      templates = import ./templates/default.nix;
    };
}
