# Dissonance-of-worlds
Hackathon game
An ambitious platformer game where gameplay revolves around two interconnected worlds that depend on each other.

## ⚙️ Technical Mechanics

* **Dual-World Synchronization:** The player’s position is synchronized across both worlds. We use a global `pos.gd` file to track and persist the player's coordinates, ensuring a seamless transition during world-swapping scenes.
* **Raycast-Based Enemy AI:** Enemies use raycasting for ground detection and pathfinding, continuously tracking and moving toward the player's location.
* **Component-Based Health System:** To keep the code modular and scalable, I developed a health system as a standalone component. This allows us to easily attach and tune health parameters for both the player and various enemy types.
* **Combat & Environment:** Recently implemented a basic attack system and "kill-zone" mechanics for platforming hazards.

## 🛠 Project Status

The project is in active development, with regular updates expanding the core mechanics and visual polish. We are currently implementing and refining the dual-world systems, enemy behaviors, and overall gameplay flow.
