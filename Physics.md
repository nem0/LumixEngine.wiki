LumixEngine uses PhysX as physics engine, however it is encapsulated as a plugin, therefore any other physics engine can be used. 

There are following physics component types:
* Rigid body
* Heightfield
* Character controller
* Joints
* Vehicles

Rigid actor
--------
Rigid actor is a collection of basic geometries (box, sphere). It can also have a mesh collision.

Steps to import mesh collision shape:
1. Double click on some model in asset browser
2. In opened window, there's `Physics` combobox 
![image](https://github.com/nem0/LumixEngine/assets/153526/03749999-e691-4a80-867b-8339dede6b35)
3. Set it to convex or triangle mesh. Note: only convex mesh can be dynamic.
4. Optionally, check `Create prefab with physics` to automatically create a prefab with render model and collision shape. This option exists to save time since the prefab can also be created manually.
5. Press save button
6. There should now be a collision mesh in asset browser 

![image](https://github.com/nem0/LumixEngine/assets/153526/9da269a8-83e1-4a26-9f42-ae02d8b8a053)

Steps to create rigid actor with mesh collision:
1. Create an entity
2. Add rigid actor component
3. Point rigid actor's mesh property to your collision mesh 

![image](https://github.com/nem0/LumixEngine/assets/153526/29ddcf07-4146-468e-b10e-c5e41f8b2177)

4. Optionally, you can add box and sphere geometry to any rigid actor
5. Optionally, set `Dynamic` property to `dynamic` if you want your object to be influenced by forces. Note: only convex meshes can be dynamic!
6. Optionally, set `Dynamic` property to `kinematic` if you want to move your object programmatically, but you don't want it to be influenced by forces.

Contact
--------

When two rigid bodies collide, contact event is generated and sent to script - function onContact(entity, x, y, z) is called. 

Collision filters
--------

Collisions can have different outcome for different objects. For example if we want to determine visibility, we do not want raycast to collide with glass. But normal objects (bullets, flies, ...) should collide. Physical layer is a "type" of physical objects and each object is in exactly one layer. Two objects do not collide if their layers do not collide. 

Collision matrix (which layer collides with which) can be set in "Physics" window:

![Collision matrix](https://cloud.githubusercontent.com/assets/153526/12079336/21714dba-b235-11e5-920c-830241c0b386.png)

Also layers can be added, removed or renamed here.

Layers can be assigned to objects in the property grid:

![Layer](https://cloud.githubusercontent.com/assets/153526/12079390/a8c573ac-b237-11e5-9e2f-af4e677ddda3.png)

Vehicles
-------
https://www.youtube.com/watch?v=zJTbv7pBKtk&feature=youtu.be&ab_channel=LumixEngine