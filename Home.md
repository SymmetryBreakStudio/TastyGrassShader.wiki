# Tasty Grass Shader v1.0.3
Check the sidebar for different documentation topics.

## Intro 
Tasty Grass Shader is a general-purpose procedural grass, flowers and clutter framework. It is compatible with all meshes and the Unity Terrain System. Leveraging modern graphics techniques such as Compute Shaders and Indirect Draw, it is very efficient at rendering hundreds of thousands of blades, often under one millisecond on a modern mid-range GPU.

Tasty Grass Shader works by pre-baking all grass blades into a mesh at load time. Pre baking gives the adv
### Links: 
* [Watch the release trailer on YouTube](https://youtu.be/h-xbFQRLNzk)
* [Download the demo from itch.io](https://symmetrybreak.itch.io/tasty-grass-shader-demo)
* [Buy it on the Unity Asset Store](https://u3d.as/3fvQ)

## Features
* **Carefully-crafted grass and clutter rendering system:**
	* Scriptable Object-based settings system.
	* Multiple templates for grass and wind included.
	* Separated baking and rendering pass for maximum runtime performance.
* **Powerful procedural generation system:**
	* Up to four customizable layers of randomness via textures.
	* Use any grayscale texture to control height, offset, bending, thickness, thickness apex and color.
	* Multiple ready-to-use noise textures included.
* **Effective Level-Of-Detail and Quality system:**
	* Control the density over distance via template settings and graphics quality settings.
	* Optional use of Alpha-Clipping for finer grass blade shapes.
	* Support for Multi-Sampling Anti-Aliasing (MSAA) and Alpha-To-Coverage in URP Forward for maximum visual fidelity.
* **Beautiful wind system:**
	* Simple and effective procedural wind system.
	* Tweakable speed, strength and tiling.
* **Collision system:**
	* Use sphere colliders to make objects interact with the grass.
* **Support for any Unity Mesh (experimental * ) :**
	* Height controllable via vertex color.
	* No Read/Write flag required.
	* Vertex colors from DCC assets supported.
	* Vertex colors from Polybrush supported.
* **Support for Unity Terrain:**
	* Grass can be assigned to entire terrain or to a single Texture Layer.
	* Built-in chunk system for optimal runtime performance on large terrains.
* **Hack-friendly source code:**
	* Tasty Grass can be used without Unity components.
	* Endpoints for custom terrain soloutions included.
	* All important functions are exposed.
* **3D (Forward and Deferred) and VR (Single-Pass Instanced and Multipass) are fully supported.**

*The feature works in editor, but is broken in build due to a potential Unity bug. See: https://issuetracker.unity3d.com/product/unity/issues/guid/UUM-72435

## Requirements
- Unity 2021.3+
- URP 12.1+
- Support for DirectX 11, Metal or Vulkan. (Compute Shader and Draw Indirect support required)

## FAQ
### How does Tasty Grass Shader work?
Tasty Grass Shader is procedual grass shader. Each blade is placed and formed based on multiple, customizable textures, which map to parameters such as height or color of a grass blade. A blade is represented by a single triangle, which can be further shaped into grass, and even pebbles, leaves and more.

Tasty Grass Shader stricly seperates creating the grass from rendering it. This gives a lot of room to increase visual richness, as users don't need to worrie about how procedual paramters affecting the performance. Everything expensive is done once at loading and then baked into a single mesh. At runtime, only effects such as wind are applied per-frame. Only the amount of grass and its size will affect performance.

### How is Tasty Grass Shader (TGS) different from other grass shaders?
Compared to solutions that rely on **geometry shaders** (meaning that the geometry is generated on-the-fly with a special GPU feature), Tasty Grass Shader benefits from this seperation performance wise. (Not to mention that geometry shaders have a upfront performance penality and are considered legacy by most GPU manufactors and are only kept around for backwards-compatibility reasons.)

Compared to soluations that rely on **GPU-Instancing** (that means repeating one or multiple meshe many times), Tasty Grass Shader benefits from its procedural approach, allowing for more visual variation. Also, using patches of grass may create issues with steep terrain, as these meshes may clip trough geometry. 

### How does Tasty Grass Shader integrate into Unity?
TGS is added to a Unity Terrain or a Mesh by a single Component. No additional setup is requiered. 

For global settings, a render feature may be added to the current render pipeline, which exposes settings such as LOD factor or global density.
### Can you add feature X?
We would be happy to hear from you about features you are missing. After all, we can not imagine all possible usecases or how important they are for you. Please get in touch with us via Discord, email or create an issue here.

## Support & Contact
If you encounter any issues or have questions, we are happy to help via:
* Discord: https://discord.gg/RgJxqkNYqR
* GitHub: https://github.com/SymmetryBreakStudio/TastyGrassShader
* Email: support@symmetrybreak.com 

## Further Notes
* The skybox which is used for the screenshots is not included in the package.

## Roadmap & Feature Requests
[Please refer to our GitHub issues page.](https://github.com/SymmetryBreakStudio/TastyGrassShader/issues)
___