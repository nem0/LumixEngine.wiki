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

# Step by step model import

1. Click on Main Menu -> Tools -> Import asset
2. Click on the "Browse" button next to source
3. Select a file (e.g. *.obj) and click "Open"
4. From the combobox below select "Import materials"
5. Check the convert to DDS checkbox
6. Click on the Browse button next to destination
7. Select a directory and click "Select folder"
8. Click on the "Import" button
9. The progressbar should be 100% full and next to it there is "Import successful" displayed. The recently created mesh file is located in the destination directory.

## Animations

The same method can be used to import an animation.

## Materials
There are 3 options when dealing with materials:

1. Ignore materials - Materials are simply ignored, only a mesh is converted. This is convenient when we want to reexport a mesh and keep the old materials.
2. Create materials - LumixEngine's material files are created from scratch to be edited later. This is handy when the source file does not reference any materials
3. Import materials - LumixStudio try to import materials from the source file. Textures are copied to the destination directory.

## Convert to DDS

Check this checkbox if the source textures are not in a format LumixEngine understands. DDS created this way are not compressed and they have no mipmaps therefore it is preferred if these textures are created manually.
