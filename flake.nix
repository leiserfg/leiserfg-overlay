{
  description = "My home-brew packages";

  inputs.nixpkgs.url = "git+https://github.com/NixOS/nixpkgs?shallow=1&ref=nixos-unstable";

  # inputs.calepin = {
  #   url = "git+https://github.com/vincentarelbundock/calepin?shallow=1";
  #   flake = false;
  # };

  inputs.pytest-language-server = {
    url = "git+https://github.com/bellini666/pytest-language-server?shallow=1";
    flake = false;
  };

  inputs.luciole = {
    url = "git+https://github.com/noctalia-dev/luciole?shallow=1";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  inputs.nimony = {
    url = "git+https://github.com/nim-lang/nimony?shallow=1&submodules=1";
    flake = false;
  };

  inputs.sokol-tools-bin = {
    url = "git+https://github.com/floooh/sokol-tools-bin?shallow=1&dir=bin/linux";
    flake = false;
  };

  inputs.nativenif = {
    url = "git+https://github.com/nim-lang/nativenif?shallow=1&submodules=1";
    flake = false;
  };

  inputs.raddebugger = {
    url = "git+https://github.com/EpicGames/raddebugger?shallow=1";
    flake = false;
  };

  # inputs.hyprland = {
  #   url = "git+https://github.com/hyprwm/Hyprland/?shallow=1";
  #   inputs.nixpkgs.follows = "nixpkgs"; # I don't wanna use the cache
  # };

  outputs =
    {
      self,
      nixpkgs,
      # calepin,
      pytest-language-server,
      nimony,
      sokol-tools-bin,
      nativenif,
      raddebugger,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        system = system;
        overlays = [ self.overlays.default ];
      };
    in
    {
      overlays.default = final: prev: {
        # glslviewer = pkgs.callPackage ./pkgs/glslviewer {
        #   inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
        # };
        # calepin = pkgs.callPackage ./pkgs/calepin { src = calepin; };

        pytest-language-server = pkgs.callPackage ./pkgs/pytest-language-server {
          src = pytest-language-server;
        };

        rbw = prev.rbw.overrideAttrs (old: {
          version = "1.15.0-unstable-2026-11-15";
          src = final.fetchFromGitHub {
            owner = "leiserfg";
            repo = "rbw";
            rev = "c030b89263fa0e5393ae2b2cf4c0bebc2b66bdd8";
            hash = "sha256-h3CwnSiciKIcVVBVsCm6mpsJrF4Xe5r4WR5UOugAHB0=";
          };
          cargoHash = "sha256-iXmdUHPyNzSBd+yayrobbbEdJn7/RJmWrOD3AfEQZuI=";
        });
        # jpegli = pkgs.callPackage ./pkgs/jpgli { };
        # hyprland = inputs.hyprland.packages.x86_64-linux.default;
        eden-emu = pkgs.kdePackages.callPackage ./pkgs/torzu/eden_appimage.nix { };
        nimony = pkgs.callPackage ./pkgs/nimony { src = nimony; };
        nativenif = pkgs.callPackage ./pkgs/nativenif {
          src = nativenif;
          nimony-src = nimony;
        };
        luciole = inputs.luciole.packages.x86_64-linux.default;
        sokol-shdc = pkgs.callPackage ./pkgs/sokol-tools { src = sokol-tools-bin; };
        kcd = pkgs.callPackage ./pkgs/kcd { };
        raddebugger = pkgs.callPackage ./pkgs/raddebugger { src = raddebugger; };
        # wl_shimeji = pkgs.callPackage ./pkgs/wl_shimeji { };
        # wayscriber = pkgs.callPackage ./pkgs/wayscriber { };
        # pixieditor = pkgs.callPackage ./pkgs/pixieditor/package.nix { };
        kitty = pkgs.callPackage ./pkgs/kitty/package.nix { };
        llama-cpp-vulkan = pkgs.callPackage ./pkgs/llama-cpp/package.nix { vulkanSupport = true; };
        stable-diffusion-cpp-vulkan = pkgs.callPackage ./pkgs/stable-diffusion-cpp { vulkanSupport = true; };
        # open-jai = pkgs.callPackage ./pkgs/open-jai { };

      };

      packages.x86_64-linux = rec {
        inherit (pkgs)
          rbw
          # hyprland
          # wayscriber
          eden-emu
          # noctalia_5
          # glslviewer
          # calepin
          pytest-language-server
          nimony
          nativenif
          sokol-shdc
          kcd
          raddebugger
          # jpegli
          # wl_shimeji
          # pixieditor
          kitty
          luciole
          llama-cpp-vulkan
          stable-diffusion-cpp-vulkan
          # open-jai
          ;
        default = nimony;
      };
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.alejandra;
    };
}
