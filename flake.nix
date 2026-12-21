{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

    self.submodules = true;
    submodule.url = "path:submodule";
    submodule.flake = false;
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (system: pkgs: {
      hello = pkgs.runCommand "hello" { } ''
        mkdir -p $out
        cp "${./submodule/file.txt}" $out/file.txt
      '';
    }) inputs.nixpkgs.legacyPackages;
  };
}
