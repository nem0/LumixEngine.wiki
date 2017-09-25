Asset Browser show all assets in the [working directory](http://en.wikipedia.org/wiki/Working_directory) of the editor. Assets include following types:
* materials (*.mat)
* models (*.msh)
* shaders (*.shd)
* textures (file types supported by the engine)
* lua scripts (*.lua)

![asset browser](https://user-images.githubusercontent.com/153526/30805307-1d9a4b1c-a1f1-11e7-897e-b83887121c8a.png)

Working directory is scanned during startup and every found resource can be viewed in the asset browser. If a new resource is created, the asset browser automatically detect it. If an existing resource is changed, it can get reloaded when autoreload checkbox is checked. If the editor fails to detect any change, you can rescan the working directory by clicking on the refresh button. Resources can be filtered by their path which you can enter in the "Filter" input below the combobox. 

