# Voxel Frontier

Open-world voxel wilderness prototype built around a **2 cm voxel grid**.

## One-command Codespaces setup

After pulling this commit, run:

```bash
bash ./bootstrap-voxel-frontier.sh
```

The script expands the verified source bundle into the repository root, preserving this Codespaces README.

## Run the game

```bash
npm test
python3 -m unittest discover -s tests -v
npm start
```

Open the forwarded port **4173** in the Codespaces Ports panel.

## Controls

- **WASD:** move
- **Mouse:** look
- **Space:** jump
- **Left click:** break blocks
- **Right click:** place blocks
- **E:** collect debris

## Included systems

- WebGL 2 renderer and procedural wilderness terrain.
- 2 cm voxel cells with 32-cell chunks.
- Worker-based chunk generation and meshing.
- Destructible voxel edits and neighbouring chunk rebuilds.
- Pooled falling debris and compact settled debris piles with preserved item counts.
- Local world persistence.
- Watertight mesh-to-filled-voxel converter and VXL importer.
- Automated JavaScript and Python tests.
- GitHub Actions CI and Codespaces Dev Container configuration.

## Meshy props

The generated alpine pine, old-world cottage and stone arch bridge task metadata is in `assets/generated/meshy-assets.json`. Meshy generation and resize tasks succeeded, but GLB exports were blocked by the connected account's current plan, so those binary exports are not yet included.

## Source bundle

The verified source archive is retained under `.bootstrap/voxel-frontier-source.zip`. The bootstrap script can be re-run if the extracted source tree is removed.
