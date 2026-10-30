# RHIM — Reconfigurable Platform for Electrical Impedance Measurements

**Status: private preparation draft. No public release or project-wide open-source license has been approved yet.**

RHIM is a modular hardware and software platform for electrical impedance data acquisition using tomography, spectroscopy, and tomometry. Interchangeable boards support different measurement configurations.

Maintained by **GeTeA — Grupo de Estudos em Tomografia Elétrica Aplicada**, at the Federal Institute of Santa Catarina (IFSC), Brazil.

Repository: https://github.com/GeTeA-IFSC/RHIM

## Scope

RHIM addresses impedance-based measurements. GeTeA has a broader scope in applied electrical tomography, including capacitance-based tomography; this repository does not claim that RHIM implements ECT.

## Modules

| Module | Role |
|---|---|
| MainBoard | Base electronics and platform interconnection |
| SpectroBoard | Spectroscopy measurement interface |
| multi4067Board | Multiplexed electrode switching using CD74HC4067 devices |
| TomoBoard | Electrode switching using ADG804 devices for tomometry configurations |
| Sensor board, adapters and load-test board | Supporting experimental hardware |

Module descriptions are an initial guide, not a verified compatibility matrix.

## Repository contents

- `hardware/`: native Proteus projects, component lists and manufacturing archives.
- `firmware/`: supplied Arduino sources and firmware archives, retaining version names.
- `mechanical/`: supplied editable models and exported meshes.
- `docs/figures/`: existing schematic, layout and illustration PDFs.
- `docs/GETTING_STARTED.md`: preparation and reproduction status.
- `review/`: source inventory and decisions required before release.
- `LICENSING.md`: licensing status and third-party attribution notes.

Native CAD files require the corresponding design software. PDFs and manufacturing exports are included where present, but were not checked against every native revision.

## Research reference

Adriano Regis, doctoral thesis, UFSC:
[Reconfigurable platform for electrical impedance data acquisition](https://repositorio.ufsc.br/handle/123456789/272050).
The linked title above is an English descriptive label, not a verified official translated title.

## Release preparation

Files have been organized without modifying source bytes. No firmware was compiled or exercised on hardware. Numbered versions are preserved for review and must not be interpreted as validated releases. See the release checklist before attempting reproduction or making the repository public.

## Licensing and contributions

Licensing is being reviewed separately for hardware, software and documentation. Existing third-party credits must be preserved. See [LICENSING.md](LICENSING.md). Contribution procedures will be finalized with the first public release.
