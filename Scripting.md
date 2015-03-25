The script system is based on runtime-compiled C++. A Visual Studio solution containing all the scripts is generated and compiled in runtime. Resulting DLL is then loaded. The generated solution can be opened in Visual Studio by clicking on button "Open In VS". Any of the scripts can be opened in VS by doubleclicking on it in the list of scripts.

![Script compiler window](https://raw.githubusercontent.com/nem0/LumixEngine/gh-pages/images/script_compiler.png)

Since scripts can access engine functions, it is necessary to have a source code of engine and to set path to it in the Script compiler window. LumixStudio expect Visual Studio to be installed in one of the standard paths, which are defined in scripts/compile_all.bat. This batch file is executed to compile the solution.