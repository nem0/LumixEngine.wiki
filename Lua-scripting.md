Lua script plugin provides an option to script using Lua. It provides a new type of component, which points to a lua script file. This file is executed when a game starts. Each component has lua sandboxed - it means that all variables and function are not accessible from other components unless they are put in the global table _G or accessed using LuaScript.getEnvironment.

# Update function

Each script can contain ```function update(dt)``` and this function is called each frame.

# API

## Engine

### Global variables

* ```Universe g_universe```
* ```Engine g_engine```

All scenes are visible to script as global variables, each with prefix "g_scene_" and ends with the name of a plugin, e.g.: 

* ```g_scene_renderer```
* ```g_scene_animation```
* ```g_scene_audio```
* ```g_scene_physics```
* ```g_scene_lua_script```

### Properties

Every Vec3, color, decimal, integer and boolean property (you can see properties in the property grid in the editor) can be accessed from Lua. However name of a property is transformed in following way:

1. Remove all nonalphabetic characters,
2. If a character is after nonalphabetic character in the source name, it is uppercase in the Lua name.

For example:

```Lua
-- property Fog color
GlobalLight.setFogColor(g_scene_renderer, cmp, {1, 0, 1})
local color = GlobalLight.getFogColor(g_scene_renderer, cmp) -- color == {1, 0, 1}
```

### Types

Other than standard lua types there following types:

* Vec3 - a table with 3 numbers
* Quat - a table with 4 numbers

### Functions

* ```Resource Engine.loadResource(Engine engine, string path, string resource_type)```
* ```void Engine.unloadResource(Engine engine, Resource resource)```
* ```Entity Engine.createEntity(Universe universe)```
* ```void Engine.logError(string text)```
* ```void Engine.logInfo(string text)```
* ```Vec3 Engine.multVecQuat(Vec3 vec, Vec3 axis, number angle)```
* ```Vec3 Engine.multVecQuat(Vec3 vec, Quat quat)```
* ```void Engine.setEntityPosition(Universe univ, Entity entity, Vec3 position)```
* ```Vec3 Engine.getEntityPosition(Universe univ, Entity entity)```
* ```void Engine.setEntityRotation(Universe univ, Entity entity, Vec3 axis, number angle)```
* ```Quat Engine.getEntityRotation(Universe univ, Entity entity)```
* ```void Engine.setEntityLocalRotation(Universe univ, Entity entity, Vec3 axis, number angle)```
* ```Component Engine.createComponent(Scene scene, string type, Entity entity)```
* ```void Engine.destroyComponent(Scene scene, string type, Component component)```
* ```Component Engine.getRenderable(Scene scene, Entity entity)```
* ```ComponentType Engine.getComponentType(string type_name)```
* ```Component Engine.getComponent(Universe universe, Entity entity, ComponentType)```
* ```Table Engine.instantiatePrefab(Engine engine, Universe universe, Vec3 position, PrefabResource prefab)```

* ```Entity Engine.createEntityEx(Engine engine, Universe universe, Table entity_description)```

Usage:

```lua
Engine.createEntityEx(g_engine, g_universe, {
    renderable = { Source = "models/utils/cube/cube.msh" },
    position = {6, 5, 5}
})
```

## Lua Script

### Functions

