# LOD

[Video](https://www.youtube.com/watch?v=DirHQUGFoOg)

Terrain in LumixEngine uses [CDLOD](http://www.vertexasylum.com/downloads/cdlod/cdlod_latest.pdf) for level of detail. The whole terrian is rendered using several instances of single mesh with 16x16 quads (512 triangles). This mesh is scaled and moved to cover the whole terrain. Only about 500 instances of this mesh are needde to cover 1024x1024 terrain.
 
Vertices of the mesh are further transformed in the vertex shader to create smooth transitions between LODs. 

# Texturing

Several types of textures are used when rendering terrain:

* A heightmap
* Detail diffuse maps
* Detail normal maps
* A satellite map
* A color map
* A splat map

## Heightmap

A heightmap must be a 16bit raw texture or RGBA TGA. Only one channel from TGA is used, the rest of them is ignored. Therefore TGA can only represent one of 256 height values and it is not recommended to use TGA.

## Detail diffuse and normal maps

These are textures applied on terrain close to the camera. This distance can be set in the material. Detail textures are tiles on terrain (i.e. on 256x256 terrain, a detail texture is repeated 256 times in one axis and 256 in the other one). Tiling can be set in the material. Detail textures must be in 3d DDS format, diffuse in one file and normal in another.

## A color map

Color in detail textures can be multiplied by color from colormap. This texture is stretched to cover the terrain.

## Satellite map

This texture replaces detail textures in places too far from camera.

## Splat map

This texture controls which detail texture is located at each quad. This is done internally by the engine when user paints a terrain in the editor. 

Note: The texture is RGBA TGBA. The red chennel contains the index of detail texture. The green channel contains weight of the detail texture. The rest is not used.

## Advanced terrain texture splatting

A [special effect](http://www.gamasutra.com/blogs/AndreyMishkinis/20130716/196339/Advanced_Terrain_Texture_Splatting.php) is used to improve the visual of terrain. This brings the better visuals however it is not possible to have more one detail texture per quad anymore. 

# Editing