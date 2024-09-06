*This is an auto-generated listing of all tooltips used within the asset.*

## Tgs For Mesh
 * `Wind Settings`: Wind setting used for this object.

## Tgs For Unity Terrain
 * `Wind Settings`: Wind setting used for this object.

### Debugging
 * `Show Chunks Bounds`: Shows the bounds of all terrain chunks in editor.

## Settings
 * `Preset`: The preset used. Must not be null.

### Common
 * `Amount`: Final scaling factor for the amount of the grass blades.
 * `Height`: Additional scaling factor for the height of the grass blades.
 * `Thickness`: Additional scaling factor for the thickness of the grass blades.
 * `Angle`: Additional scaling factor for the thickness of the grass blades.
 * `Tiling`: The additional tiling factor for noise textures of the grass.

### Color
 * `Tint`: The final color tint for any grass blades.
 * `Hue Shift`: Shifts the hue for all colors. Useful to alter the look.
 * `Saturation`: Controls the saturation of the grass. Useful to alter the look.
 * `Camouflage`: How much the color of the ground should be adapted. Currently only works with terrain. 

## Tasty Grass Shader Global Settings

### Visual
 * `Custom Rendering Material`: Optional custom material for rendering. If None/Null the default internal material will be used. Helpful, when using custom lighting models or other assets/effects that affect the global rendering are used. See the TgsAmplify
 * `No Alpha To Coverage`: Fixes alpha issues with XR by disabling alpha to coverage and using simple alpha clipping instead. Note that this prevents MSAA from working with the grass. May only work with the default TGS shader/customRenderingMaterial is set to null.

### Performance & Quality
 * `Max Bakes Per Frame`: The maximum amount of instances that are baked per frame.
 * `Density Scale`: Global multiplication for the amount value.
 * `Lod Falloff Exponent`: The exponent for the internal LOD factor. Higher values will reduce the amount of blades visible at distance. This can be used to improve performance.
 * `Lod Scale`: Global multiplication for of the LOD.

## Noise Setting
 * `Disable`: If set to true, this layer will not be applied.
 * `Solo`: Isolate this layer.
 * `Texture`: The noise texture used. Must not be null.
 * `Tiling`: Tiling factor of the noise texture. Larger values will lead to more repetition. Note that the final values gets divided by 100.
 * `Value Scale`: Scale applied to the raw noise value texture, before being passed to the modifiers. Practically the same as a contrast modifier in image editing.
 * `Value Offset`: Offset applied to the raw noise value texture, before being passed to the modifiers. Practically the same as a brightness modifier in image editing.

### Modifiers
 * `Height`: The height of a grass blade. Negative values will internally be clamped to 0.0, so you can have negative numbers here for masking.
 * `Offset`: How far the blade should be created from the geometry. Negative values will internally be clamped to > 0.0, so you can have negative numbers here for masking. You can use this settings to get experimental, for example to create simple flowers (see the flowers preset for that).
 * `Angle`: The side-extending width of a blade. Negative values will internally be clamped to 0.0, so you can have negative numbers here for masking.
 * `Thickness`: The thickness of a blade. Negative values will lead to inwards bended blades, while positive to outwards bended.
 * `Skew`: The apex or mid-point of the thickness.
 * `Color Influence`: How much the color property will blend in color to the blade. Negative values will internally be clamped to 0.0, so you can have negative numbers here for masking.
 * `Color`: The color to blend in on top of the grass blade, controlled by Color Influence.

## Tgs Preset

### Grow Settings
 * `Density`: How much grass to create approximately per square meter.
 * `Angle Limit`: Maximum allowed angle between normal and grow direction.
 * `Grow Direction`: The growing direction of the grass. Other values than (0, 1, 0) can be used to create ground clutter.
 * `Grow Direction By Surface Normal`: Whether to grow in the upwards direction (at 0.0) or the surface normals (at 1.0).
 * `Minimal Height`: If a blade is smaller than this threshold, it will be removed.

### Clumping
 * `Clump Count`: How many blades should be created at the same position. Note that blades can't be created across multiple triangles.
 * `Clump Percentage`: How strong the clumping is.
 * `Clump Limit Noise Variation`: If active, noise layers will used the clumped position. This is usefully for objects that are formed from multiple blades, such as some flowers.

### Stem
 * `Stem Generate`: Generates a stem. Useful for flowers or other plants. Will create one stem per clump.
 * `Stem Color`: The color of the stem.
 * `Stem Thickness Ratio`: The thickness of the stem in relation to the blade thickness.

### Detail Layers
 * `Noise Texture 0`: The noise texture used for Layer 0.

### Detail Layers
 * `Noise Layer 0`: The settings used for Layer 0.
 * `Noise Texture 1`: The noise texture used for Layer 1.
 * `Noise Layer 1`: The settings used for Layer 1.
 * `Noise Texture 2`: The noise texture used for Layer 2.
 * `Noise Layer 2`: The settings used for Layer 2.
 * `Noise Texture 3`: The noise texture used for Layer 3.
 * `Noise Layer 3`: The settings used for Layer 3.

### Effects
 * `Twirl`: How much the blade is twisted around its center. Even small values greatly enhance the voluminousness of a grass field.
 * `Flatten`: How much the blade vertices are flattened, based on the ground normal. Can be used to create ground clutter.
 * `Scruffiness`: Randomization of growing direction. Also affects shading normals.
 * `Limpness`: How much the tip should be moved back to the ground. Moderate values are good to create ground clutter.

### Blade Shape
 * `Texture`: The optional texture to use.
 * `Texture Uv Layout`: What UV layout to use.
 * `Procedural Shape Blend`: Controls the mix between the procedural shape or the texture.
 * `Upper Arc`: The strength of the upper arc. Lower values lead to stronger arcs.
 * `Lower Arc`: The strength of the lower arc. Higher values lead to stronger arcs.
 * `Tip Rounding`: Values greater than 0 will introduce a more rounded shape. Helpful for stylization.

### Wind
 * `Wind Intensity Scale`: Scaling factor for the current wind settings. A value of 0 will disable wind interaction entirely, which is useful for ground clutter.
 * `Wind Pivot Offset`: The offset of the pivot along the growing direction, used for rotating the grass blades in the wind. If you create things like flowers that have height offset applied to them, use this value to make the rotation look correct again.

### Shading
 * `Smoothness`: The PBR smoothness used for shading.
 * `Occlusion By Height`: Strength of the occlusion factor that is guessed by the height of the grass blade.
 * `Collider Influence`: How strongly the blades should be pushed away by colliders.

### Runtime Quality
 * `Base Lod Factor`: The base LOD height for this bake setting. For settings that create smaller blades, also use smaller values here.
 * `Cast Shadows`: Whether to cast shadows.

## Tgs Wind Settings
 * `Direction`: The direction of the wind in degrees.
 * `Strength`: The strength of the wind.
 * `Patch Size`: The size of a wind patch. Smaller values may create more believable settings.
 * `Speed`: The speed of how fast the wind patches move.

## Tgs Collider
 * `Radius`: The radius of the collider.

