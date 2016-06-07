LumixEngine uses [BGFX](https://github.com/bkaradzic/bgfx)

# Pipeline

A pipeline defines a way how a scene is transformed to a visible result. This is defined in a lua file and can be replaced at runtime. The system is very flexible and it allows users to easily extend renderer functionality, they can even change rendering technique from forward shading to deferred or any other.

Example of a pipeline configuration:

```lua
addFramebuffer(this, "default", {
	width = 512,
	height = 512,
	renderbuffers = {
		{ format = "rgba8" },
		{ format = "depth24" }
	}
})

function render()
	main_view = newView(this, "MAIN")
		setPass(this, "MAIN")
		enableDepthWrite(this)
		enableRGBWrite(this)
		clear(this, CLEAR_COLOR | CLEAR_DEPTH, 0xff00ff00)
		setFramebuffer(this, "default")
		applyCamera(this, "main")
		setActiveGlobalLightUniforms(this)
		renderModels(this, {main_view})
end

```

There are two pipelines in the editor - pipelines/main.lua for the edit view and pipelines/game_view.lua for the ingame view.

## Commands

Every time renderer wants to render something usinge a pipeline, it calls lua function render

```lua
function render(pipeline)
...
end
```

Following API is available to pipeline's lua. 

| Function        | Description |
| ------------- | ----------- |
| addFramebuffer(object pipeline, string name, object definition) | each framebuffer is defined by a name and it can be accessed by this name from commands.  Width and height must be define for each framebuffer and it is necessary to define renderbuffers for each framebuffer. | 
| drawQuad(object pipeline, number x, number y, number width, number height, material) | draw a 2d screenspace quad with  ```material``` |
| setPass(object pipeline, string pass_name) | set a name of a pass, can be accessed from shader, it's related to a view |
| newView(object pipeline, string debug_name) | creates a new bgfx view, returns an ID of the new view |
| bindFramebufferTexture(object pipeline, string framebuffer_name, number renderbuffer_index, uniform texture) | bind defined renderbuffer texture in uniform ```texture``` |
| applyCamera(object pipeline, string slot)  |  |
| enableBlending(object pipeline) | |
| disableBlending(object pipeline) | |
| enableAlphaWrite(object pipeline) | |
| disableAlphaWrite(object pipeline) | |
| enableRGBWrite(object pipeline) | |
| disableRGBWrite(object pipeline) | |
| enableDepthWrite(object pipeline) | |
| disableDepthWrite(object pipeline) | |
| enableDepthWrite(object pipeline) | |
| enableDepthWrite(object pipeline) | |
| enableDepthWrite(object pipeline) | |
| renderDebugShapes(object pipeline) | |
| setFramebuffer(object pipeline, string framebuffer_name) | the current view renders in the framebuffer |
| renderParticles(object pipeline) | |
| loadMaterial(object pipeline, string path) | returns the loaded material |
|executeCustomCommand(object pipeline, string command) | execute custom command, bind in code, it can be written also as command(pipeline), e.g. executeCustomCommand(pipeline, "renderGizmos") equals to renderGizmos(pipeline) |
| getFPS(object pipeline) | returns the fps as number |
| createUniform(object pipeline, string name) | creates a uniform, which can reference a texture |
| createVec4ArrayUniform(object pipeline, string name) | creates a uniform, which can hold an array of vec4 |
| hasScene(object pipeline) | returns true if a scene is assigned to the pipeline, false otherwise |
| cameraExists(object pipeline, string slot) | returns true if there is a camera in ```slot```, false otherwise | 
| clear(object pipeline, number what, number color)  | second argument can be CLEAR_DEPTH, CLEAR_COLOR, CLEAR_STENCIL or CLEAR_ALL or combination of them |
| renderPointLightLitGeometry(object pipeline) | render geometry lit by each visible point light |
| renderShadowmap(object pipeline, number cascade) | render a scene into a shadowmap |
| copyRenderbuffer(object pipeline, string source_framebuffer, number source_renderbuffer_index, string destination_framebuffer, number destination_renderbuffer_index) | blit renderbuffer from one framebuffer to another |
| setActiveGlobalLightUniforms(object pipeline) | set value of uniforms related to the global light, e.g. ```u_lightDirFov``` |
| setStencil(object pipeline, number flags) | see bgfx stencil functions |
| setStencilRMask(object pipeline, number mask) | |
| setStencilRef(object pipeline, number ref) | |
| renderLightVolumes(object pipeline, object material) | render light volumes for each visible local light with defined ```material``` |
| postprocessCallback(object pipeline, string camera_slot) | call postprocess callback on camera in slot ```camera_slot``` | 
| removeFramebuffer(object pipeline, string framebuffer) | |
| setMaterialDefine(object pipeline, object material, string define, bool enable) | |
| print(number x, number y, string text) | render debug text at specified position |
| renderLocalLightsShadowmaps(object pipeline, string camera_slot, array of strings framebuffers) | |
| setUniform(object uniform, vec4 value) | | 
| renderModels(object pipeline, array of objecs views) | render visible models in defined ```views``` |

# Shader

Shader consist of three parts:

1. main shader - *.shd
2. fragment shader source - *_fs.sc
3. vertex shader source - *_vs.sc

Main shader looks like this:

```lua
texture_slot("Diffuse", "u_texColor")
	texture_define "DIFFUSE_TEXTURE"
texture_slot("Normal","u_texNormal")
	texture_define "NORMAL_MAPPING"
texture_slot("Specular", "u_texSpecular")
	texture_define "SPECULAR_TEXTURE"

pass "MAIN"
	fs { "NORMAL_MAPPING", "ALPHA_CUTOUT", "DIFFUSE_TEXTURE"}
	vs { "SKINNED" }
	
pass "SHADOW"
	fs { "ALPHA_CUTOUT" }
	vs { "SKINNED" }
	
pass "POINT_LIGHT"
	fs { "NORMAL_MAPPING", "SPECULAR_TEXTURE", "HAS_SHADOWMAP", "ALPHA_CUTOUT", "DIFFUSE_TEXTURE" }
	vs { "SKINNED" }
	
pass "DEFERRED"
	fs { "NORMAL_MAPPING", "ALPHA_CUTOUT", "DIFFUSE_TEXTURE" }
	vs { "SKINNED" }
```

```lua
function texture_slot(string label, string uniform)
``` 

* label - how the slot is displayed in the editor
* uniform - which uniform refers to the texture

```lua
function texture_define(string define)
```

* relates to the last ```texture_slot``` call
* if there is a texture in the slot the ```define``` is defined

## Compiling shaders

Shader compiler is an standalone executable shaderc.exe located in [shaders directory](https://github.com/nem0/lumixengine_data/tree/master/shaders). A shader is compiled in binary form and put in shaders/compiled directory. Shaders are automatically compiled when any change is detected. The compilation process consists of following steps:

1. Find all *.shd files in shaders directory.
2. Enumerate all posible combinations of shader.
3. Compile all shader combinations. 

## Shader combinations

One *.shd file can result in several binary shaders. A group of binary shaders is generated for each pass. For example shader rigid.shd has three passes - MAIN, POINT_LIGHT and SHADOW. These passes generate three group of binary shaders - rigid_MAIN*.shb, rigid_POINT_LIGHT*.shb and rigid_SHADOW*.shb. Each pass is using the same source code (*_fs.sc and *_vs.sc), however different defines are defined (e.g. POINT_LIGHT pass has POINT_LIGHT defined).

```
// rigid_fs.sc
...
#ifdef POINT_LIGHT
	gl_FragColor = vec4(1.0, 1.0, 1.0, 1.0);
#endif 
 ```

What is more, each group can consist of several binaries. Each binary is build with different set of preprocesor defines. These defines are combination of all values in ```fs```/```vs```. For example if  ```fs``` contains { "NORMAL_MAPPING", "SPECULAR_TEXTURE" }, four binary files are generated:

* with no defines
* NORMAL_MAPPING defined
* SPECULAR_TEXTURE defined
* both NORMAL_MAPPING and SPECULAR_TEXTURE defined

# Material

Materials can be edited using LumixStudio or in any text editor, since they are a plain text file.

```json
{"shader" : "shaders/terrain.shd",
"texture" : {"source" : "hm.raw",
"keep_data" : true},
"texture" : {"source" : "splatmap.tga",
"u_clamp" : true,
"v_clamp" : true,
"min_filter" : "point",
"mag_filter" : "point",
"keep_data" : true},
"texture" : {"source" : "colormap.tga", "srgb" : true,
"keep_data" : true},
"texture" : {"source" : "colormap.tga", "srgb" : true,
"keep_data" : true},
"texture" : {"source" : "atlas.dds",
"atlas_size" : 2, "srgb" : true},
"texture" : {"source" : "atlas_normal.dds"},
"defines" : ["ALPHA_CUTOUT"],	
"uniforms" : [{"name" : "detail_texture_distance",
"float_value" : 30.00000000},
{"name" : "texture_scale",
"float_value" : 1.00000000}],
"shininess" : 4.00000000,
"color" : [1.00000000,
1.00000000,
1.00000000]}
```

Material can contain following items:

| Name           | Type | Description |
| ------------- | ----------- | ----------- |
| _defines_ | array of strings | list of active defines |
| _shader_ | string | path to *.shd file |
| _texture_ | object | One material can have more than one texture. Textures from a material are mapped to texture slots from *.shd file in the order they are defined. This is automatically managed in the editor. |
| _uniforms_ | array of objects | array of uniforms. Each uniform has _name_ and value (_int_value_, _float_value_, _matrix_value_ or _time_). |
| _shininess_ | float| send to shader as u_materialSpecularShininess.w |
| _backface_culling_ | bool | enable/disable backface culling |
| _depth_func_ | enum { lequal, less } | Ignored right now |
| color | color | color of the material | 

## Texture

Textures in a material are in the same order as slots in a shader (*.shd file). There can be more than one texture in single material.

```json
"texture" : { "source" : "birch_01_leaves.dds" },
"texture" : { "source" : "birch_01_normal.dds" },
```

## Uniforms

```json
"uniforms" : [
{
    "name" : "mtx",
    "matrix_value" : [ 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1 ]
},
{
    "name" : "texture_scale",
    "float_value" : .01000000
},
{
    "name" : "time",
    "time" : 0
}
],
```

Each uniform must have a _name_ and one of the following:

* _int_value_ - not implemented right now
* _float_value_ one float
* _matrix_value_ - array of 16 floats
* _time_ - value does not matter

# Models

Models can be exported from Blender using export script in exporters/msh_export.py. However more convenient is to import a model using LumixStudio (View->Import asset). Each model consists of one or more meshes and it can have a skeleton. Each mesh can have its own material and each mesh is assigned to a specific LOD. You can learn more about LODs in [Importing assets](https://github.com/nem0/LumixEngine/wiki/Importing-assets).