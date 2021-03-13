The profiler reports how much time is spent in different parts of engine. This is very helpful when you want to optimize your game. Parts of the engine you want to track must be marked by following macros:

* PROFILE_FUNCTION
* PROFILE_BLOCK

Profiler window

![profiler window screenshot](https://raw.githubusercontent.com/wiki/nem0/LumixEngine/files/profiler.png)


```cpp
void Material::apply(Renderer& renderer, PipelineInstance& pipeline) const
{
	PROFILE_FUNCTION();
```

Once the profiler is recording there is a very small overhead for each record. 

# Profiling values

Other than tracking time profiler can be used to track integer or string values

```
	void renderMeshes(const Array<RenderableMesh>& meshes)
	{
		PROFILE_FUNCTION();
		if (meshes.empty()) return;

		Renderable* renderables = m_scene->getRenderables();
		Profiler::pushInt("mesh count", meshes.size());
		Profiler::pushString("some msg");
```

If the Profiler::pushInt is called several times per frame, the resulting value is the sum of all calls. 