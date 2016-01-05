The engine itself is just a very small part which only provides basic functions and handles plugins. Everything else is inside plugins. It is very easy to distinguish whether a function should be in the engine or in a plugin using following algorithm:

1. If a function can used in any kind of 3D game then put it in the engine.
2. If a function is called by 99% of plugins then put it in the engine.
3. Everything else goes to a plugin.

Example: 
* Physical simulation using PhysX Library from NVidia should be in a plugin because some users might want to use different library (e.g. for high end car simulator)
* Lua script should be in a plugin because some users might want to use different scripting language
* Filesystem wrapper should be in the engine because probably every game uses it.

Plugins make possible for users to use only functionality they desire or replace anything they want to. It is possible to install new plugin just by copying single dynamic library next to the executable and it is automatically loaded by the engine. On the other hand user can uninstall any plugin just by removing its dynamic library. At the moment there are several plugins: audio, lua, physics. Renderer is also a plugin however it is too tightly coupled with the engine at the moment.