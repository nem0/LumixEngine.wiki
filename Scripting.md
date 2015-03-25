The script system is based on runtime-compiled C++. A Visual Studio solution containing all the scripts is generated and compiled in runtime. Resulting DLL is then loaded. 

![Script compiler window](https://raw.githubusercontent.com/nem0/LumixEngine/gh-pages/images/script_compiler.png)

Since scripts can access engine functions, it is necessary to have a source code of engine and to set path to it in the Script compiler window. 