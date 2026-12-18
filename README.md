# Voxel Frontier

Open-world voxel wilderness prototype built around a **2 cm voxel grid**.

## Pull and set up the project

After pulling the latest commit, run:

```bash
bash ./bootstrap-voxel-frontier.sh
```

The bootstrap script restores the source files, creates an isolated Python environment, installs the mesh-conversion dependencies, and runs both test suites. Use the virtual-environment Python for future Python commands.

## Run the game

```bash
npm start
```

Open the forwarded port **4173** in the Codespaces Ports panel.

## Run tests again

```bash
npm test
.venv/bin/python -m unittest discover -s tests -p 'test_*.py' -v
```

Do not use the system `python3` to run the mesh converter tests: the required packages are installed in `.venv`.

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
