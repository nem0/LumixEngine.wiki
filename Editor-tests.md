# Save/load commands

Almost every action user execute in the editor is stored in memory. This provides a way to undo changes (and redo them), but it is also possible to save these command into a JSON file.

![Commands menu](https://cloud.githubusercontent.com/assets/153526/12404372/2953fa7a-be3b-11e5-8848-0f56cda6a874.png)

Such a file can be loaded anytime and the commands can be executed again. 

# Editor scripts

It is possible to execute any lua script in the studio by simply adding an arguments in command line:

```
studio.exe -run_script unit_tests/editor/main.lua
```

Other than standard lua functions you can use following:

```
void Editor.logInfo(Editor editor, string message)
void Editor.logError(Editor editor, string message)
```

Log info or error message

```
void Editor.exit(Editor editor, int exit_code)
```

Exit the studio with provided exit code

```
bool Editor.runTest(Editor editor, string undo_stack_path, string universe path)
```

Load commands saved in _undo_stack_pack_, execute them and compare the resulting universe with _universe_path_. Returns true if the result is the same.

```
Editor.editor
```
Editor instance

```
Editor.shader_compiler
```

Shader compiler instance

```
void Editor.compileShaders(bool wait)
```

Compile all outdated shaders. It waits for finish if _wait_ == true

## Examples

Compile all shaders:

```lua
Editor.logInfo(Editor.editor, "Compiling shaders...")
Editor.compileShaders(Editor.shader_compiler, true)
Editor.exit(Editor.editor, 0)
```

Run all editor tests:

```lua
Editor.logInfo(Editor.editor, "Commencing editor tests");
local failed_count = 0
local tests = { 
	"unit_tests/editor/simple", 
	"unit_tests/editor/terrain" 
}

local success = Editor.runTest(Editor.editor, "unit_tests/editor/mismatch.json", "unit_tests/editor/mismatch.unv")
if success then
	failed_count = 1
	Editor.logError(Editor.editor, "Test mismatch.json should have failed, but it did not.");
end


for index,test in ipairs(tests) do
	local success = Editor.runTest(Editor.editor, test .. ".json", test .. ".unv")
	if not success then
		failed_count = failed_count + 1
		Editor.logError(Editor.editor, "Test " .. index .. " failed.");
	else
		Editor.logInfo(Editor.editor, "Test " .. index .. " succeeded.");
	end
end

Editor.logInfo(Editor.editor, "Editor tests finished, " .. tostring(failed_count) .. " tests failed.");
Editor.exit(Editor.editor, failed_count)
```

# Editor tests

Thanks to save/load command functionality and editor scripts it is easy to test different editor functions. This is done automatically during every build on [AppVeyor](https://ci.appveyor.com/project/nem0/lumixengine) by executing following command line 

```
studio.exe -run_script unit_tests/editor/main.lua
```