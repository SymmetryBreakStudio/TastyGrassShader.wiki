# Before you start
## Issues with Tasty Grass Shader + AMD GPUs + DirectX 11/12
When using Tasty Grass Shader with AMD GPUs and DirectX 11 or 12, it will crash Unity. In the most recent version, TGS will ask you if you want to apply the workaround manually.
> [!WARNING]
> Even if you don't have this issue, it will still affect all your players with AMD GPUs, unless you apply the workaround.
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
1. (Import the Tasty Grass Package into your project.)
2. Select the Gameobject you want to grow grass on.
3. Add the ``Tasty Grass Shader For Mesh`` component to the Gameobject.

> [!NOTE]
> You may need to adjust the ``Max Blades Per Mesh Triangle`` value, if increasing the density doesn't add any further grass blades. But due to GPU memory usage, this value should also be keep as low as possible.

## Adding Grass to a Terrain / Unity Terrain
1. (Import the Tasty Grass Package into your project.)
2. Select the Gameobject you want to grow grass on.
3. Add the ``Tasty Grass Shader For Terrain`` Component to the Gameobject.

### Use a Terrain Layer as Mask.

1. Enable the ``Mask Density By Terrain Layer`` option.
2. Use the terrain layer index to select the layer you wish to grow grass on. 

The index is equivalent to the position of the layer in the Paint Terrain -> Paint Texture UI, counting from left to right and starting at 0. 

### Changing the Appearance
* Choose a different ``Bake Setting`` for different kinds of clutter.
* Use the quick settings to fine-tune the look to your desire.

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
___