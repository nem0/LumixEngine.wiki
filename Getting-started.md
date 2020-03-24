# Users

You can get Lumix Engine from [itch.io](https://mikulasflorek.itch.io/lumix-engine).

# Programmers - Windows

## Quickstart

Download [bootstrap batch file](https://raw.githubusercontent.com/wiki/nem0/LumixEngine/files/lumix_bootstrap.bat) and run it. It will fetch the repository, create Visual Studio solution and open it. After that you can build the solution and run the editor.

Note: the batch script needs git and Visual Studio accessible from command line, i.e in PATH.

[Video tutorial](https://www.youtube.com/watch?v=OjQKTA5ia2U)

## Prerequisites

* 64bit version only
* [Visual Studio 2019](https://www.visualstudio.com/en-us/downloads/download-visual-studio-vs.aspx) on Windows
* Git client (not required, but preferred)

## How to compile Lumix Engine on Windows (64bit only) without using [the bootstrap script](https://raw.githubusercontent.com/wiki/nem0/LumixEngine/files/lumix_bootstrap.bat)
1. Download [source code](https://github.com/nem0/LumixEngine) using git client or download the source code from github using web browser
2. Execute ```start.bat``` (Visual Studio 2019) located in directory ```projects``` in the source code
  * Many files should be generated in ```projects/tmp/vs2019``` directory, one of them is ```LumixEngine.sln```
4. ```start.bat``` should automatically open the solution in Visual Studio
5. Build the solution
6. run the ```studio``` project

# Programmers - Linux

Download [this shell script](https://raw.githubusercontent.com/wiki/nem0/LumixEngine/files/lumix_bootstrap.sh) and run it. It will fetch the repository, create makefile, build it and run the editor.

Note: the shell script needs git, make and g++5 accessible

[Video tutorial](https://www.youtube.com/watch?v=ic5ejjY6wZs)