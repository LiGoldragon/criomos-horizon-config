{
  description = "External HorizonConfiguration and parameterized typed composition";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }: {
    lib = {
      composeHorizonDefinition = {
        system,
        horizonCompose,
        configuration,
        cluster,
        hardwareLibrary,
      }:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        pkgs.runCommand "horizon-definition" {
          nativeBuildInputs = [ horizonCompose ];
        } ''
          mkdir -p "$out"
          horizon-compose "Compose.{ ${configuration} ${cluster} ${hardwareLibrary} }" > "$out/horizon-definition.datom"
        '';

      horizonDefinitionPath = definition: "${definition}/horizon-definition.datom";
    };
  };
}
