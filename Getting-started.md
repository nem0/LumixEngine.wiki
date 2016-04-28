# Users 

At the moment only Windows is supported, Linux port is work in progress.

## Downloading and running
1. Download and install x86/x64 version of [Visual C++ Redistributable Packages for Visual Studio 2013](http://www.microsoft.com/en-us/download/details.aspx?id=40784)
2. Download [LumixEngine's data](https://github.com/nem0/lumixengine_data/archive/master.zip) or [checkout it](https://github.com/nem0/lumixengine_data.git)
3. Run shortcut LumixStudio.lnk located in the root of data downloaded in step 2

# Programmers
## Prerequisites

* [Visual Studio 2013](https://www.visualstudio.com/en-us/news/vs2013-community-vs.aspx) or [Visual Studio 2015](https://www.visualstudio.com/en-us/downloads/download-visual-studio-vs.aspx)
* Git client (not required, but preferred)

## How to compile Lumix Engine on Windows
1. Download [source code](https://github.com/nem0/LumixEngine) using git client or download the source code from github using web browser
2. Download [data](https://github.com/nem0/lumixengine_data) using git client or download the data from github using web browser
3. Execute genie_vs13.bat (Visual Studio 2013) or genie_vs15.bat (Visual Studio 2015) located in directory projects in the source code
  * Many files should be generated in _projects/tmp/vs2013_ (_projects/tmp/vs2015_) directory, one of them is _LumixEngine.sln_
4. Open projects/tmp/vs2013/LumixEngine.sln in Visual Studio 2013 or projects/tmp/vs2015/LumixEngine.sln in Visual Studio 2015
5. Build the solution
6. point working directory to data and run the "studio" project

[Watch it on YouTube](https://www.youtube.com/watch?v=gawUcRZyYtM&feature=youtu.be)

## If anything goes wrong
All detected errors are logged in error.log in the root of data.

