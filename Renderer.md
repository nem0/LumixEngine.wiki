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
|executeCustomCommand(object pipeline, string command) | execute custom command, bind in code |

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
2. _vs_combinations_ - vertex shader combination definition
3. _fs_combinations_ - fragment shader combination definition
4. _texture_slots_ - slots for textures

TODO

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

TODO

## Texture

```json
"texture" : { "source" : "birch_01_leaves.dds" },
```

TODO

## Uniforms

```json
"uniforms" : [
{
    "name" : "detail_texture_distance",
    "float_value" : 500.00000000
},
{
    "name" : "texture_scale",
    "float_value" : .01000000
}
],
```

| Name  | Description | 
| ------------- | ---------------- |
| source         | name of the uniform |
| is_editable | is it visible in the editor |
| time | name of the uniform |
| int_value or float_value or matrix_value | value of the uniform |
| time        | current time is used as a value of this uniform, this is updated each frame,  |


# Models

Models can be exported from Blender using export script in exporters/msh_export.py. However more convenient is to import a model using LumixStudio (Tools->Import asset). Each model consists of one or more meshes and it can have a skeleton. Each mesh can have its own material and each mesh is assigned to a specific LOD.