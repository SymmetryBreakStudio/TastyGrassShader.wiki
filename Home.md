# Tasty Grass Shader v2.1
Check the sidebar for different documentation topics.

## Intro 
Tasty Grass Shader is a procedural framework for grass, vegetation and debris. Leveraging modern graphics techniques like Compute Shaders and Indirect Draw, it is very efficient at rendering hundreds of thousands of blades!

### Links: 
* [Watch the release trailer on YouTube](https://youtu.be/h-xbFQRLNzk)
* [Download the demo from itch.io](https://symmetrybreak.itch.io/tasty-grass-shader-demo)
* [Buy it on the Unity Asset Store](https://u3d.as/3fvQ)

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
- Renders hundreds of thousands of blades often under one millisecond on a modern mid-range GPU.

### 🌬️Wind and collision system
- Simple and effective procedural wind
- Tweakable wind speed, strength and patterns
- Use sphere colliders to make objects interact with the grass

### 🌿Flexible
- Use custom textures for grass blades
- Create your own plants and flowers
- Also usable for ground debris - like fallen leaves and pebbles

### 🛫Easy to get started
- 14 presets for grass, flowers and debris included
- Several grass textures included
- 4 wind presets included

### ⛰️Support for Unity Terrain
- Grass can be assigned to entire terrain or to a single Texture Layer
- Built-in chunk system for optimal runtime performance on large terrains

### 🎲Support for any Unity Mesh
- Height controllable via vertex color.
- Vertex colors from mesh supported.
- Vertex colors from Polybrush supported.

### 🕶️Supports 3D (Forward and Deferred) and VR (Single-Pass Instanced and Multipass)

### 🧑‍💻Hack-friendly source code
- Customizable rendering material for stylistic rendering.
  - Support for [Amplify Shader Editor](https://assetstore.unity.com/packages/tools/visual-scripting/amplify-shader-editor-68570)
  - Support for custom shader code.
- Tasty Grass can be used without Unity components.
- Endpoints for custom terrain solutions included.
- All important functions are exposed.

## Requirements
- Support for [Shader-Compile Target 4.5](https://docs.unity3d.com/Manual/SL-ShaderCompileTargets.html). (DirectX 11 feature level 11+, OpenGL 4.3+, OpenGL ES 3.1+, Vulkan, Metal.)
- Unity 2021.3+
- Universal Rendering Pipeline 12.1+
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