# Tasty Grass Shader v1.0.3
Check the sidebar for different documentation topics.

## Intro 
Tasty Grass Shader is a general-purpose procedural grass, flowers and clutter framework. It is compatible with all meshes and the Unity Terrain System. Leveraging modern graphics techniques such as Compute Shaders and Indirect Draw, it is very efficient at rendering hundreds of thousands of blades, often under one millisecond on a modern mid-range GPU.

Tasty Grass Shader works by baking all blades and clutter for each object into a mesh at loading time. These meshes are specially compressed to be easy on bandwidth and video memory. Baking the 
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
### How is Tasty Grass Shader (TGS) different from other grass shaders?
TGS is a prod
Short answer: TGS pre-bakes the shape and placement of each blade once per level load. 

* Two technologies, geometric and heightmap.
* Geometric is used by TGS and many others, heightmap rather esoteric, but sometimes usefull for aestetic reasons.
* Geometry may be pre-made or procedual, TGS uses procedual.
* Procedual may be via geometry shaders or otherwise. TGS uses compute shaders for baking and clasic vertex-fragment for rendering.
  * Geometry shaders are avoided nowadays, since they have a high performance penality and are easily out-performed by other solutions.
* TGS uses a compute shader to bake a mesh. Each blade is a single triangle, which is stored in a specially compressed way to reduce memory bandwidth.

### How does Tasty Grass Shader integrate into Unity?
TGS is added to a Unity Terrain or a Mesh by a single Component. No additional setup is requiered. For global settings, a render feature may be added to the current render pipeline, which exposes settings such as LOD factor or global density.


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