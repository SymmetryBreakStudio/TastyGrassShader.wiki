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

### How can I change the grass properties?
- Select the desired preset in the folder GrassSettings
- Right click -> properties...

### How is the color of the flowers generated?
- In the properties of Flowers.asset, there are several noise maps
- this noise map is applied to the terrain
- each one controls the distribution of one color: white in noisemap = 100% color opacity

### What controls the exact placement of leaf blades?
TODO

### How do you make sure that flowers of different types don't spawn on top of each other?

### How can I add a new grass layer?
- select the terrain you want to add grass to
- in inspector, add another element under "layers"

### What is the difference between Terrain Properties and Layer Properties?
- Terrain Properties affect the existing terrain
  - Which grass layers there are
  - which wind preset is used
- Layer Properties (GrassSettings): changes the material you apply
  - grass parameters
  - modifiers to wind settings

### What is the terrain splatmap?
You can use painted terrain to add/remove grass quickly. Example workflow: Add grass to all terrain with grass texture, then add small areas with flowers by hand

To change the splatmap:
- select terrain
- paint terrain -> paint texture
- in the layer palette, select the texture you want to paint with
-- the checkbox needs to be checked
-- AND it needs to be selected by clicking

### Can you add feature X?
We would be happy to hear from you about features you are missing. After all, we can not imagine all possible use cases or how important they are for you. Please get in touch with us via Discord, email or create an issue here.
