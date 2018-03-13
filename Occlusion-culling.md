Pipeline script:

```lua
    local occlusion_culling_enabled = true
    local OCCLUDER_MASK = getLayerMask(this, "occluder")   
    ...
    if occlusion_culling_enabled then
        rasterizeOccluders(this, OCCLUDER_MASK)
    end
    renderModels(this, occlusion_culling_enabled)
```

![material in layer occluder](https://user-images.githubusercontent.com/153526/37346509-cc3305de-26cf-11e8-9268-5ffd0b51800b.png)
Every object with material in layer `occluder` is rasterized in occlusion buffer