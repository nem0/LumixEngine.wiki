Asset Browser show all assets in the [working directory](http://en.wikipedia.org/wiki/Working_directory) of the editor. Assets include following types:
* materials (*.mat)
* models (*.msh)
* shaders (*.shd)
* textures (file types supported by the engine)
* universes (*.unv)
* lua scripts (*.lua)

![asset browser](https://cloud.githubusercontent.com/assets/153526/10145290/7a052802-6622-11e5-8449-9959508a1738.png)

Working directory is scanned during startup and every found resource can be viewed in the asset browser. If a new resource is created, the asset browser automatically detect it. If an existing resource is changed, it can get reloaded when autoreload checkbox is checked. If the editor fails to detect any change, you can rescan the working directory by clicking on the refresh button. Resources can be filtered by their path which you can enter in the "Filter" input below the combobox. 

## Level of detail

Each model can consist of several meshes and each mesh can have different level of detail. A game object can have visible only meshes with same level of detail. Level of detail is determined from the name of the mesh. The format is as follows:

**name**_**factor**_LOD**level** 

* name - is any descriptive name and has no effect on LOD
* factor - is a factor of LOD - Right now it is maximal distance a LOD is visible. If factor is not present, the distance is unlimited.
* level - Single game object can have visible only meshes with same level. These must start from 0 and every level from 0 to the last level must be available.

If no mesh with this format is detected, only one LOD with unlimited distance is assumed.

###Examples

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
 
