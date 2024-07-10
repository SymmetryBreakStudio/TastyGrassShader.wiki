# Before you start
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

# Quick Start
## Adding Grass to a Mesh / MeshFilter and MeshRenderer
1. Add the "Tasty Grass Shader For Mesh" component to the Gameobject you want to use.
2. Add a new layer. 
3. Click on the new layer, open the Quick Settings section and select a preset.

> [!NOTE]
> The mesh must be readable. In most cases, Tasty Grass Shader can assist you in importing your Mesh as readable. [See the Unity documentation for more details.] (https://docs.unity3d.com/ScriptReference/Mesh-isReadable.html) 

## Adding Grass to a Terrain / Unity Terrain
1. Add the "Tasty Grass Shader For Terrain" Component to the Gameobject.
2. Add a new layer. 
3. Click on the new layer, open the Quick Settings section and select a preset.

### Grow Grass only a specific terrain layer
1. Set the target terrain layer. 
2. Set the Distribution to "By Terrain Layer"

### Blend the grass with the colour of the ground (new in 2.0)
1. Select the target terrain layer.
2. In the quick settings, adjust the cammouflage slider.

### Paint Grass by Hand (new in 2.0)
1. Set the distribution to "Tasty Grass Shader Paint Tool".
2. Open the paint tool by clicking the Tasty Grass Shader Icon the Unity Toolbox.
3. Make sure to select the right layer in the "Target" section.
4. Start painting by draging the mouse over the terrain while holding the left mouse button.
5. Erase grass by holding shift.

> [!TIP]
> You can use the "+", "-" and "=" buttons the terrain splatmapt section to add, remove or clone from the terrains splatmap.

> [!NOTE]
> The terrain must have a Terrain Collider Component.

> [!NOTE]
> The internal resolution of the distributuion map is tied to the heightmap resolution of the terrain.


## Adding a Collider
1. Add the ``Symmetry Break Studio/Tasty Grass Shader/Collider`` Component to the Gameobject.
2. Adjust the size to your desire. 

> [!TIP]
> For best results, make the collider radius slightly bigger than the object it-self.

> [!NOTE]
> You can only have up to 8 colliders per Tasty Grass Shader Instance (a mesh or a chunk on a Terrain).

## Adding Global Quality Settings
1. Navigate to your ``Universal Renderer Data`` Asset (Often called ``ForwardRenderer.asset``), used by your current ``Universal Render Pipeline Asset``. 
2. Click ``Add Renderer Feature`` and click ``Tasty Grass Shader Global Settings``.

The general idea is to have multiple ``Universal Renderer Data`` assets for different levels of fidelity. 
### Via Code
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

## Implementing a load screen (New in 2.0)
TODO


## Using Textures (New in 2.0)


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