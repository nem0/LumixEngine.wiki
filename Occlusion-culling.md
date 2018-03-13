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

Every object with material in layer `occluder` is rasterized in occlusion buffer