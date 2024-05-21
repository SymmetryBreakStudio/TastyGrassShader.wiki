*This is an auto-generated listing of all tooltips used within the asset.*

## Tgs For Mesh Filter

### General
 * `Bake Settings`: The bake settings used for this object.
 * `Quick Settings`: Use to quickly modify the bake settings.
 * `Wind Settings`: Wind setting used for this object.

### Vertex Color Masking
 * `Density From Mesh Color Channel`: If, and what, vertex color channel to mask the grass growing on this object.

### Other
 * `Max Blades Per Mesh Triangle`: The maximal amount of blades per triangle on the mesh. Increase when increasing the density doesn't add new blades. Keep as low as possible to avoid issues with memory.

## Tgs For Unity Terrain

### General
 * `Bake Settings`: The bake settings used for this object.
 * `Quick Settings`: Use to quickly modify the bake settings.
 * `Wind Settings`: Wind setting used for this object.

### Terrain Layer Masking
 * `Mask Density By Terrain Texture Layer`: Enable to let the grass only grow on a certain terrain layer.
 * `Terrain Layer Index`: The index of the chosen terrain layer.

### Advanced
 * `Size Per Chunk`: The size of a chunk. Smaller settings will make the LOD factor more efficient especially on weaker GPUs. If the chunks are too small however, there will be significant CPU overhead. A good value is usually between 16 and 48.

### Debugging
 * `Show Chunks Bounds`: Shows the bounds of all terrain chunks in editor.

## Quick Settings

### Common
 * `Scale`: The additional scaling factor for the height of the grass blades.
 * `Tiling`: The additional tiling factor for noise textures of the grass.
 * `Density`: The final scaling factor for the density of the grass blades.

### Color
 * `Tint`: The final color tint for any grass blades.
 * `Hue Shift`: Shifts the hue for all colors. Useful to alter the look.
 * `Saturation`: Controls the saturation of the grass. Useful to alter the look.

## Tasty Grass Shader Global Settings

### Global Quality Settings
 * `Lod Scale`: Global multiplication for of the LOD.
 * `Lod Falloff Exponent`: The exponent for the internal LOD factor. Higher values will reduce the amount of blades visible at distance. This can be used to improve performance.
 * `Allow Alpha Clipping`: Mobile GPUs may benefit from disabling this setting. It will however turn grass blades into simple triangles.
 * `Density Scale`: Global multiplication for the density value.

## Noise Setting
 * `Disable`: If set to 1, this layer will not be applied.
 * `Tiling`: Tiling factor of the noise texture. Larger values will lead to more repetition. Note that the final values gets divided by 100.
 * `Value Scale`: Scale applied to the raw noise value texture, before being passed to the modifiers. Practically the same as a contrast modifier in image editing.
 * `Value Offset`: Offset applied to the raw noise value texture, before being passed to the modifiers. Practically the same as a brightness modifier in image editing.

### Modifiers
 * `Height`: The height of a grass blade. Negative values will internally be clamped to 0.0, so you can have negative numbers here for masking.
 * `Offset`: How far the blade should be created from the geometry. Negative values will internally be clamped to > 0.0, so you can have negative numbers here for masking. You can use this settings to get experimental, for example to create simple flowers (see the flowers preset for that).
 * `Width`: The side-extending width of a blade. Negative values will internally be clamped to 0.0, so you can have negative numbers here for masking.
 * `Thickness`: The thickness of a blade.
 * `Thickness Apex`: The apex or mid-point of the thickness.
 * `Color Influence`: How much the color property will blend in color to the blade. Negative values will internally be clamped to 0.0, so you can have negative numbers here for masking.
 * `Color`: The color to blend in on top of the grass blade, controlled by Color Influence.

## Tgs Bake Settings

### Runtime Quality
 * `Base Lod Factor`: The base LOD scale for this bake setting. For settings that create smaller blades, also use smaller values here.
 * `Cast Shadows`: Whether to cast shadows.
 * `Shadow View Distance`: In relation to the LOD, how far shadows should be rendered. Useful as an extra optimization.

### Pixel-based Shaping
 * `Use Alpha Clipping`: Whether to use Alpha-Clipping and Alpha-To-Coverage. If you don't use any settings from the "Pixel-based Shaping" category, you may disable this for better performance. 
 * `Alpha Clipping View Distance`: In relation to the LOD, how far alpha clipping should be used. Useful as an extra optimization.
 * `Upper Arc`: The strength of the upper arc. Lower values lead to stronger arcs.
 * `Lower Arc`: The strength of the lower arc. Higher values lead to stronger arcs.
 * `Tip Rounding`: Values greater than 0 will introduce a more rounded shape. Helpful for stylization.

### Wind
 * `Wind Intensity Scale`: Scaling factor for the current wind settings. A value of 0 will disable wind interaction entirely, which is useful for ground clutter.
 * `Wind Pivot Offset`: The offset of the pivot along the growing direction, used for rotating the grass blades in the wind. If you create things like flowers that have height offset applied to them, use this value to make the rotation look correct again.

### Shading
 * `Ground Color`: The color of the ground the grass is growing on. Use this to better blend the grass into the environment.
 * `Smoothness`: The PBR smoothness used for shading.

### Base Settings
 * `Density`: How much grass to create approximately per square meter.
 * `Grow Direction`: The growing direction of the grass. Other values than (0, 1, 0) can be used to create ground clutter.
 * `Grow Direction By Surface Normal`: Whether to grow in the upwards direction (at 0.0) or the surface normals (at 1.0).
 * `Scruffiness`: How much variation there should be in the grass growing directions. Also affects shading normals.
 * `Limpness`: How much the tip should be moved back to the ground. Moderate values are good to create ground clutter.
 * `Clump Count`: How many blades should be created at the same position. Note that blades can't be created across multiple triangles.
 * `Minimal Height`: If a blade is smaller than this threshold, it will be removed.
 * `Twirl`: How much the blade is twisted around its center. Even small values greatly enhance the voluminousness of a grass field.
 * `Flatten`: How much the blade vertices are flattened, based on the ground normal. Can be used to create ground clutter.
 * `Collider Influence`: How strongly the blades should be pushed away by colliders.

### Stem
 * `Stem Generate`: Generates a stem. Useful for flowers or other plants. Will only create one stem per clump.
 * `Stem Color`: The color of the stem.
 * `Stem Thickness Ratio`: The thickness of the stem in relation to the blade thickness.

### Layers
 * `Noise Texture 0`: The noise texture used for Layer 0.
 * `Noise Layer 0`: The settings used for Layer 0.
 * `Noise Texture 1`: The noise texture used for Layer 1.
 * `Noise Layer 1`: The settings used for Layer 1.
 * `Noise Texture 2`: The noise texture used for Layer 2.
 * `Noise Layer 2`: The settings used for Layer 2.
 * `Noise Texture 3`: The noise texture used for Layer 3.
 * `Noise Layer 3`: The settings used for Layer 3.

### Internal
 * `Base Material With Alpha Clipping`: The material used if alpha clipping is enabled.
 * `Base Material With Out Alpha Clipping`: The material used if alpha clipping is disabled.

## Tgs Wind Settings
 * `Direction`: The direction of the wind in degrees.
 * `Strength`: The strength of the wind.
 * `Patch Size`: The size of a wind patch. Smaller values may create more believable settings.
 * `Speed`: The speed of how fast the wind patches move.

## Tgs Collider
 * `Radius`: The radius of the collider.

