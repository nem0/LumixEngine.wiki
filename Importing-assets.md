LumixEngine uses its own format for models and animations, however artists export their work in some different format (.blend, .max, .3ds, .obj, ...). To use these assets we must convert (import) them first. 

# Import asset dialog

![import_asset](https://cloud.githubusercontent.com/assets/153526/12404770/d85c4f6a-be3e-11e5-828f-b9c3e8c55099.png)

We can import an asset using Import asset dialog. This dialog can be displayed by Main Menu -> Tools -> Import asset.

# Supported formats
Right now only following formats can be imported:

1. [All formats supported by Assimp](http://assimp.sourceforge.net/main_features_formats.html), i.e. Blender 3D, Wavefront OBJ, Collada, 3ds Max 3DS and many more
2. Images: jpeg, dds, tga, png, bmp, psd, gif, hdr, pic, pnm - however not every feature of every format is supported.

# Level of detail

Each model can consist of several meshes and each mesh can have different level of detail. A game object can have visible only meshes with same level of detail. Level of detail is determined from the name of the mesh. The format is as follows:

**name**_**factor**_LOD**level** 

* name - is any descriptive name and has no effect on LOD
* factor - is a factor of LOD - Right now it is maximal distance a LOD is visible. If factor is not present, the distance is unlimited.
* level - Single game object can have visible only meshes with same level. These must start from 0 and every level from 0 to the last level must be available.

If no mesh with this format is detected, only one LOD with unlimited distance is assumed.

##Examples

model car with correct LODs:
* car_10_LOD0 - the first LOD of car, visible up to 10 meters
* wheels_10_LOD0 - the first LOD of wheels, visible up to 10 meters
* car_30_LOD1 - the second LOD of car, visible up to 30 meters, notice there are no wheels in the second LOD
* car__LOD2 - the last LOD of car, unlimited distance

model tree with default LOD with unlimied distance:
* tree_trunk
* tree_leaves

model house with incorrect LODs:
* house_10_LOD1 - error: missing LOD0
* doors_10_LOD1 
* doors_10_LOD2 - error: LOD2 has the same factor as LOD1
 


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

Check this checkbox if the source textures are not in a format Lumix Engine understands. DDS created this way are not compressed and they have no mipmaps therefore it is preferred if these textures are created manually.

## Convert to raw
This option is only available when importing textures, not models. Lumix Engine uses 16bit raw textures as heightmaps. This format is not commonly supported by image editors, therefore Lumix Engine has an option to convert a bitmap with some known format to raw image. Check this checkbox only if you intend to use the bitmap as heightmap. Red channel is taken from the source image and saved as one 16bit value in the output raw image. Since the source can have only 256 values and the output can have 256*256 values, source can be scaled by some user-defined value.

## Advanced model options

When importing a model it is possible to scale it or swap its Y/Z axes.

## Scripting

Assets can be imported with scripts. See [Lua Scripting](https://github.com/nem0/LumixEngine/wiki/Lua-scripting) for more information.

 