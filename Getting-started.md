# Users 
## Downloading and running
1. Download and install x86 version of [Visual C++ Redistributable Packages for Visual Studio 2013](http://www.microsoft.com/en-us/download/details.aspx?id=40784)
2. Download [LumixEngine's data](https://github.com/nem0/lumixengine_data/archive/master.zip) or [checkout it](https://github.com/nem0/lumixengine_data.git)
3. Run shortcut LumixStudio.lnk located in the root of data downloaded in step 2

# Programmers
## Prerequisites

* [Visual Studio 2013](https://www.visualstudio.com/en-us/news/vs2013-community-vs.aspx)
* [CMake](http://www.cmake.org/)
* Git client (not required, but preferred)

## How to compile Lumix Engine on Windows
1. Download [source code](https://github.com/nem0/LumixEngine) using git client or download the source code from github using web browser
2. Execute run_cmake.bat located in projects/run_cmake.bat
  * Many files should be generated in _projects_ directory, one of them is _LumixEngine.sln_
  * CMake GUI can be used
3. Open projects/LumixEngine.sln in Visual Studio 2013
4. Build the solution

## If anything goes wrong
All detected errors are logged in error.log in the root of data.

