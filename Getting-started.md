# Users

You can get Lumix Engine from [itch.io](https://mikulasflorek.itch.io/lumix-engine).

# Programmers - Windows

### Prerequisites

* [Visual Studio 2019](https://www.visualstudio.com/en-us/downloads/download-visual-studio-vs.aspx) on Windows
* git client

Download [bootstrap batch file](https://raw.githubusercontent.com/wiki/nem0/LumixEngine/files/lumix_bootstrap.bat) and run it. It will fetch the repository, create Visual Studio solution and open it. After that you can build the solution and run the editor. If something fails or you do not want to use the batch file, [execute these 4 steps manually](https://raw.githubusercontent.com/wiki/nem0/LumixEngine/files/lumix_bootstrap.bat)

[Video tutorial](https://www.youtube.com/watch?v=OjQKTA5ia2U)

# Programmers - Linux

Download [this shell script](https://raw.githubusercontent.com/wiki/nem0/LumixEngine/files/lumix_bootstrap.sh) and run it. It will fetch the repository, create makefile, build it and run the editor.

Note: the shell script needs git, make and g++5 accessible
Note: to build using clang, call `./genie --gcc=linux-clang gmake"
Note: to build using clang & ninja, call `./genie --gcc=linux-clang ninja"

[Video tutorial](https://www.youtube.com/watch?v=ic5ejjY6wZs)