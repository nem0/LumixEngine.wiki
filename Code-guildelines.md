# Keep compile time small at all cost

* Try to limit includes in headers, forward declare as much as you can.
* Definitely don't use STL. Slow to compile. Binary incompatibilities (although they are very rare)
* Don't leak 3rd party includes in headers.
* Don't spread code in a lot of small files, this hurts compile time. Don't be afraid of long files. Be slightly afraid of long functions, since they are slow to compile in release mode on MSVC.

# Performance is *very* important

It's one of the main goals and most code is designed with it in mind. There are exceptions for the sake of ease of use - e.g. Lua API/interop is relatively slow. There are also exceptions because of lack of time and they will be fixed later, I promise.

# Comments 

Code is mostly not commented. Comments are welcome, but don't overuse it. No doxygen-like stuff or useless comments
```
// constructor 
SomeType(int) { ... }
// sets radius
void setRadius(float r) { ...
```

# PRs

* try asking in Discord, before working on a PR, especially if it's something big
* don't change style of code unrelated to PR topic, even if the style is wrong. Feel free to change style of related/nearby code. 
* I will accept your PRs even if it slightly breaks the rules here, but be prepared that I can "fix" it after. PRs with serious issues (e.g. using STL) won't be merged.

# Code style

There's no strict set of code-style rules. Just make the code roughly consistent with existing code. There's https://github.com/nem0/LumixEngine/blob/master/.clang-format but it's not required. 



