# criomos-horizon-config

`horizon-configuration.datom` authors the horizon-wide `HorizonConfiguration`:
the internal domain configuration and the available generic Live installers.
It contains no cluster membership, users, trust, providers, private material,
or cluster-local node definitions.

`lib.composeHorizonDefinition` is a parameterized Nix derivation. A caller
passes explicit immutable `configuration`, `cluster`, `hardwareLibrary`, and `horizonCompose`
inputs; it invokes Horizon's typed composer and emits an output directory with
one canonical child, `horizon-definition.datom`. Use
`lib.horizonDefinitionPath definition` for that child when passing Lojix its
one proposal source. The function does not pin a cluster, inspect sibling
paths, or resolve secret references. A deployment passes that produced file as
its one proposal source, while its local secret authority remains a separate
runtime input.
