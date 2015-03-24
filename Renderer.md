LumixEngine's renderer is OpenGL based.

# Pipeline

A pipeline defines a way how a scene is transformed to a visible result. This is defined in a text file in a JSON-like format and can be replaced at runtime. The system is very flexible and it allows users to easily extend renderer functionality, they can even change rendering technique from forward shading to deferred or any other.

Example of a pipeline configuration:

```json
{
"frame_buffers" : [
	{
		"name" : "shadowmap",
		"width" : 2048,
		"height" : 2048,
		"color_buffers_count" : 0,
		"is_depth_buffer" : true
	}
],
"commands" : [
	"set_pass", "SHADOW",
	"render_shadowmap", 1, "editor",
	"bind_shadowmap",

	"set_pass", "MAIN",
	"apply_camera", "editor", 
	"clear", "all",
	"polygon_mode", true,
	"render_models", 1, false,
	"render_debug_lines",

	"set_pass", "POINT_LIGHT",
	"render_models", 1, true,
	"set_pass", "MAIN",

	
	"clear", "depth",
	"render_models", 2, false,
	"custom", "render_gizmos",
	"render_debug_texts"
	]
}
```

There are two pipelines in the editor - pipelines/main.json for the edit view and pipelines/game_view.json for the ingame view.

## Framebuffer
A pipeline consists of framebuffers and commands. Each framebuffer is defined by a name and it can be accessed by this name from commands.  Width and height must be define for each framebuffer and it is necessary to specify how many color buffers a framebuffer contains and whether there is a depthbuffer.

## Commands

A framebuffer contains a list of commands that are executed in order. Following command types are available:

| Command name  | Arguments        | Description |
| ------------- | ---------------- | ----------- |
| clear         | string - "all" or "depth" | clear buffers, calls glClear |
| apply_camera  | string - camera slot      | use camera assigned to selected slot |
| render_models | int - layers, bool - point light | render models from selected layer, all of them if the second argument is false, only affected by point lights if the second argument is tru|
| bind_framebuffer | string - framebuffer name | bind selected framebuffer |
| unbind_framebuffer | string - framebuffer name | unbind selected framebuffer |
| draw_screen_quad | float[16] - positions and texture coordinates, string - material  | draw a 2d screenspace quad with selected material |
| bind_framebuffer_texture | string - framebuffer name, int - renderbuffer index, uint - texture unit | bind a defined renderbuffer texture to a defined unit |
| render_shadowmap | int - layers, string - camera slot | render a scene into a shadowmap |
| bind_shadowmap |  | bind a shadowmap |
| render_debug_lines |  | render debug lines |
| render_debug_texts |  | render debug texts |
| polygon_mode | bool - fill | select a polygon rasterization mode - fill or line |
| set_pass| string - pass name | set a name of a pass, can be used in shader |
| deferred_point_light_loop | string - material | do a deffered point light loop, use defined material |

# Shader

Each shader begins with a json header followed by GLSL code. 

Shader header:
```json
{
	"passes" : ["MAIN", "SHADOW"],
	"attributes" : ["in_weights", "in_indices", "in_position", "in_normal", "in_tangents", "in_tex_coords"],
	"shadowmap_required" : true
}
```

Shader header contains:

1. a list of passes
2. a list of vertex attribures
3. a flag indicating whether a shadowmap is required

The GLSL code in the shader is shared by both a vertex shader and a fragment shader. They are defined by preprocessor.

Available GLSL preprocessor directives:
* VERTEX_SHADER
* FRAGMENT_SHADER
* SHADOW_RECEIVER
* ALPHA_CUTOUT

Each of the defined passes has its own preprocessor directive, e.g. SHADOW_PASS, MAIN_PASS, POINT_LIGHT_PASS, ...

# Material

Materials can be edited using LumixStudio or in any text editor, since they are a plain text file.

```json
{
"shader" : "shaders/tree.shd",
"texture" : {"source" : "birch_01_leaves.dds",
"keep_data" : false},
"uniforms" : [{"name" : "time",
"is_editable" : false,
"time" : 1.00000000}],
"alpha_to_coverage" : false,
"backface_culling" : false,
"alpha_cutout" : true,
"shadow_receiver" : true,
"z_test" : true
}
```

There are some selfexplanatory properties such as shader, alpha_to_coverage, backface_culling, alpha_cutout, shadow_receiver and z_test. Other than that there is a list of textures and a list of uniforms. 


## Texture

```json
"texture" : 
{
"source" : "birch_01_leaves.dds",
"keep_data" : false,
"uniform" :  "texture1"
},
```

| Name  | Description | 
| ------------- | ---------------- |
| source        |  a path to image |
| keep_data | a flag indicating whether the binary data should be kept in a memory |
| uniform | name of uniform, it contains the index of the texture |

## Uniforms

```json
"uniforms" : [
{
"name" : "time",
"is_editable" : false,
"time" : 1.00000000
}
]
```

| Name  | Description | 
| ------------- | ---------------- |
| source         | name of the uniform |
| is_editable | is it visible in the editor |
| time | name of the uniform |
| int_value or float_value or matrix_value | value of the uniform |
| time        | current time is used as a value of this uniform, this is updated each frame,  |


# Models

Models can be exported from Blender using export script in exporters/msh_export.py. Each model consists of one or more meshes and it can have a skeleton. Each mesh can have its own material and each mesh is assigned to a specific LOD.