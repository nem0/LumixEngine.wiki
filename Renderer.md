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

# Shader

# Material

# Models