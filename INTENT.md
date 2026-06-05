# INTENT — criomos-horizon-config

*What the psyche has explicitly intended for this project.
Synthesised from psyche statements and applicable workspace
constraints; not embellished. `ARCHITECTURE.md` says what this
repo IS; this file says what the psyche wants it to BE.*

## Purpose

`criomos-horizon-config` is the pan-horizon configuration source
for the LiGoldragon CriomOS horizon. It authors the horizon-wide
identity and temporary network facts that are NOT per-cluster — the
constants previously inlined in `goldragon/datom.nota` (operator
identity, DNS suffixes, the LAN address pool, reserved subdomain
labels). It exists so pan-horizon config lives in its own repo
rather than being smuggled onto the cluster-authoring surface.

## Constraints — the narrow boundary

- **The repo intentionally contains one small NOTA record.**
  `horizon.nota` → `horizon-rs::HorizonProposal`. Keep it small;
  this is not a grab-bag for anything that happens to be
  cluster-adjacent.
- **The authoring boundary is sharp.** Cluster repositories author
  *cluster facts*; this repository authors *horizon-wide identity
  and temporary network facts*; `horizon-rs` derives projected
  views from both; CriomOS owns runtime defaults and implementation
  catalogs. A value that another cluster owner would author
  differently, or that horizon can derive, or that is a CriomOS
  implementation choice, does NOT belong here. (The same
  variability / authority / non-derivable test horizon-rs applies
  to `ClusterProposal`.)
- **NOTA is the data format.** The pan-horizon config is a NOTA
  record consumed by `horizon-rs`. Per the workspace NOTA
  discipline (`primary/ESSENCE.md`).

## Anti-patterns — explicitly not to do

- **The IPv4 LAN record is an explicit transitional value.** Keep
  it as exact CIDR, gateway, and DHCP-pool data; replace it with
  the IPv6-first network design when that lands. Do not treat the
  transitional IPv4 shape as the permanent network model.

## Scope — today

Introduced on the `horizon-leaner-shape` feature arc as the
pan-horizon constants split. Consumed by `horizon-rs` to derive
cluster domains, router SSID, LAN CIDR/DHCP pool, resolver listen
addresses, and tailnet base from cluster facts plus these
horizon-wide facts. Per `primary/protocols/active-repositories.md`
§"Replacement Stack".

*Source statements live in Spirit intent records and the project's
`ARCHITECTURE.md`. Workspace-shape intent stays in
`primary/INTENT.md`.*
