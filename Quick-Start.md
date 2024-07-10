# Before you start
As always make sure you have the most recent version of Tasty Grass Shader installed.
## Issues with Tasty Grass Shader + AMD GPUs + DirectX 11/12
When using Tasty Grass Shader with AMD GPUs and DirectX 11 or 12, it will crash Unity. In the most recent version, TGS will ask you if you want to apply the workaround manually.
> [!WARNING]
> Even if you don't have this issue, it will still affect all your players with AMD GPUs who are using Windows, unless you apply the workaround.
### Applying the workaround automatically
Starting with 1.0.3, after you start Unity, TGS will detect if you have settings affected by the bug and display a dialogue box. Simply selected ``Switch to Vulkan``.
### Applying the workaround manually
1. Navigating to your Player Settings -> Standalone -> Other Settings
2. Uncheck ``Auto Graphics API for Windows``
3. Add ``Vulkan`` as a Graphics API.
4. Remove any instance of ``Direct3D11`` and ``Direct3D12``
5. Restart the Editor.

![grafik](https://github.com/SymmetryBreakStudio/TastyGrassShader/assets/18037091/12893b3d-4930-4126-8657-ea1187293979)

Any updates will be announced on [Discord](https://discord.gg/RgJxqkNYqR) and in the [GitHub issue](https://github.com/SymmetryBreakStudio/TastyGrassShader/issues/10). 

# ⛰️ For Level-Artists

## Adding Grass to a Mesh / MeshFilter and MeshRenderer
1. Add the "Tasty Grass Shader For Mesh" component to your Game-Object.
2. Add a new layer. 
3. Click on the new layer, open the Quick Settings section and select a preset.

> [!NOTE]
> The mesh must be readable. In most cases, Tasty Grass Shader can assist you in importing your Mesh as readable. [See the Unity documentation for more details.](https://docs.unity3d.com/ScriptReference/Mesh-isReadable.html) 

## Adding Grass to a Terrain / Unity Terrain
1. Add the "Tasty Grass Shader For Terrain" Component to your Game-Object.
2. Add a new layer. 
3. Click on the new layer, open the Quick Settings section and select a preset.

### Grow Grass only a specific terrain layer
1. Set the target terrain layer. 
2. Set the Distribution to "By Terrain Layer"

### Blend the grass with the colour of the ground (new in 2.0)
1. Select the target terrain layer.
2. In the quick settings, adjust the cammouflage slider.

> [!NOTE]
> This feature is currently only compatible with Terrain.

## Grass Painting Tool (new in 2.0)
1. Set the distribution of your Layer to "Tasty Grass Shader Paint Tool".
2. Open the paint tool by clicking the Tasty Grass Shader Icon in the Unity Toolbox. TODO INSERT PICTURE
3. Make sure to select the right layer in the "Target" section.
4. Start painting by draging the mouse over the terrain while holding the left mouse button.
5. Erase grass by holding shift.

> [!TIP]
> You can use the "+", "-" and "=" buttons the terrain splatmapt section to add, remove or clone from the terrains splatmap. For example the clone ("=") function can be very usefully as a starting point.

> [!NOTE]
> The terrain must have a Terrain Collider Component for the painting tool to work.

> [!NOTE]
> The internal resolution of the distributuion map is tied to the heightmap resolution of the terrain.

## Make Objects Collide With Grass
1. Add the ``Symmetry Break Studio/Tasty Grass Shader/Collider`` Component to the Gameobject.
2. Adjust the size to your desire. 

> [!TIP]
> For best results, make the collider radius slightly bigger than the object it-self.

> [!NOTE]
> You can only have up to 8 colliders per Tasty Grass Shader Instance (= a mesh or a chunk on a Terrain).

# 🎇 For Technical-Artists

## Adding Global Quality Settings
1. Navigate to your ``Universal Renderer Data`` Asset (often called ``ForwardRenderer.asset``), used by your current ``Universal Render Pipeline Asset``. 
2. Click ``Add Renderer Feature`` and click ``Tasty Grass Shader Global Settings``.

The general idea is to have multiple ``Universal Renderer Data`` assets for different levels of fidelity. 
## Control settings via Code
Alternatively, you can also change the global settings via code.
> [!NOTE]
> You still need the ``Tasty Grass Shader Global Settings`` to be added to the ``Universal Renderer Data`` as shown above.

> [!WARNING]
> Currently, this modifies the underlying asset. A better API for controlling the settings might be added on demand.
```
//...
TastyGrassShaderGlobalSettings settings = TastyGrassShaderGlobalSettings.lastActiveInstance;
if(settings != null){
    settings.densityScale = 0.5f;
}
//...
```
## Making Your Own Presets
### How Tasty Grass Shader Works
Tasty Grass Shader, at its core, can be seen as a *glorified triangle spamer*. Given a mesh, Tasty Grass Shader will procedually generate thoundsands of triangles on top. With the help of textures and coloring, these triangles create the ilussion of grass, dandelions or other clutter.

> [!NOTE]
> The choice of triangles over quads or other shapes is for both performance and aestetical reasons. Triangles are the most minimal way to represent a surface, making it suitable for usages in high quantities. Also, they only have a singular intersection point with the ground, with avoids issues like grass growing out of the air, reducing head-ache for artists.

Each blade (or triangle) is internaliy defined by these proerties:

* Height: How tall the blade grows.
* Width: How wide the blade reaches to the side.
* Thickness: How thick a blade is.
* Thickness Apex: How skewed the blade is.
* Offset: How much the blade is lifted of the ground.
* Colour: The colour of the blade.

To add variation these values are controlled via a texture is used. This texture is called the **noise texture**.  For each grass blade that is spawned, the noise texture is sampled at the location of the blade. The texture value is then uses to controll these properties. For better control, each proertie is **remaped** from the texture value of 0->1 to Min->Max. This package of noise texture and remaping ranges is called a **noise layer**, which there four in total.

After the blade has been generated, various effects can be applied, such as twirl or flatten. For many things, twirl is usefull to add percieved volume to the grass.

# 💻 For Programmers

## Implementing a load screen (New in 2.0)
When a level is loaded, Tasty Grass Shader may not finish baking all chunks yet, resulting in unpleasint pop-ins.

To know for how long you need to display a load screen, you can use the ``TgsGlobalStatus`` class. Use the ``areAllInstancesReady`` field as an indicator if the scene is ready to be presented yet.

# 🖼️ For 2D-Artists

## Using Textures (New in 2.0)
Textures in Tasty Grass Shader may only use a triangle shaped section of the triangle. If you want to create textures, use this reference
TODO Image Here.


# Glosary
## Preset (``TgsPreset.cs``)
A Scritpable Object, containing all settings requiered to bake grass. It is rather advanced and indented for Technical-Artists.
## Layers
A layer referes to an automatically managed instance of Tasty Grass Shader, defined by Quick Settings a Preset and Terrain/Mesh specific options. 
## Quick Settings
A collection of simplified settings, intendet to fine-tune the appearence of the preset to better fit into the final scene. Intendet for Level-Artists.
## Instance (``TgsInstance.cs``)
An instance referes to single mesh of grass, controlled by a preset. Technically, the "Tasty Grass Shader for Terrain" and "Tasty Grass Shader for Mesh" are wrappers over one or multiple instances.
## Chunk
In the case of Tasty Grass Shader, a chunk describes a square-shaped part of a Unity Terrain. Diving the terrain into chunks is neccessary to reach aceptable performance levels. A small chunk size is ussually better for te GPU, because the level-of-detail can be adjusted more granular. However, it increases the amount of CPU overhead. For the best performance, a carefull balance must be choosen. 
## Baking (``TgsInstance.cs``, ``TastyGrassShaderCompute.compute``)
Describes the proccess of placing grass on a given mesh (or terrain chunk) and storing it in a GPU-Buffer using a preset. This process is rather computaional heavy, so it is executed as few times as possible. It is executed on the GPU as an compute-shader, found in ``TastyGrassShaderCompute.compute``.
 
___