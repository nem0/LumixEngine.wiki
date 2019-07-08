@echo off
echo "Downloading project in LumixEngine/"
call git clone --depth=1 https://github.com/nem0/LumixEngine.git
cd LumixEngine\projects

start.bat
pause