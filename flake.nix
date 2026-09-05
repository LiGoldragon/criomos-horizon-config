{
  description = "External HorizonConfiguration and parameterized typed composition";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }: {
    lib.composeHorizonDefinition = {
      system,
      horizonCompose,
      configuration,
      cluster,
    }:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      pkgs.runCommand "horizon-definition.datom" {
        nativeBuildInputs = [ horizonCompose ];
      } ''
        horizon-compose "Compose.{ ${configuration} ${cluster} }" > "$out"
      '';
  };
}
