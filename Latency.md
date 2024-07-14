[NVidia FrameView](https://www.nvidia.com/en-eu/geforce/technologies/frameview/)

If you want to minimize latency, do following:
1. Use DX12 plugin
2. disable vsync (`-no_vsync`)
3. disable buffering in renderer - `RendererImpl::m_frames[2]` -> `RendererImpl::m_frames[1]`

Note: This can actually hurt performance if your app is limited by CPU or GPU