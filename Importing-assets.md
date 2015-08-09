LumixEngine uses its own format for models and animations, however artists export their work in some different format (.blend, .max, .3ds, .obj, ...). To use these assets we must convert (import) them first. 

# Import asset dialog

![Import asset dialog](https://raw.githubusercontent.com/nem0/LumixEngine/gh-pages/images/import_asset_dialog.png)

We can import an asset using Import asset dialog. This dialog can be displayed two ways:

1. Main Menu -> Tools -> Import asset
2. Context menu in the asset browser -> Import asset

![Asset browser's context menu - Import asset](https://raw.githubusercontent.com/nem0/LumixEngine/gh-pages/images/asset_browser_import_asset.png)

# Supported formats
Right now only following formats can be imported:

1. [All formats supported by Assimp](http://assimp.sourceforge.net/main_features_formats.html), i.e. Blender 3D, Wavefront OBJ, Collada, 3ds Max 3DS and many more
2. Images: dds, gif, jpeg, svg, tga, tiff, bmp, webp, ico

# Blender export script
There are [python scripts for blender in data in directory exporters](https://github.com/nem0/lumixengine_data/tree/master/exporters). 

# Step by step model import

1. Click on Main Menu -> Tools -> Import asset
2. Click on the "Browse" button next to source
3. Select a file (e.g. *.obj) and click "Open"
4. Check "Import materials"
5. Check "Convert to DDS"
6. Click on the Browse button next to destination
7. Select a directory and click "Select folder"
8. Click on the "Import" button
9. The progressbar should be 100% full and next to it there is "Done." displayed. The recently created mesh file is located in the destination directory.

## Animations and physics

The same method can be used to import an animation or physics.

## Convert to DDS

Check this checkbox if the source textures are not in a format LumixEngine understands. DDS created this way are not compressed and they have no mipmaps therefore it is preferred if these textures are created manually.
