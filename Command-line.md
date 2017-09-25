* -plugin plugin.dll - load dll as plugin

  ```
  studio.exe -plugin physics -plugin animation
  ```

* -run_script path/script.lua - execute lua script in the editor, available [API documentation](https://github.com/nem0/LumixEngine/wiki/Editor-tests)

  ```
  studio.exe -run_script unit_tests/editor/main.lua
  ```

* -data_dir path/dir - use this directory as data directory, assets can still be located relative to executable

  ```
  studio.exe -data_dir "C:\Users\User\Dropbox\lumix_data"
  ```

* -no_crash_report - application does not handle crashes

* -no_sleep_inactive - studio does not run 5 fps when its window does not have focus


* -open - open a universe

  ```
  studio.exe -open "universes/player.unv"
  ```

* -no_fps_limit - do not limit fps to 60, it can still be forcefully limited by graphics driver