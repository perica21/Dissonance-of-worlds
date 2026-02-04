# Dissonance-of-worlds
Hackathon game
An ambitious platformer game developed in **Godot Engine**, where gameplay revolves around two interconnected worlds (Light and Dark) that depend on each other.

## ⚙️ Technical Mechanics

* **Dual-World Synchronization:** The player’s position is synchronized across both worlds using a global `pos.gd` state manager, ensuring seamless transitions.
* **Checkpoint System:** Features unique checkpoints for each dimension, known as the **Light and Dark Keys**, which track player progress across both worlds.
* **Raycast-Based Enemy AI:** Enemies utilize raycasting for ground detection and pathfinding, continuously tracking and moving toward the player.
* **Component-Based Health System:** A modular health system that can be easily attached to both the player and various enemy types for scalable development.
* **Combat & Hazards:** Includes a functional attack system and "kill-zone" environmental hazards.

## 🛠 Project Status
The project is in **active development**, with regular updates expanding the core mechanics and visual polish. We are currently implementing and refining the dual-world systems, enemy behaviors, and overall gameplay flow to reach our final vision.
