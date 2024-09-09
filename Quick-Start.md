# Before you start
* As always, make sure you have the most recent version of Tasty Grass Shader installed.
  * **Before you install a newer version, remove the old installation folder found in "Assets/Symmetry Break Studio/Tasty Grass Shader".**
* Tasty Grass Shader requires no further action after installation via the Unity Package Manager.

# ⛰️ For Level-Artists

## Adding Grass to a Mesh / MeshFilter and MeshRenderer
1. Add the "Tasty Grass Shader For Mesh" component to the Game Object you want to use.
2. Add a new layer. 
3. Click on the new layer, open the Settings section and select a preset.

> [!NOTE]
> The mesh must be readable. In most cases, Tasty Grass Shader can assist you in importing your Mesh as readable. [See the Unity documentation for more details.](https://docs.unity3d.com/ScriptReference/Mesh-isReadable.html) 

### Paint grass using vertex colors (requieres the [PolyBrush Package](https://docs.unity3d.com/Packages/com.unity.polybrush@1.1/manual/index.html))
1. Select the layer you want to paint grass on.
2. Set the distribtuion to a color that should mask the grass, for example "Red".
3. Open the Polybrush window and start painting on the mesh, using the color you previously selected.

> [!NOTE]
> Some meshes might have a white vertex color by default, leading to grass growing everywhere. You need to use a black brush then to remove grass.

## Adding grass to a Terrain / Unity Terrain
1. Add the "Tasty Grass Shader For Terrain" Component to your Game Object.
2. Add a new layer. 
3. Click on the new layer, open the Settings section and select a preset.

### Grow grass on only a specific terrain layer
1. Set the target terrain layer. 
2. Under the layer's Distribution settings, choose the option "By Terrain Layer".

### Blend the grass with the color of the ground (new in 2.0)
1. Select the target terrain layer.
2. In the settings, adjust the Camouflage slider.

### Adjust the slope cut-off
1. Select the target terrain layer.
2. In the settings, adjust the Slope Bias slider.

### Paint Grass by Hand (new in 2.0)
1. Under the layer's Distribution settings, choose the option "Tasty Grass Shader Paint Tool".
2. Open the paint tool by clicking the Tasty Grass Shader Icon in the Unity Toolbox. (Note that this tool will only show if you select a terrain)
![grafik](https://github.com/user-attachments/assets/8b47073a-df58-4eda-9aa8-8168d61556b7)
3. Make sure to select the right terrain layer in the "Target" section.
4. Start painting by dragging the mouse over the terrain while holding the left mouse button.
5. Erase grass by holding Shift and dragging the left mouse button.

> [!TIP]
> You can use the "+", "-" and "=" buttons on the Terrain Splatmap section to add, remove or clone from the terrain's splatmap. For example, the clone ("=") function can be very useful as a starting point.

> [!NOTE]
> The terrain must have a Terrain Collider Component for the painting tool to work.

> [!NOTE]
> The internal resolution of the distribution map is tied to the heightmap resolution of the terrain.


## Adding a Collider
1. Add the ``Symmetry Break Studio/Tasty Grass Shader/Collider`` Component to the Game Object.
2. Adjust the size to your desire. 

> [!TIP]
> For best results, make the collider radius slightly bigger than the object itself.

> [!NOTE]
> You can only have up to 8 colliders per Tasty Grass Shader Instance (= a mesh or a chunk on a Terrain).

# 🎇 For Technical-Artists

## Adding Global Quality Settings
1. Navigate to your ``Universal Renderer Data`` Asset (often called ``ForwardRenderer.asset``), used by your current ``Universal Render Pipeline Asset``. 
2. Click ``Add Renderer Feature`` and select ``Tasty Grass Shader Global Settings``.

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
>Tasty Grass Shader can be seen as a *glorified geometry spamer*. Given a mesh or terrain, Tasty Grass Shader will procedually generate thoundsands of triangles on top of it. With the help of textures and coloring, these triangles create the ilussion of grass, dandelions or other clutter.

> [!NOTE]
> The choice of triangles over quads or other shapes is for both performance and aestetical reasons. Triangles are the most minimal way to represent a surface, making it suitable for usages in high quantities. Also, they only have a singular intersection point with the ground, with avoids issues like grass growing out of the air, reducing head-ache for artists.

Each blade (or triangle) is internally defined by these properties:

* Height: How tall the blade grows.
* Angle: How wide the blade reaches to the side.
* Thickness: How thick a blade is.
* Skew: How skewed the blade is.
* Offset: How much the blade is lifted of the ground.
* Color: The color of the blade.

![Grass schema](https://github.com/user-attachments/assets/829b6b3a-efe0-413a-8628-668260b46200)

To add variation, these values are controlled via a texture is used. This texture is called the **noise texture**.  For each grass blade that is spawned, the noise texture is sampled at the location of the blade. The texture value is then used to control these properties. For better control, each of the properties is **remapped** from the texture value of 0->1 to Min->Max. This package of noise texture and remapping ranges is called a **noise layer**, of which there are four in total.

After the blade has been generated, various effects can be applied, such as twirl or flatten. For many things, twirl is useful to add perceived volume to the grass.

We recommend copying existing presets as starting points, and from there on to play around with different values to get a feeling for the tool.

## Change the Lighting Model / Customize the Rendering Material (new in v2.1)
If you have specific stylistic or other rendering requirements for your project, you might want to replace the rendering material/shader.

### Create a custom shader for Tasty Grass Shader
#### Via Amplify Shader Editor
1. Duplicate the template/reference shader file found in "Assets/SymmetryBreakStudio/TastyGrassShader/Shaders/AmplifyShaderEditor/TgsCustomAmplifyShaderExample.shader" into a folder of your own.
1. Create a material from your new shader.
1. Open the Universal Rendering Data. You may need to add a "Tasty Grass Shader Global Settings" rendering feature if not present.
1. Set the ``Custom Rendering Material`` to the new material you have created.
#### Via Shader Code
This is more advanced, but usefull if you want total control over the shader. There isn't a clear path from here, but there are a few notes and starting points:
* ``TastyGrassShaderCommon.hlsl`` is the rendering pipeline indiependent core. It contains all functions required to handle the data that is created from the Tasty Grass Shader, as well as all variable names that are used by the Tasty Grass Shader rendering system.
* ``TastyGrassShaderURP.shader`` is a greate starting point, as it only contains code from Tasty Grass Shader that is used for the Universal Rendering Pipeline. This also a great example to see how to use the functions in ``TastyGrassShaderCommon.hlsl`` are used in practice.


# 💻 For Programmers

## Implementing a load screen (New in 2.0)
When a level is loaded, Tasty Grass Shader may not finish baking all chunks yet, resulting in unpleasant pop-ins.

To know for how long you need to display a load screen, you can use the ``TgsGlobalStatus`` class. Use the ``areAllInstancesReady`` field as an indicator if the scene is ready to be presented yet.

# 🖼️ For 2D-Artists

## Creating Textures (New in 2.0)
Textures in Tasty Grass Shader may only use a triangle shaped section of the triangle and not the full texture. For reference, it is best to look at the provided textures found in "Assets/SymmetryBreakStudio/TastyGrassShader/Textures/Shapes". Alternatively, textures that were already created using the full texture size, may use the ``Triangle Center`` layout in the Preset, which uses an alternative shapes, intended for such cases.

# Glossary
## Preset (``TgsPreset.cs``)
A Scriptable Object, containing all settings required to bake grass. It is rather advanced and intended for Technical Artists.
## Layers
A layer refers to an automatically-managed instance of Tasty Grass Shader, defined by Settings and Preset and Terrain/Mesh specific options. 
## Instance (``TgsInstance.cs``)
An instance refers to a single mesh of grass, controlled by a preset. Technically, the "Tasty Grass Shader for Terrain" and "Tasty Grass Shader for Mesh" are wrappers over one or multiple instances.
## Chunk
In the case of Tasty Grass Shader, a chunk describes a square-shaped part of a Unity Terrain. Diving the terrain into chunks is necessary to reach acceptable performance levels. A small chunk size is usually better for the GPU, because the level-of-detail can be adjusted more granular. However, it increases the amount of CPU overhead. For the best performance, a careful balance must be chosen. 
## Baking (``TgsInstance.cs``, ``TastyGrassShaderCompute.compute``)
Describes the process of placing grass on a given mesh (or terrain chunk) and storing it in a GPU-Buffer using a preset. This process is rather computationally heavy, so it is executed as few times as possible. It is executed on the GPU as an compute-shader, found in ``TastyGrassShaderCompute.compute``.
 
___