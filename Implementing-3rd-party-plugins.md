1. Download source code of Lumix Engine (e.g. in C:\LumixEngine\)
2. create a directory for your plugin (e.g. in C:\\**MyPlugin**\)
3. create genie.lua in your plugin's directory (i.e. C:\\**MyPlugin**\genie.lua)
4. fill the plugin's genie.lua (i.e. C:\\**MyPlugin**\genie.lua)

    ```lua
        -- example
        project "MyPlugin"
        	libType()
        	files { 
        		"src/**.cpp",
        		"src/**.h",
        		"genie.lua"
        	}
        	includedirs { "../../MyPlugin/src", }
        	defines { "BUILDING_GAME" }
        	links { "engine" }
        	useLua()
        	includedirs { "../LumixEngine/external/lua/include", "../LumixEngine/external/bgfx/include" }
        	defaultConfigurations()
    ```
5. run genie as usual but add --with-game=*MyPlugin* option (i.e. C:\LumixEngine\projects\genie.exe --with-game=*MyPlugin* --static-plugins vs2015)

[https://github.com/nem0/lumixengine_fbx](https://github.com/nem0/lumixengine_fbx) is an example of such plugin.