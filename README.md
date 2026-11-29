# odin_sdl3_template

A playground for starting exploring SDL3 development in Odin.

From [nadako/hello-sdlgpu3-odin](https://github.com/nadako/hello-sdlgpu3-odin/tree/master)

## Notes

* object models live in `/content/meshes/` and were all sourced originally from [Kenney](kenney.nl), so no point in duplicating.
* mesh textures should live in `/content/textures/`, sourced from Kenney.NL's downloads as well.
* expects [shadercross](https://github.com/libsdl-org/SDL_shadercross) to be present on the path in order to build and compile the shaders.
* compiled shaders are created in `/content/shaders/out` as part of the build stage
* Odin IMGUI bindings (from L-4's version): place in ./odin/shared/ with `git clone https://gitlab.com/nadako/odin-imgui -b sdlgpu3 imgui`
* You may need the WinPixEventRuntime dll present too: https://devblogs.microsoft.com/pix/winpixeventruntime/
  
## PLAN

SDL3

* https://www.youtube.com/watch?v=Wu2g-N5Z78Y

Checkout Presentation Mode for logical width/height scaling

* https://wiki.libsdl.org/SDL3/APIByCategory
* https://wiki.libsdl.org/SDL3/Tutorials
* std140 alignment illustrator : https://maraneshi.github.io/HLSL-ConstantBufferLayoutVisualizer/
* https://dawaralvi.github.io/sdl-gpu/
* https://glusoft.com/sdl3-tutorials/
* Water shaders
  * https://halisavakis.com/my-take-on-shaders-water-shader/
  * https://alextardif.com/Water.html
* Old models
  * \Documents\OGRE\model
* Lighting in shaders: 
  * https://learnopengl.com/Lighting/Multiple-lights