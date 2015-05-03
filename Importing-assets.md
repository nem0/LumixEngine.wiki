LumixEngine uses its own format for models and animations, however artists export their work in some different format (.blend, .max, .3ds, .obj, ...). To use these assets we must convert (import) them first. 

# Import asset dialog

![Import asset dialog](https://raw.githubusercontent.com/nem0/LumixEngine/gh-pages/images/import_asset_dialog.png)

We can an asset using Import asset dialog. This dialog can be displayed two ways:

1. Main Menu -> Tools -> Import asset
2. Context menu in the asset browser -> Import asset

![Asset browser's context menu - Import asset](https://raw.githubusercontent.com/nem0/LumixEngine/gh-pages/images/asset_browser_import_asset.png)

# Supported formats
Right now only following formats can be imported:
1. Wavefront OBJ
2. Blender files if blender is installed

# Blender export script
There are python scripts for blender in data in directory exporters. 