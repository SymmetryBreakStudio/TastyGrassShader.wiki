# Tasty Grass Shader v1.0.3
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
- Separated baking and rendering pass into a mesh at load time for maximum runtime performance. 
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

### 🎲Support for any Unity Mesh (experimental)
- Height controllable via vertex color.
- No Read/Write flag required.
- Vertex colors from DCC assets supported.
- Vertex colors from Polybrush supported.

### 🕶️Supports 3D (Forward and Deferred) and VR (Single-Pass Instanced and Multipass)

### 🧑‍💻Hack-friendly source code
- Tasty Grass can be used without Unity components.
- Endpoints for custom terrain solutions included.
- All important functions are exposed.

## Requirements
- Support for DirectX 11, Metal or Vulkan. (Compute Shader and Draw Indirect support required)
- Unity 2021.3+
- Universal Rendering Pipeline 12.1+
- (Unity 1.6+)

## FAQ
### How does Tasty Grass Shader work?
Tasty Grass Shader is procedural grass shader. Each blade is placed and formed based on multiple, customizable textures, which map to parameters such as height or color of a grass blade. A blade is represented by a single triangle, which can be further shaped into grass, and even pebbles, leaves and more.

Tasty Grass Shader strictly separates creating the grass from rendering it. This gives a lot of room to increase visual richness, as users don't need to worry about how procedural parameters affecting the performance. Everything expensive is done once at loading and then baked into a single mesh. At runtime, only effects such as wind are applied per-frame. Only the amount of grass and its size will affect performance.

### How is Tasty Grass Shader (TGS) different from other grass shaders?
Compared to solutions that rely on **geometry shaders** (meaning that the geometry is generated on-the-fly with a special GPU feature), Tasty Grass Shader benefits from this separation performance wise. (Not to mention that geometry shaders have a upfront performance penalty and are considered legacy by most GPU manufactures and are only kept around for backwards-compatibility reasons.)

Compared to solutions that rely on **GPU-Instancing** (that means repeating one or multiple meshes many times), Tasty Grass Shader benefits from its procedural approach, allowing for more visual variation. Also, using patches of grass may create issues with steep terrain, as these meshes may clip through geometry. 

### How does Tasty Grass Shader integrate into Unity?
TGS is added to a Unity Terrain or a Mesh by a single Component. No additional setup is required. 

For global settings, a render feature may be added to the current render pipeline, which exposes settings such as LOD factor or global density.

### Can you add feature X?
We would be happy to hear from you about features you are missing. After all, we can not imagine all possible use cases or how important they are for you. Please get in touch with us via Discord, email or create an issue here.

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