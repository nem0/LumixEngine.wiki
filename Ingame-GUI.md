[Basics](https://www.youtube.com/watch?v=FQHiYb58IKY)

[Checkbox](https://www.youtube.com/watch?v=8x5KKNGbGaY)

Basic building blocks of ingame GUI are rectangle components. Everything in GUI must have this component.
![rect component](https://user-images.githubusercontent.com/153526/35358820-3ed982ae-0158-11e8-9ead-c37659676a3f.png)

Rectangle component is used only to position elements in GUI. Each rectable is defined by 4 edges - top, right, bottom and left. Each edge's position is defined by two numbers, relative position to its parent's rectangle and absolute offset in points. You can use following formula to get the left edge's x coordinate:

`left = parent_left + parent_width * left_relative + left_points`

![position formula](https://user-images.githubusercontent.com/153526/35359464-7e27c3ce-015a-11e8-82a6-204a275e145a.png)


[Watch video](https://www.youtube.com/watch?v=duvxPa8OYmg)