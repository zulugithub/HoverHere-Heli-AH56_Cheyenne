<!-- hoverhere-header begin: written by create_repositories.py -->
# HoverHere-Heli-AH56_Cheyenne

Source files of the AH-56 Cheyenne helicopter for [HoverHere](https://github.com/zulugithub/HoverHere),
an RC helicopter simulator.

![AH-56 Cheyenne](005_Parameter/AH56_Cheyenne_preview_image.jpg)
<!-- hoverhere-header end -->

| Folder | Content |
|---|---|
| `001_Documents` | `SOURCES.md` with links to reference material (the material itself is kept in a private repository) |
| `002_3D_Model` | the `.blend` file and its textures (all paths relative) |
| `003_Audio` | sounds |
| `004_Pack` | exporter output, not committed (published as a release) |
| `005_Parameter` | physics parameter sets |
| `006_Measurements` | flight measurements (placeholder) |

The `.blend` file links shared parts from `HoverHere-Heli-Common` with relative paths, so clone all HoverHere
repositories side by side into one folder.

Photoshop files are stored as 7-Zip archives `*.psd.7z`: run `unzip_psds.bat` after cloning to unpack them (existing `.psd` files are kept).

## License

Copyright (c) zulugithub.

The 3D models, textures, sounds and parameter files in this repository are licensed under the
[Creative Commons Attribution-NonCommercial 4.0 International License (CC BY-NC 4.0)](https://creativecommons.org/licenses/by-nc/4.0/),
see `LICENSE.txt`. Parts made by third parties keep their own licence; they are listed in `CREDITS.md`.
The HoverHere game itself is licensed separately (GPLv3).

Product names are trademarks of their owners. This project is not affiliated with the manufacturers.
