## FAQ
### How does Tasty Grass Shader work?
Tasty Grass Shader can be seen as a *glorified triangle spamer*. Given a mesh or terrain, Tasty Grass Shader will procedually generate thoundsands of triangles on top of it. With the help of textures and coloring, these triangles create the ilussion of grass, dandelions or other clutter.

Tasty Grass Shader strictly separates creating the grass from rendering it. This gives a lot of room to increase visual richness, as users don't need to worry about how procedural parameters affecting the performance. Everything expensive is done once at loading and then baked into a single mesh. At runtime, only effects such as wind are applied per-frame. Only the amount of grass and its size will affect performance.

### How is Tasty Grass Shader (TGS) different from other grass shaders?
Compared to solutions that rely on **geometry shaders** (meaning that the geometry is generated on-the-fly with a special GPU feature), Tasty Grass Shader benefits from this separation performance wise. (Not to mention that geometry shaders have a upfront performance penalty and are considered legacy by most GPU manufactures and are only kept around for backwards-compatibility reasons.)

Compared to solutions that rely on **GPU-Instancing** (that means repeating one or multiple meshes many times), Tasty Grass Shader benefits from its procedural approach, allowing for more visual variation. Also, using patches of grass may create issues with steep terrain, as these meshes may clip through geometry. 

### How does Tasty Grass Shader integrate into Unity?
TGS is added to a Unity Terrain or a Mesh by a single Component. No additional setup is required. 

For global settings, a render feature may be added to the current render pipeline, which exposes settings such as LOD factor or global density.

### Can you add feature X?
We would be happy to hear from you about features you are missing. After all, we can not imagine all possible use cases or how important they are for you. Please get in touch with us via Discord, email or create an issue here.
