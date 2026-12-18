# Highway Legends 🚗

Roblox open-world highway driving and racing game.

## Features (planned)
- Open-world highways and cities
- Car dealership and garage
- Body kits and car modifications
- Fuel stations and fuel system
- Police chase for speeding
- Multiplayer racing tracks
- Optimized, Roblox-style graphics

## Project structure
```
default.project.json        Rojo mapping (Roblox Studio <-> files)
docs/                       Game design and roadmap
src/
  ReplicatedStorage/Shared/ Config, car data, remotes (server + client)
  ServerScriptService/      Server main + Services (fuel, police, dealership, garage, race, data)
  ServerStorage/Cars/       Car models (added in Studio)
  StarterPlayer/StarterPlayerScripts/  Client main + Controllers (HUD)
  Workspace/                Map, highways, cities (built in Studio)
```

## Status
See docs/ROADMAP.md.
