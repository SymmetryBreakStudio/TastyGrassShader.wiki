# Tasty Grass Shader v2.2.0
![](https://private-user-images.githubusercontent.com/7820090/330388429-8d85cd31-56cb-4e5f-a572-230ed86f27f7.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MzI1NDU3ODMsIm5iZiI6MTczMjU0NTQ4MywicGF0aCI6Ii83ODIwMDkwLzMzMDM4ODQyOS04ZDg1Y2QzMS01NmNiLTRlNWYtYTU3Mi0yMzBlZDg2ZjI3ZjcucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI0MTEyNSUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNDExMjVUMTQzODAzWiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9YjMzNzNmNTA2YTE5MTZkNGEzNTMxZTNlZDAxMTEwMTBmYjk2YmMwZDEwZjk2ODc1YWVlMjNhM2JiMTEwYTcyNiZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QifQ.coXOEDtMRW6ea8-MFqlD0WCNJOVjKs-W6xbX8NlCPYA)

Tasty Grass Shader is a procedural framework for grass, vegetation and debris. Leveraging modern graphics techniques like Compute Shaders and Indirect Draw, it is very efficient at rendering hundreds of thousands of blades!

### Links
* [Watch the release trailer on YouTube](https://youtu.be/h-xbFQRLNzk)
* [Download the demo from itch.io](https://symmetrybreak.itch.io/tasty-grass-shader-demo)
* [Buy it on the Unity Asset Store](https://u3d.as/3fvQ)

### Contact
* [Discord (Symmetry Break Studio)](https://discord.com/invite/RgJxqkNYqR)
* [Email (support@symmetrybreak.com)](mailto:support@symmetrybreak.com)

## Features
### 🌱Powerful procedural generation
- Scriptable Object-based settings system
- Use any grayscale texture to control the distribution of parameters, such as: height, angle, bending, thickness, and color of grass blades
- Up to four customizable layers of variation
- Several ready-to-use noise textures included.

### ⚡Fast and beautiful
- Separated baking and rendering pass at load time for maximum runtime performance. 
- Control density over distance via template settings and graphics quality settings.
- Optional use of Alpha-Clipping for finer grass blade shapes.
- Support for Multi-Sampling Anti-Aliasing (MSAA) and Alpha-To-Coverage in URP Forward for maximum visual fidelity.
- Renders hundreds of thousands of blades, often under one millisecond, on a modern mid-range GPU.

### 🌬️Wind and collision system
- Simple and effective procedural wind.
- Tweakable wind speed, strength and patterns.
- [Use sphere colliders to make objects interact with the grass](https://github.com/SymmetryBreakStudio/TastyGrassShader/wiki/Quick-Start#adding-a-collider).

### 🌿Flexible
- [Use custom textures for grass blades.](https://github.com/SymmetryBreakStudio/TastyGrassShader/wiki/Quick-Start#%EF%B8%8F-for-2d-artists)
- [Create your own plants and flowers.](https://github.com/SymmetryBreakStudio/TastyGrassShader/wiki/Quick-Start#making-your-own-presets)
- Also usable for ground debris, like fallen leaves and pebbles.
- Slope cutoff control.

### 🛫Easy to get started
- 14 presets for grass, flowers and debris included
- Several grass textures included
- 4 wind presets included

### ⛰️Support for Unity Terrain
- [Grass can be assigned to entire terrain, a single Texture Layer or painted.](https://github.com/SymmetryBreakStudio/TastyGrassShader/wiki/Quick-Start#adding-grass-to-a-terrain--unity-terrain).
- Built-in chunk system for optimal runtime performance on large terrains

### 🎲Support for any Unity Mesh
- Height controllable via vertex color.
  - Vertex colors from mesh supported.
  - [Vertex colors from Polybrush supported.](https://github.com/SymmetryBreakStudio/TastyGrassShader/wiki/Quick-Start#paint-grass-using-vertex-colors-requieres-the-polybrush-package)

### 🕶️Supports 3D (Forward and Deferred) and VR (Single-Pass Instanced and Multipass)

### 🧑‍💻Hack-friendly source code
- Support for custom rendering materials.
    - [Via Amplify Shader Editor.](https://github.com/SymmetryBreakStudio/TastyGrassShader/wiki/Quick-Start#create-a-custom-shader-for-tasty-grass-shader)
    - [Via Shader-Code.](https://github.com/SymmetryBreakStudio/TastyGrassShader/wiki/Quick-Start#via-shader-code)
- [API for loadscreens.](https://github.com/SymmetryBreakStudio/TastyGrassShader/wiki/Quick-Start#implementing-a-load-screen-new-in-20)
- Independent use from Unity components supported.
- Endpoints for custom terrain solutions included.
- All important functions are exposed.

## Requirements
- Support for [Shader-Compile Target 4.5](https://docs.unity3d.com/Manual/SL-ShaderCompileTargets.html). (DirectX 11 feature level 11+, OpenGL 4.3+, OpenGL ES 3.1+, Vulkan, Metal.)
- Unity 2021.3+
- Universal Rendering Pipeline 12.1+ OR High Definition Render Pipeline 12.1+ (Beta)
- (Burst 1.6+)

## Support & Contact
If you encounter any issues or have questions, we are happy to help via:
* Discord: https://discord.gg/RgJxqkNYqR
* GitHub: https://github.com/SymmetryBreakStudio/TastyGrassShader
* Email: support@symmetrybreak.com 

## Further Notes
* The skybox which is used for presentation screenshots is not included in the package and is sourced from [AllSky - 220+ Sky / Skybox Set](https://assetstore.unity.com/packages/2d/textures-materials/sky/allsky-220-sky-skybox-set-10109).

## Roadmap & Feature Requests
[Please refer to our GitHub issues page.](https://github.com/SymmetryBreakStudio/TastyGrassShader/issues)
___