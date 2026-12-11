# criomos-horizon-config Architecture

`criomos-horizon-config` is the pan-horizon configuration source for
the LiGoldragon CriomOS horizon.

## Direction

This repository exists so pan-horizon identity and temporary network facts live in their own repo rather than being smuggled onto the cluster-authoring surface. It authors the horizon-wide constants (operator identity, DNS suffixes, LAN address pool, reserved subdomain labels) that are NOT per-cluster — the values previously inlined in `goldragon/datom.nota`.

The authoring boundary is sharp: a value belongs here only if another cluster owner would author it differently, `horizon-rs` cannot derive it, and it is not a CriomOS implementation choice. This is not a grab-bag for anything cluster-adjacent. The IPv4 LAN record is an explicit transitional value; replace it with the IPv6-first network design when that lands rather than treating the transitional shape as permanent.

The repository intentionally contains one small typed Datom record:

- `horizon-configuration.datom` -> `horizon-rs::HorizonConfiguration`

The boundary is narrow:

- Cluster repositories author cluster facts.
- This repository authors horizon-wide identity and temporary network
  facts.
- Horizon's typed composer combines this configuration with an explicitly
  supplied `ClusterDefinition` and `HardwareLibrary`, then derives projected views from the single
  resulting `HorizonDefinition`.
- CriomOS owns runtime defaults and implementation catalogs.

The IPv4 LAN record is an explicit transitional value. Keep it as exact
CIDR, gateway, and DHCP-pool data; replace it with the IPv6-first
network design when that lands.