* ```number LuaScript.addScript(Scene scene, Component script)```
* ```void LuaScript.setScriptSource(Scene scene, Component script, number index, string path)```
* ```Table LuaScript.getEnvironment(Scene scene, Entity entity, number script_index)``` [#620](../issues/620)
* ```Script LuaScript.preloadScript(Scene scene, string path)```
* ```Timer LuaScript.setTimer(Scene scene, number time_seconds, function callback)```
* ```void LuaScript.cancelTimer(Scene scene, Timer timer)```
* ```void LuaScript.unloadScript(Scene scene, Script script)```

    ```unloadScript``` has to be called once for each call of ```preloadScript```

## Input system

### Constants

* ```Engine.INPUT_TYPE_DOWN```
* ```Engine.INPUT_TYPE_PRESSED```
* ```Engine.INPUT_TYPE_MOUSE_X```
* ```Engine.INPUT_TYPE_MOUSE_Y```
* ```Engine.INPUT_TYPE_LTHUMB_X```
* ```Engine.INPUT_TYPE_LTHUMB_Y```
* ```Engine.INPUT_TYPE_RTHUMB_X```
* ```Engine.INPUT_TYPE_RTHUMB_Y```
* ```Engine.INPUT_TYPE_RTRIGGER```
* ```Engine.INPUT_TYPE_LTRIGGER```

### Functions

* ```number Engine.getInputActionValue(Engine engine, number action)```
* ```void Engine.addInputAction(Engine engine, number action, number type, number key)```

#### Usage

```lua
local LEFT_ACTION = 0
function init()
	cmp = Engine.createComponent(g_scene_physics, "physical_controller", this)
	Engine.addInputAction(g_engine, LEFT_ACTION, Engine.INPUT_TYPE_PRESSED, string.byte("A"), -1)
end

function update(dt)
	local speed = 1
	if Engine.getInputActionValue(g_engine, LEFT_ACTION) > 0 then
		local v = Engine.multVecQuat({-speed, 0, 0}, {0, 1, 0}, yaw)
		Physics.moveController(g_scene_physics, cmp, v, dt)
	end
end

```

## Physics

* ```void Physics.moveController(Scene scene, Component cmp, Vec3 velocity, number time_delta)```
* ```number Physics.getActorSpeed(Scene scene, Component cmp)```
* ```Component Physics.getActorComponent(Scene scene, Entity entity)```
* ```void Physics.putToSleep(Scene scene, Component component)```
* ```void Physics.applyForceToActor(Scene scene, Component component, Vec3 force)```
* ```is_hit, hit_entity, hit_position Physics.raycast(Scene scene, Vec3 origin, Vec3 dir)```

If two entities with a physical component collide, onContact function is called in script on both of them:

```lua
function onContact(entity)
  API_logError("not implemented - onContact(" .. entity .. ")")
end
```

## Audio

* ```SoundHandle Audio.playSound(Scene scene, Entity entity, string clip_name, bool is_3d)```
* ```void Audio.setSoundVolume(Scene scene, SoundHandle sound_id, number volume)```
* ```void Audio.setEcho(IScene* scene, SoundHandle sound, number wet_dry_mix, number feedback, number left_delay, number right_delay)```

## Renderer

* ```string Renderer.getCameraSlot(Camera component)```
* ```Camera Renderer.getCameraComponent(Entity entity)```
* ```Renderable Renderer.getRenderableComponent(Entity entity)```
* ```void Renderer.addDebugCross(Vec3 center, number size, number rgba_color, number life)```
* ```Material Renderer.getTerrainMaterial(Terrain component)```
* ```Texture Renderer.getMaterialTexture(Material material, number texture_index)```
* ```void Renderer.setRenderableMaterial(Scene scene, Renderable component, number material_index, string path)```
* ```void Renderer.setRenderablePath(Scene scene, Renderable component, string path)```
* ```GlobalLight Renderer.getActiveGlobalLight()```
* ```Entity getGlobalLightEntity(GlobalLight light)```

## Navigation

* ```bool Navigation.generateNavmesh()```
* ```void navigate(Entity entity, Vec3 destination, number speed)```
* ```void cancelNavigation(Entity entity)```
* ```void debugDrawCompactHeightfield()```
* ```void debugDrawNavmesh()```
* ```void debugDrawHeightfield()```
* ```void debugDrawPaths()```
* ```void debugDrawContours()```
* ```number getPolygonCount()```
* ```void generateTile(number x, number y, bool keep_data)```
* ```bool save(string path)```
* ```bool load(string path)```
* ```void setGeneratorParams(number cell_size, number cell_height, number agent_radius, number agent_height, number walkable_angle,	number max_climb)```

```lua
function onPathFinished() ...
```

Lua function onPathFinished is called on an entity which finished its path.

## Editor

### ImGui

Following `dear imgui` functions are available in lua:

* `bool, number ImGui.DragFloat(string label, number value)`
* `bool ImGui.Button(string label)`
* `bool, bool ImGui.Checkbox(string label, bool checked)`
* `void ImGui.Text(string text)`
* `void ImGui.SameLine()`
* `bool ImGui.BeginPopup(string str_id)`
* `void ImGui.EndPopup()`
* `bool ImGui.OpenPopup(string str_id)`
* `bool ImGui.BeginDock(string str_id)`
* `void ImGui.EndDock()`
* `bool ImGui.Begin(string str_id)`
* `void ImGui.End()`
* `void ImGui.Image(ImTextureID texture_id, number width, number height)`

In case of imgui function changing one of its pointer parameters, Lua returns two values, one bool (true if the value is changed, false otherwise) and the new value. For example the return value from ```ImGui::Checbox(const char* label, bool* value)``` C function is the first return value from Lua function and the new *value is the second return value from Lua function.

#### Usage

```lua
x = 0
checked = true
function onGUI()
    -- button
    if ImGui.Button("Test") then
        Engine.logError("Test clicked.")
    end

    -- drag float
    local changed = false
    changed, x = ImGui.DragFloat("Drag float", x)
    if changed then
        Engine.logError("X changed, new value = " .. tostring(x))
    end

    -- checkbox
    changed, checked = ImGui.Checkbox("Checkbox", checked)
    if changed then
        if checked then
            Engine.logError("Checkbox is checked")
        else
            Engine.logError("Checkbox is unchecked")
        end
    end
end
```

### Importing asset

```lua
Editor.importAsset(Editor.import_asset_dialog, 
{
	output_dir = "D:\\Projects\\lumixengine_data\\models\\test\\yyy",
	srcs = {
		{ 
			src = "C:\\Users\\Miki\\Downloads\\Nature Pack\\Nature Pack\\Objects\\Birch_01.fbx" ,
			materials = {
				{ 
					matching = function(idx, name) return name:lower():find("branch") ~= nil end,
					import = true,
					shader = "leaves",
					alpha_cutout = true,
					textures = {
						{
							import = false,
							to_dds = true
						}
					},
				},
				{ 
					matching = function(idx, name) return name:lower():find("branch") == nil end,
					import = true,
					textures = {
						{
							import = true,
							to_dds = true,
							src = "c:\\path\\to\\texture.tga"
						}
					},
				},
			}
		}
	},
	create_billboard = false,
	scale = 0.01
})
```

Import all .obj from a directory (Windows only):

```lua
for filename in io.popen([[dir "C:\Users\Miki\Downloads\3D Nature pack\Models\" /b]]):lines() do 

	if string.sub(filename,-string.len(".obj"))==".obj" then

		Editor.importAsset(Editor.import_asset_dialog, 
		{
			output_dir = "C:\\projects\\lumixengine_data\\models\\test",
			lods = { 10, 100, -1, -1}, -- -1 == infinite distance
			srcs = {
				{ 
					src = [[C:\Users\Miki\Downloads\3D Nature pack\Models\]] .. filename,
					materials = {
						{ 
							matching = function(idx, name) return true end,
							import = true,
						},
					}
				}
			}
		})
		Engine.logError(filename .. " imported")
	end
end
```

### Startup script

```lua
App.loadUniverse(App.instance, "universes/player.unv")
while Engine.hasFilesystemWork(g_engine) do Engine.processFilesystemWork(g_engine) end
Engine.startGame(g_engine, App.universe)
```