LumixEngine uses [BGFX](https://github.com/bkaradzic/bgfx)

# Pipeline

A pipeline defines a way how a scene is transformed to a visible result. This is defined in a lua file and can be replaced at runtime. The system is very flexible and it allows users to easily extend renderer functionality, they can even change rendering technique from forward shading to deferred or any other.

Example of a pipeline configuration:

```lua
framebuffers = {
	{
		name = "shadowmap",
		width = 2048,
		height = 2048,
		renderbuffers = {
			{format = "depth32"}
		}
	}
}
 
function init(pipeline)
	shadowmap_uniform = createUniform(pipeline, "u_texShadowmap")
end
 
function renderShadowmapDebug(pipeline)
	setPass(pipeline, "SCREEN_SPACE")
		bindFramebufferTexture(pipeline, "shadowmap", 0, shadowmap_uniform)
		drawQuad(pipeline, 0.48, 0.48, 0.5, 0.5)
end
 
function render(pipeline)

	setPass(pipeline, "SHADOW")         
		setFramebuffer(pipeline, "shadowmap")
		renderShadowmap(pipeline, 1, "editor") 
		bindFramebufferTexture(pipeline, "shadowmap", 0, shadowmap_uniform)
		
	setPass(pipeline, "MAIN")
		setFramebuffer(pipeline, "default")
		clear(pipeline, "all")
		applyCamera(pipeline, "editor")
		renderModels(pipeline, 1, false)
--		executeCustomCommand(pipeline, "render_physics");
		renderDebugLines(pipeline)

	setPass(pipeline, "POINT_LIGHT")
		enableBlending(pipeline)
		applyCamera(pipeline, "editor")
		renderModels(pipeline, 1, true)
		disableBlending(pipeline)
	    
	setPass(pipeline, "EDITOR")
		clear(pipeline, "depth")
		applyCamera(pipeline, "editor")
		executeCustomCommand(pipeline, "render_gizmos")
		--renderDebugTexts(pipeline)     
	
	--renderShadowmapDebug(pipeline)
	
	print(0, 0, string.format("FPS: %.2f", getFPS(pipeline))	)
end

```

There are two pipelines in the editor - pipelines/main.lua for the edit view and pipelines/game_view.lua for the ingame view.

## Framebuffer
Renderer looks for _framebuffers_ global variable. Each framebuffer is defined by a name and it can be accessed by this name from commands.  Width and height must be define for each framebuffer and it is necessary to define renderbuffers for each framebuffer.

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
| clear(object pipeline, string what)  | second argument can be "all" or "depth" |
| applyCamera(object pipeline, string slot)  |  |
| renderModels(object pipeline, number layer_mask, bool is_point_light) | render models from selected layer, all of them if the second argument is false, only affected by point lights if the second argument is true |
| drawQuad(object pipeline, number x, number y, number width, number height) | draw a 2d screenspace quad with  material "models/editor/screen_space.mat" |
| bindFramebufferTexture(object pipeline, string framebuffer_name, number renderbuffer_index, number, texture_unit) | bind defined renderbuffer texture to defined unit |
| renderShadowmap(object pipeline, number layer_mask, string camera_slot) | render a scene into a shadowmap |
| renderDebugLines(object pipeline) | render debug lines |
| print(number x, number y, string text) | render debug text at specified position |
| setPass(object pipeline, string pass_name) | set a name of a pass, can be accessed from shader |
|executeCustomCommand(object pipeline, string command) | execute custom command, bind in code, it can be written also as command(pipeline), e.g. executeCustomCommand(pipeline, "renderGizmos") equals to renderGizmos(pipeline) |

# Shader

Shader consist of three parts:

1. main shader - *.shd
2. fragment shader source - *_fs.sc
3. vertex shader source - *_vs.sc

Main shader looks like this:
```lua
passes = {"MAIN", "SHADOW", "POINT_LIGHT"}
vs_combinations = { 
	{},
	{},                                                
	{}
}

fs_combinations =               
{
	{ "NORMAL_MAPPING" },
	{ },
	{ "NORMAL_MAPPING", "SPECULAR_TEXTURE"  },
}
   
texture_slots = {
	{
		name = "Diffuse",
		uniform = "u_texColor"
	},
	{
		name = "Normal",
		uniform = "u_texNormal",
		define = "NORMAL_MAPPING"
	},
	{
		name = "Specular",
		uniform = "u_texSpecular",
		define = "SPECULAR_TEXTURE"
	}
}
```

Shader should contain four global lua variables:

1. _passes_ - a list of passes 
2. _vs_combinations_ - vertex shader combination definition, one array for each pass
3. _fs_combinations_ - fragment shader combination definition, one array for each pass
4. _texture_slots_ - slots for textures

## Compiling shaders

Shader compiler is an standalone executable shaderc.exe located in [shaders directory](https://github.com/nem0/lumixengine_data/tree/master/shaders). A shader is compiled in binary form and put in shaders/compiled directory. Shaders are automatically compiled when any change is detected or they can be manually compiled using Main menu -> Tools -> Compile shaders. The compilation process consists of following steps:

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

What is more, each group can consist of several binaries. Each binary is build with different set of preprocesor defines. These defines are combination of all values in _fs_combinations_/_vs_combinations_. For example if  _fs_combinations_ contains { "NORMAL_MAPPING", "SPECULAR_TEXTURE" }, four binary files are generated:

* with no defines
* NORMAL_MAPPING defined
* SPECULAR_TEXTURE defined
* both NORMAL_MAPPING and SPECULAR_TEXTURE defined

# Material

Materials can be edited using LumixStudio or in any text editor, since they are a plain text file.

```json
{"shader" : "shaders/terrain.shd",
"texture" : {"source" : "1.dds"},
"texture" : {"source" : "2.dds"},
"texture" : {"source" : "3.dds"},
"texture" : {"source" : "4.dds"},
"texture" : {"source" : "hm.raw"},
"texture" : {"source" : "splatmap.tga"},
"texture" : {"source" : "colormap.tga"},
"texture" : {"source" : "normal1.dds"},
"texture" : {"source" : "normal2.dds"},
"texture" : {"source" : "normal3.dds"},
"texture" : {"source" : "normal4.dds"},
"texture" : {"source" : "colormap.tga"},
"uniforms" : [{"name" : "detail_texture_distance",
"float_value" : 500.00000000},
{"name" : "texture_scale",
"float_value" : .01000000}],
"backface_culling" : true,
"alpha_cutout" : false,
"shadow_receiver" : true,
"shininess" : 4.00000000,
"specular" : [1.00000000,
1.00000000,
1.00000000],
"z_test" : true}
```

Material can contain following items:

| Name           | Type | Description |
| ------------- | ----------- | ----------- |
| _shader_ | string | path to *.shd file |
| _texture_ | object | One material can have more than one texture. Textures from a material are mapped to texture slots from *.shd file in the order they are defined. This is automatically managed in the editor. |
| _uniforms_ | array of objects | array of uniforms. Each uniform has _name_ and value (_int_value_, _float_value_, _matrix_value_ or _time_). |
| _alpha_cutout_ | bool | shader combination, where ALPHA_CUTOUT macro is defined, is used when _alpha_cutout_ is true |
| _specular_ | vector3 | send to shader as u_materialSpecularShininess.xyz | 
| _shininess_ | float| send to shader as u_materialSpecularShininess.w |
| _shadow_receiver_ | bool | shader combination, where SHADOW_RECEIVER macro is defined, is used when _shadow_receiver_  is true |
| _z_test_ | bool | enable/disable detph test |
| _backface_culling_ | bool | enable/disable backface culling |
| _depth_func_ | enum { lequal, less } | Ignored right now |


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

Models can be exported from Blender using export script in exporters/msh_export.py. However more convenient is to import a model using LumixStudio (Tools->Import asset). Each model consists of one or more meshes and it can have a skeleton. Each mesh can have its own material and each mesh is assigned to a specific LOD. You can learn more about LODs in [Importing assets](https://github.com/nem0/LumixEngine/wiki/Importing-assets).