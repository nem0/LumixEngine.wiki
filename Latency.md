[NVidia FrameView](https://www.nvidia.com/en-eu/geforce/technologies/frameview/)

If you want to minimize latency, do following:
1. Use DX12 plugin
2. in `gl_dx12.cpp` set NUM_BACKBUFFERS to 2
3. disable vsync (`-no_vsync`)
4. disable buffering in renderer - `RendererImpl::m_frames[3]` -> `RendererImpl::m_frames[1]`

Note: This can actually hurt performance if your app is limited by CPU or GPU