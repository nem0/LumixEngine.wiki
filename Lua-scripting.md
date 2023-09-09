**Calls from Lua to engine are not checked, they might crash if called incorrectly**.

Lua script plugin provides an option to script using Lua using [Luau library](https://github.com/Roblox/luau).  It provides a new type of component, which points to a lua script file. This file is executed when a game starts. Each component has lua sandboxed - it means that all variables and function are not accessible from other components unless they are put in the global table `_G` or accessed using `entity.lua_script[idx]`

# Typechecking

1. Download and install [Luau language server(https://marketplace.visualstudio.com/items?itemName=JohnnyMorganz.luau-lsp) for VS Code
2. open `data` folder in VS Code
3. create VS Code workspace settings (`data/.vscode/settings.json`)
4. put following json there 
```js
{
    "luau-lsp.types.definitionFiles": ["scripts/lumix.d.lua"],
    "luau-lsp.types.roblox": false
}
```
5. create `.luaurc` in `data\scripts\` and put following json there
```js
{
	"languageMode": "nonstrict",
	"lint": { "*": true, "FunctionUnused": false },
	"lintErrors": true,
	"globals": ["expect"]
}
```
6. typechecking should now work, you can test with following script:
```lua
function onInputEvent(event : InputEvent)
    return event.some_prop
end
```

# Update function

Each script can contain ```function update(dt)``` and this function is called each frame.

[Watch video tutorial](https://www.youtube.com/watch?v=IdTwiKHaitQ)

# API

See [API definition](https://github.com/nem0/LumixEngine/blob/master/data/scripts/lumix.d.lua).

## Engine

```lua
function LumixAPI.logError(msg)
function LumixAPI.instantiatePrefab(universe, position, prefab)
```

Example:

```lua
ext_prefab = -1
Editor.setPropertyType(this, "ext_prefab", Editor.RESOURCE_PROPERTY, "prefab")
-- alternative
-- local ext_prefab = LumixAPI.loadResource(LumixAPI.engine, "models/cube.fab", "prefab")

function start()
local s = 20
for i = 1, s do
    for j = 1, s do
        for k = 1, s do

            local position = { i * 3, j * 3, k*  3 }
            LumixAPI.instantiatePrefab(Lumix.main_universe, position, ext_prefab)
        end
    end
end
end
```

## Universe 

```lua
Lumix.Universe = {}
function Lumix.Universe:create()
function Lumix.Universe:destroy()
function Lumix.Universe:load(path, callback_fn)
function Lumix.Universe:createEntity()
function Lumix.Universe:createEntityEx(desc)
function Lumix.Universe:findEntityByName(parent, name)

-- `Main` universe can be accessed through `Lumix.main_universe`
```

## Entity

```lua
Lumix.Entity = {}
function Lumix.Entity:new(_universe, _entity)
function Lumix.Entity:destroy()
function Lumix.Entity:createComponent(cmp)
function Lumix.Entity:getComponent(cmp)

-- properties
local e = universe:createEntity()
-- e.universe == universe
e.name = "new name"
e.position = {1, 2, 3} -- vec3 x, y, z
e.rotation = {0, 0, 0, 1} -- quaternion x, y, z, w
e.scale = 1.0
```

Components are directly exposed as properties of entity

```lua
-- e is entity
e.gui_rect.top_points = 50
-- is the same as 
e.getComponent("gui_rect").top_points = 50
```

A new lua object is created every time component is accessed this way, so cache the component to avoid the performance hit

```lua
local rect = e.gui_rect
rect.top_points = 50
rect.top_relative = 0.5
```

You can access environments of other script like this:

```lua
local env = e.lua_script[script_index]
```

## Properties

Every Vec3, color, decimal, integer and boolean property (you can see properties in the property grid in the editor) can be accessed from Lua. However name of a property is transformed in following way:

1. convert to lowercase
2. replace all nonalphanumeric characters with `_`,

For example:

```Lua
-- property Fog color
-- "this" is current Entity accessible in from lua
local e = this.universe:createEntity()
local c = e:createComponent("environment")
c.fog_color = {1, 0, 1}
```

## Types

Other than standard lua types there following types:

* Vec3 - a table with 3 numbers
* Quat - a table with 4 numbers

## Input system

### Constants

* ```LumixAPI.INPUT_DEVICE_KEYBOARD```
* ```LumixAPI.INPUT_DEVICE_MOUSE```
* ```LumixAPI.INPUT_DEVICE_CONTROLLER```
* ```LumixAPI.INPUT_EVENT_BUTTON```
* ```LumixAPI.INPUT_EVENT_AXIS```
* ```LumixAPI.INPUT_EVENT_DEVICE_ADDED```
* ```LumixAPI.INPUT_EVENT_DEVICE_REMOVED```
* [scancodes](https://github.com/nem0/LumixEngine/blob/19213e32015423176ef3ca130b588db0cbd5744e/src/engine/input_system.cpp#L147) 
* [keycodes](https://github.com/nem0/LumixEngine/blob/4ae06e12b1ec2903a0dee360785df1772a819d08/src/engine/input_system.cpp#L394)

### Callback

```onInputEvent``` function is called on every input event. 

```lua
-- event = {
--     device = {
--         type = ..., -- e.g. LumixAPI.INPUT_DEVICE_KEYBOARD
--         index = ..., -- number
--     },
--     down ..., -- boolean, valid only in case of button events
--     type = ..., -- e.g. LumixAPI.INPUT_EVENT_BUTTON
--     scancode = ..., -- see the list of scancodes, only valid for keyboard events
--     key_id = ..., -- id of button/key
--     is_repeat = ..., -- you can receive more than one key down event for each key up, all but the first key down event has this set to true
--     x = ..., -- number
--     y = ..., -- number
--     x_abs = ..., -- number
--     y_abs = ... -- number
-- }

function onInputEvent(event)
	if event.type == LumixAPI.INPUT_EVENT_BUTTON then
		if event.device.type == LumixAPI.INPUT_DEVICE_KEYBOARD then
			if event.key_id == LumixAPI.INPUT_KEYCODE_UP then
				LumixAPI.logInfo("keyboard button event")
			end
		end		
	elseif event.type == LumixAPI.INPUT_EVENT_AXIS then
		if event.device.type == LumixAPI.INPUT_DEVICE_MOUSE then
			yaw = yaw + event.x * -0.005;
			pitch = pitch + event.y * -0.005;
		end
	end
end
```

## Physics

If two entities with a physical component collide, onContact function is called in script on both of them:

```lua
function onContact(entity)
end
```

If a physical entity enters a trigger, onTrigger function is called in script on both of them:

```lua
function onTrigger(other_entity, touch_lost)
end
```

## Navigation

```lua
function onPathFinished() ...
```

Lua function onPathFinished is called on an entity which finished its path.

## Debugger

There's a lua debugger in [editor_main.lua](https://github.com/nem0/LumixEngine/blob/master/data/scripts/editor_main.lua). It's turned off by default, since it causes various annoying delays when enabled. You need to run one instance of Studio as a debugger UI to debug another instance. Lua blocks on error so one instance can not debug itself. 

1. enabled the debugger in [editor_main.lua](https://github.com/nem0/LumixEngine/blob/master/data/scripts/editor_main.lua)
2. start instance #1 of Studio, this will be our debugger UI
3. start instance #2 of Studio, we want to debug error in this instance
4. in console window in instance #1, click on Start debugger. This will freeze instance #1, which is now waiting for connection from instance #2
5. in instance #2, run some script that fail
6. instance #2 should freeze, and instance #1 should unfreeze with lua callstack visible in debugger UI

[Video of lua debugger](https://www.youtube.com/watch?v=WQ9nBzMoDdU)

## ImGui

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
        LumixAPI.logError("Test clicked.")
    end

    -- drag float
    local changed = false
    changed, x = ImGui.DragFloat("Drag float", x)
    if changed then
        LumixAPI.logError("X changed, new value = " .. tostring(x))
    end

    -- checkbox
    changed, checked = ImGui.Checkbox("Checkbox", checked)
    if changed then
        if checked then
            LumixAPI.logError("Checkbox is checked")
        else
            LumixAPI.logError("Checkbox is unchecked")
        end
    end
end
```
## Snippets

```lua
-- create grid of 50x50x50 cubes
local s = 50
for i = 1, s do
for j = 1, s do
for k = 1, s do

local e = Lumix.main_universe:createEntity()
e.position = { i * 3, j * 3, k*  3 }
local c = e:createComponent("model_instance")
c.source = "models/shapes/cube.fbx"

end
end
end
```
