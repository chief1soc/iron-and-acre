# Iron and Acre

A peaceful farming sim for Steam by Ethos Creative Works. You play an old hippie farmer who inherits his grandfather's farm in a small town. This repo currently holds the design docs and a tiny playable prototype of the daily loop.

The long-term game: grow crops, raise a milk cow and chickens, split firewood, load the red truck, and drive into town to sell. No violence, just a calm farm day.

The current prototype is a 2D Godot slice: plant tomatoes, drive the red truck into town, sell the harvest to Mae's Market, and sleep.

## Design

- [GDD.md](GDD.md): Steam Direct research, one-page game design document, technical risks, and a prototype plan.

## Play in the browser

https://chief1soc.github.io/iron-and-acre/

## Run the prototype on your computer

Godot 4.8 is in `.tools/Godot.app` on this machine.

```bash
.tools/Godot.app/Contents/MacOS/Godot --path .
```

## Controls

- Walk: WASD or arrow keys
- Interact: E or Space
- Drive: walk to the red truck and press E, then steer with WASD
- Leave the truck: E
- Sell: stand at Mae's Market in town and press E
- Sleep: stand at the farmhouse bed and press E

## Loop

1. Plant the six garden plots.
2. Wait for the tomatoes to ripen, then harvest.
3. Drive into town and sell.
4. Drive home and sleep. A small bill comes due overnight.
