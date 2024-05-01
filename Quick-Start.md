# Quick Start
## Adding Grass to a Mesh / MeshFilter and MeshRenderer
1. (Import the Tasty Grass Package into your project.)
2. Select the Gameobject you want to grow grass on.
3. Add the ``Tasty Grass Shader For Mesh`` component to the Gameobject.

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

For best results, make the collider radius slightly bigger than the object it-self.

Note that you can only have up to 8 colliders per Tasty Grass Shader Instance (a mesh or a chunk on a Terrain).
___