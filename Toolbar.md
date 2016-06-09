The editor look for icons in models/editor directory. The full path of the icon consist of

1. models/editor/icon_
2. lowercase action name
3. .dds

For example, New Universe icons is in ```models/editor/icon_newuniverse.dds```.

If such file exists, user can use it as an icon in the toolbar. Which icons are visible in the toolbar can be set in the Settings Window

![Settings Window](https://cloud.githubusercontent.com/assets/153526/15912969/dc7fddce-2dd7-11e6-8673-595617c1d5a1.png)

If there is no checkbox next to an action, it means the icon file has not been found. The toolbar is located just below the main menu.

![Toolbar](https://cloud.githubusercontent.com/assets/153526/15913013/15ef25ec-2dd8-11e6-89d9-f726ab1781e0.png)

Following action are currently available:

| Label| Name |
|------|------|
| New |  newUniverse                      |
| Save | save                             |
| Save As | saveAs                        |
| Exit | exit                             |
| Redo | redo                             |
| Undo | undo                             |
| Copy | copy                             |
| Paste | paste                           |
| Orbit camera | orbitCamera              |
| Translate | setTranslateGizmoMode |
| Rotate | setRotateGizmoMode |
| Top | viewTop                           |
| Front | viewFront                       |
| Side | viewSide                         |
| Center | setPivotCenter |
| Origin | setPivotOrigin |
| Local | setLocalCoordSystem|
| Global | setGlobalCoordSystem|
| Create | createEntity                   |
| Destroy | destroyEntity                 |
| Show | showEntities                     |
| Hide | hideEntities                     |
| Game Mode | toggleGameMode              |
| Toggle measure | toggleMeasure          |
| Autosnap down | autosnapDown            |
| Snap down | snapDown                    |
| Look at selected | lookAtSelected       |