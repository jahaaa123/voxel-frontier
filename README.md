# Voxel Frontier

Open-world 2 cm voxel wilderness prototype.

## Import the source project

Download **voxel-frontier-source.zip** from the ChatGPT conversation and upload it into the root of this repository using the Codespaces Explorer.

In the Codespaces terminal, run:

```bash
unzip -o voxel-frontier-source.zip
cp -a voxel-frontier/. .
rm -rf voxel-frontier voxel-frontier-source.zip
npm test
python -m unittest discover -s tests -v
npm start
```

Open the forwarded port **4173** to play.

After verifying the game, publish the imported source:

```bash
git add -A
git commit -m "Add Voxel Frontier prototype"
git push
```

## Controls

- WASD: move
- Mouse: look
- Space: jump
- Left click: break blocks
- Right click: place blocks
- E: collect debris

## Included systems

The source project includes a WebGL 2 renderer, procedural terrain, 2 cm voxel cells, 32-cell chunks, worker-based chunk generation and meshing, destructible voxel edits, pooled falling debris, compact settled debris piles with preserved counts, local persistence, and a watertight mesh-to-filled-voxel converter.

## Tests

```bash
npm test
python -m unittest discover -s tests -v
```

## Meshy props

Meshy task metadata is stored at `assets/generated/meshy-assets.json`. The pine, cottage and stone bridge generation/resizing tasks succeeded, but the connected Meshy download action denied GLB exports under the current plan. Their GLB and VXL files are therefore not included yet.
