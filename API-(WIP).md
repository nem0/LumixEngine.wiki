API can be divided into 3 areas:

1. World
2. Resources
3. System

# World API

World API includes Universe class and all classes which inherit from IScene. 

## Universe

## IScene API

IScene is a manager for components of the same type. Example is NavigationScene, which handles navmesh agents.
One scene can manager multiple types of components. Example is RenderScene, which handles lights, cameras and many more.

### Properties

### Component functions

## IScene functions

# Resource API

# System API