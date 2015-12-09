Audio system has three entity components:

* Listener - it represents player's ears and has no properties. It is only used to properly play 3D sounds.
* Ambient sound - a single 2D or 3D sound which is automatically played
* Echo zone - a sphere. When listener is located inside this sphere all new sounds have echo effects. The effect is strongest in the center of the sphere and gradually lowers towards the edge. Echo zone has radius and a delay in milliseconds. 

What is more sound can be played on any entity by [script](https://github.com/nem0/LumixEngine/wiki/Lua-scripting)

Sounds can be identified by their names. Names and other parameters are mapped to actual files in the clip manager:
![clip_manager](https://cloud.githubusercontent.com/assets/153526/11699181/567c5188-9ec3-11e5-889c-a069c2cf88d0.png)

