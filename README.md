# Voxel Frontier

This repository's initial source payload is stored in numbered Base64 fragments. Restore it in this Codespace by running:

```bash
cat voxel-frontier.payload.* | base64 -d | tar -xz --strip-components=1
npm test
python -m unittest discover -s tests -v
npm start
```

The dev server listens on port 4173. Forward/open that port in Codespaces.

The restored project includes the WebGL 2 voxel prototype, 2 cm voxel world, chunk and world workers, destructible block editing, pooled falling debris, compact settled piles, persistence, a filled-mesh-to-VXL converter, automated tests, and Codespaces/CI configuration.
