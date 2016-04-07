Each build on [AppVeyor](https://ci.appveyor.com/project/nem0/lumixengine) also executes a bunch of render tests. It is all controlled by lua script [unit_tests\render_tests\main.lua](https://github.com/nem0/lumixengine_data/blob/master/unit_tests/render_tests/main.lua):

1. There is a list of *.unv files in the lua script.
2. Load each *.unv file and compare its screenshot with *.tga with the same name containing the predefined screenshort of the universe (e.g. screenshot of render_tests/fog.unv is compare with render_tests/fog.tga).
3. Report each universe which is too different than its predefined screenshot .

Screenshort are compared by following algorithm:

1. For each channel in each pixel compare the universe with its template.
2. If the difference is more than 10 (from 255 possible) the pixel is considered different.
3. If there is more than 100 different pixels, the whole image is considered different.