# Latest version

## Prerequisites

* [Visual Studio 2019](https://www.visualstudio.com/en-us/downloads/download-visual-studio-vs.aspx) on Windows
* Git client (not required, but preferred)

## How to compile Lumix Engine on Windows (64bit only)
1. Download [source code](https://github.com/nem0/LumixEngine) using git client or download the source code from github using web browser
2. Execute ```create_project.bat``` (Visual Studio 2019) located in directory ```projects``` in the source code
  * Many files should be generated in ```projects/tmp/vs2019``` directory, one of them is ```LumixEngine.sln```
4. Open ```projects/tmp/vs2019/LumixEngine.sln``` in Visual Studio 2019 
5. Build the solution
6. run the ```studio``` project

#Stable version

[Stable revision](https://github.com/nem0/LumixEngine/tree/f77a0b6a899be4736f0ce26133bbe8061a3828f1) is quite old.

# Users 

Windows and Linux (stable version without audio) are supported. Engine binaries can be downloaded from itch.io or github.

## Itch.io (Windows only)
https://mikulasflorek.itch.io/lumix-engine

## Alternative - Downloading and running
1. Download and install x86/x64 version of [Visual C++ Redistributable Packages for Visual Studio 2017](https://support.microsoft.com/en-us/help/2977003/the-latest-supported-visual-c-downloads)
2. Download [LumixEngine's data](https://github.com/nem0/lumixengine_data/archive/master.zip) or [checkout it](https://github.com/nem0/lumixengine_data.git) with a git client
3. Run shortcut LumixStudio.lnk located in the root of data downloaded in step 2

# Programmers
## Prerequisites

* [Visual Studio 2017](https://www.visualstudio.com/en-us/downloads/download-visual-studio-vs.aspx) on Windows
* GCC 5 on Linux
* Git client (not required, but preferred)

![dir structure](https://user-images.githubusercontent.com/153526/30776048-8de98778-a09f-11e7-9b48-f07a868f561f.png)

## How to compile Lumix Engine on Windows (64bit only)
1. Download [source code](https://github.com/nem0/LumixEngine) using git client or download the source code from github using web browser
2. Download [data](https://github.com/nem0/lumixengine_data) using git client or download the data from github using web browser
3. Execute ```genie_static_vs17.bat``` (Visual Studio 2017) located in directory ```projects``` in the source code
  * Many files should be generated in ```projects/tmp/vs2017``` directory, one of them is ```LumixEngine.sln```
4. Open ```projects/tmp/vs2017/LumixEngine.sln``` in Visual Studio 2017 
5. Build the solution
6. point working directory to data and run the ```studio``` project

[Watch it on YouTube](https://www.youtube.com/watch?v=gawUcRZyYtM&feature=youtu.be)

## How to compile Lumix Engine on Linux (64bit)
1. Download [source code](https://github.com/nem0/LumixEngine) using git client or download the source code from github using web browser
2. Download [data](https://github.com/nem0/lumixengine_data) using git client or download the data from github using web browser
3. Execute ```genie_linux_gcc.sh``` located in directory ```projects``` in the source code
  * Many files should be generated in ```projects/tmp/gcc5``` directory
4. go to ```projects/tmp/gcc5```
5. run ```make```
6. executable ```studio``` is created in tmp/gcc5/bin
6. run ```studio``` in ```bin``` folder in data downloaded in step 2

## 32bit OS

It's possible to build the engine for 32bit systems, however library provided in external/ must be recompiled, since only 64bit versions are provided. Also genie's executable is 64bit.

## If anything goes wrong
All detected errors are logged in error.log in the root of data.

