LumixEngine uses its own format for models and animations, however artists export their work in some different format (.blend, .max, .3ds, .obj, ...). To use these assets we must convert (import) them first. 

# Import asset dialog

![et2](https://cloud.githubusercontent.com/assets/153526/10145664/b4451732-6624-11e5-8999-e10d3547e8a6.png)

We can import an asset using Import asset dialog. This dialog can be displayed by Main Menu -> Tools -> Import asset.

# Supported formats
Right now only following formats can be imported:

1. [All formats supported by Assimp](http://assimp.sourceforge.net/main_features_formats.html), i.e. Blender 3D, Wavefront OBJ, Collada, 3ds Max 3DS and many more
2. Images: jpeg, dds, tga, png, bmp, psd, gif, hdr, pic, pnm - however not every feature of every format is supported.

# Blender export script
There are [python scripts for blender in data in directory exporters](https://github.com/nem0/lumixengine_data/tree/master/exporters). 

# Step by step model import

1. Click on Main Menu -> Tools -> Import asset
2. Normals are generated if the objects has none. They are flat if the "Smooth normals" checkbox is not checked, smooth otherwise.
3. Click on the "..." button next to source
4. Select a file (e.g. *.obj) and click "Open"
5. Check "Import materials"
6. Check "Convert to DDS"
7. Click on the "..." button next to "Output directory"
8. Select a directory and click "Select folder"
9. Click on the "Convert" button
10. The recently created mesh file is located in the destination directory.

## Animations and physics

The same method can be used to import an animation or physics.

## Convert to DDS

Check this checkbox if the source textures are not in a format LumixEngine understands. DDS created this way are not compressed and they have no mipmaps therefore it is preferred if these textures are created manually.
