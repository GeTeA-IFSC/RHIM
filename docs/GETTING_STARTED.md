# Getting started — preparation status

This is a source-organizing draft, not a validated assembly manual.

1. Select the hardware revision and corresponding technique board with the maintainers.
2. Match each schematic, BOM and manufacturing export to that revision.
3. Establish the Arduino board target, IDE/toolchain and exact dependency versions.
4. Select a firmware sketch; check sketch/folder naming, local library files and configuration values.
5. Document power rails, jumpers, pin mapping, protocol files, calibration loads and measurement procedure for the selected revision.
6. Compile and perform hardware verification before assigning a release tag.

The project context uses Arduino Mega 2560 and AD5933. This package does not establish a verified build recipe. Original firmware versions and filenames were retained, including nested folders and compressed variants. No automatic renaming, source merging, protocol substitution or dependency installation has been performed.
