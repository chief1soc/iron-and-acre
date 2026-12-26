# Iron and Acre: Story Bible

*Ethos Creative Works. Working title: Iron and Acre. Draft, December 26, 2026.*

> **How to read this.** This bible records the current direction for Iron and Acre. Where it differs from [GDD.md](GDD.md), **this bible wins**. The main changes: the camera is now a **tilted top-down view** (not the GDD's UE5 "crane cam"), the art is a **painterly, storybook style** (not stylized-realistic UE5), the town is about **1,000 NPCs**, and the engine for prototyping is **Godot 4**. The GDD is left unchanged as a record of the earlier plan.
>
> Anything marked **Suggestion** or **Placeholder** was added to fill a gap and is open to change. Everything else comes from Evan's direction.

---

## Contents

1. [Vision and pitch](#1-vision-and-pitch)
2. [Tone and art style](#2-tone-and-art-style)
3. [Camera](#3-camera)
4. [World and zones](#4-world-and-zones)
5. [Characters](#5-characters)
6. [Core loop and daily rhythm](#6-core-loop-and-daily-rhythm)
7. [Grow progression](#7-grow-progression)
8. [Moonshine runs](#8-moonshine-runs)
9. [Seasons and hunting](#9-seasons-and-hunting)
10. [The truck](#10-the-truck)
11. [Tech target](#11-tech-target)
12. [Open questions](#12-open-questions)

---

## 1. Vision and pitch

**Pitch.** You are an old stoner hippie farmer who loves aliens, living on a farm in a mountain hollow. You tend your patch, grow it up from bare dirt to a glowing glass greenhouse, and drive your red 1950s pickup down winding roads to a little town of about 1,000 people. Some days your brother-in-law, a moonshiner hidden in the woods on the far shore of the lake, needs a delivery made. Your cousin, the town constable, is usually somewhere along the way. It's cozy, funny and open-ended, in the spirit of Stardew Valley, and there is no ending you have to reach.

**Key facts**

| | |
|---|---|
| Genre | Peaceful, open-ended farming and driving sim |
| Players | Single player |
| Platform | PC (Steam) |
| Structure | Open-ended, Stardew Valley–style; no forced ending |
| World | Three zones that unlock over time, like Liberty City in GTA 3 |
| Camera | Tilted top-down, like GTA 1 and Metal Gear Solid on PS1 |
| Art | Painterly, warm, storybook, inspired by the "Mountain High" poster |
| Tone | Cozy, comedic, nostalgic; no violence |

**Design pillars** *(Suggestion, carried over and updated from the GDD)*
1. **Peaceful by design.** No violence, no fail states, no punishment. Mishaps are funny, not costly.
2. **The drive is the reward.** Winding roads, autumn hills, the lake shore and golden light make every trip worth taking.
3. **Grow at your own pace.** From dirt patch to greenhouse, progress is visible and unhurried.
4. **A town full of characters.** A big, lived-in town where a few dozen people have real stories to tell.

---

## 2. Tone and art style

### 2.1 The reference: the "Mountain High" poster

The art direction comes from a poster Evan had as a kid. The game won't copy it exactly; it's the starting point for the look.

What the poster shows:
- An **autumn mountain hollow** with rounded hills, colored **burnt orange and gold against deep greens**.
- A **winding road** curving through the hills.
- A **waterfall** and a **wooden footbridge** over the creek.
- A **rusty red tractor**.
- A white country store and gas station with a **"MOUNTAIN HIGH"** sign, **old gas pumps**, an **"Acapulco Gold" mural** on the side and a **"Panama Red" sign**.
- **Lush, dense crop fields**.
- A blue VW Beetle at the pump. *(In the game, the red 1950s truck takes its place.)*
- A **golden sunset haze** glowing between the peaks.
- A high, tilted viewpoint, close to the camera the game uses.

### 2.2 The look

- **Painterly, warm, storybook.** Illustrated and slightly stylized, not photoreal.
- **Simple, chunky 3D shapes** with **hand-painted textures** (brush strokes painted into the texture), not photo textures.
- **Soft toon shading:** gentle color bands and colored shadows instead of gray ones.
- **Warm golden-hour light** as the default mood, with haze so far mountains fade to soft blue.
- **Tone:** playful and cozy with a hippie wink.

**Palette** *(Suggestion, pulled from the poster)*: burnt orange, gold, deep green, barn red, cream white, sky blue.

### 2.3 Look book *(Suggestion)*

Keep the Mountain High poster as the first image in a look book folder, and add similar references and painted mock screenshots as the style develops.

---

## 3. Camera

- **Tilted top-down camera**, like **GTA 1** and **Metal Gear Solid on PS1**: high above and angled down, looking at the world from a fixed tilt.
- **World-aligned**, matching the GDD's tank-style driving: left and right turn the truck relative to its own heading, and the truck turns under the camera.
- **Interior zoom on entry:** when the farmer walks into a building (farmhouse, greenhouse, store, bait shop, and so on), the camera zooms in on the interior so the inside reads clearly. Leaving zooms back out. *(Suggestion: a smooth zoom rather than a hard cut.)*
- *(Suggestion)* Pull back slightly while driving fast so more of the road ahead is visible, as the GDD proposed.

---

## 4. World and zones

### 4.1 Scale

The target size is about **Liberty City from GTA 3**: roughly **4.4 km² of land** (about 8.1 km² counting water). Like GTA 3, the world is split into **three zones that unlock as you play**. Countryside (hills, fields, forest, road) and open water are cheaper to fill than city blocks, and the truck makes distance feel fun rather than empty.

### 4.2 The three zones

| Zone | Name | Built | What it holds |
|---|---|---|---|
| 1 | **The farm hollow** | **First**, about **1 km²** | The farm, farmhouse and bed, the grow area (dirt patch, then hut, then greenhouse), barn, the red truck, the rusty red tractor, fields, creek, waterfall and footbridge. The starting area. |
| 2 | **The town** | Second | About 1,000 NPCs. Hardware store, garden store, drug store, and a general store inspired by the Mountain High store. The cousin constable's beat. |
| 3 | **The lake** | Third | A big lake with a winding mountain road around its shore, a dock and boathouse, fishing, a little bait shop, and the brother-in-law's moonshine still hidden in the woods on the far shore. |

**Why the lake (Zone 3):** Evan chose a lake for Zone 3 to cut building workload. **Open water is cheap to build compared with buildings or dense forest**: a water shader, a shoreline, and a few props (dock, boathouse, boats, buoys) fill a large area. The lake also gives the world its scenic centerpiece and adds fishing, which changes with the seasons (see [Section 9](#9-seasons-and-hunting)).

### 4.3 Zone 1: the farm hollow

- Home base. Every day starts and ends here, in bed at the farmhouse.
- The grow area grows with the player: dirt patch, then hut, then glass greenhouse.
- *(Suggestion, from the GDD and README)* The farm is inherited from the farmer's grandfather, and restoring it is a long-term goal. Other farm work from the earlier plan (a milk cow, chickens, splitting firewood) can stay as side activities.

### 4.4 Zone 2: the town

- Population about **1,000 NPCs**, with **a few dozen who have real dialogue**. The rest fill the streets with routines and short barks. *(Suggestion)*
- **Shops:**
  - **Hardware store**
  - **Garden store** (seeds, fertilizer, grow supplies)
  - **Drug store**
  - **General store**, inspired by the poster's white "MOUNTAIN HIGH" store with its dormer windows, old gas pumps, porch, "Acapulco Gold" mural and "Panama Red" sign. *(Suggestion: use it as the model for the town's general store or garden store.)*
- *(Suggestion, from the GDD and prototype)* A market where the harvest is sold. The prototype calls it Mae's Market.
- The cousin constable works here.

### 4.5 Zone 3: the lake

- A **big lake** ringed by a **winding mountain road** along its shore.
- **Dock and boathouse.**
- **Fishing**, which follows the seasons, including optional **ice fishing** in winter.
- A **little bait shop**.
- The **brother-in-law's moonshine still**, hidden in the woods on the **far shore**.
- Shoreline trails connect the road, the dock, the bait shop and the still.
- The **moonshine runs** use the **lake-loop road and the shoreline trails**.

### 4.6 Unlocking zones *(Suggestion)*

Like GTA 3, later zones open as the story moves forward. For example: Zone 2 opens after the first harvest or first trip to town, and Zone 3 opens when the brother-in-law asks for the first moonshine run. Roads between zones can be blocked by a washed-out bridge, a fallen tree, or a "road closed" sign until then.

---

## 5. Characters

| Character | Who they are | Notes |
|---|---|---|
| **The farmer** (protagonist) | An old **stoner hippie farmer who loves aliens**. | Name: **TBD**. *Placeholder: "Old Earl".* |
| **Brother-in-law** | A **moonshiner living in the woods**, at a still hidden on the far shore of the lake (Zone 3). Gives the farmer the moonshine runs. | Name: TBD. *Placeholder: "Cletus".* |
| **Cousin** | The **town constable** (Zone 2). | Name: TBD. *Placeholder: "Deputy Dale".* A source of comedy: he knows exactly what's going on and mostly looks the other way, or gets distracted. Never violent. |
| **Townsfolk** | About 1,000 NPCs; a few dozen with real dialogue. | Named speaking characters to be listed in an NPC spreadsheet. *(Suggestion)* |

**Aliens** *(Suggestion)*: the farmer's love of aliens can show up as posters, a little UFO lawn ornament, alien-themed dialogue, or rare nighttime sightings over the lake. Whether aliens are real in the game is an open question.

---

## 6. Core loop and daily rhythm

### 6.1 Core loop

Tend the farm and grow → load the red truck → drive the roads to town (and later the lake) → sell, shop, talk, deliver → drive home → go to bed → next day.

### 6.2 A day: the ~2-hour road loop

A full in-game day is about **2 hours of real play** and ends **back in bed** at the farmhouse.

*(Suggestion: one way a day could flow)*

| Part of the day | Real time (approx.) | What happens |
|---|---|---|
| **Morning at the farm** | ~20–30 min | Wake up in bed. Check the grow: water, feed, adjust lights. Harvest what's ready and load the truck bed. |
| **The drive out** | ~15–20 min | Take the winding road out of the hollow, past the waterfall and footbridge, toward town. |
| **In town** | ~30–40 min | Sell the harvest, visit the hardware, garden and drug stores, talk to the townsfolk, maybe run into the cousin. |
| **Side trip** *(optional)* | ~20–30 min | Head to the lake: fish, visit the bait shop, or pick up a moonshine run from the brother-in-law and drive the lake loop. In fall, go hunting. |
| **The drive home** | ~15–20 min | Golden hour or dusk on the road home. |
| **Evening at the farm** | ~10 min | Unload, tidy up, check on the plants, get into bed. The day ends. |

- The day ends when the farmer goes to bed. *(Suggestion, from the GDD)* If the farmer stays out too long, a gentle "drove home tired" fade brings him home to bed with the cargo intact, never as a penalty.
- *(Suggestion)* The in-game clock runs faster than real time so a 2-hour session covers morning to night.

---

## 7. Grow progression

The cannabis grow starts small and grows with the farm: **dirt patch → hut → glass greenhouse**, with **grow lights** and **fertilizer** improving in tiers.

### 7.1 Grow spaces

| Stage | Space | What it adds |
|---|---|---|
| 1 | **Dirt patch** | Outdoor patch by the farmhouse. Weather and seasons matter most. |
| 2 | **Hut** | A simple covered grow hut. Some shelter from weather; room for basic lights. |
| 3 | **Glass greenhouse** | Full glass greenhouse. Controlled growing, room for better lights and more plants. |

### 7.2 Tier table *(Suggestion: numbers and names are placeholders)*

| Tier | Grow space | Grow lights | Fertilizer | Notes |
|---|---|---|---|---|
| 1 | Dirt patch | None (sunlight) | None / compost | Slow growth; outdoor seasons apply. |
| 2 | Dirt patch or hut | Basic bulb / small lamp | Basic bagged fertilizer | Faster growth; hut protects from rain. |
| 3 | Hut | Fluorescent or LED shop lights | Better blend | More plants, steadier growth. |
| 4 | Glass greenhouse | LED grow panels | Premium fertilizer | Year-round growing; the greenhouse glows warmly at dusk. |
| 5 | Glass greenhouse (upgraded) | Full-spectrum LED rig | Top-tier / custom mix | Best yield and quality. |

*(Suggestion)* Other crops from the earlier plan (vegetables, tomatoes, corn) can grow alongside cannabis, so cannabis is one part of the farm.

**Steam note** *(from the GDD's research)*: cannabis-themed games are listed on Steam. Disclose the cannabis crop honestly in Steam's content survey and mature-content note.

---

## 8. Moonshine runs

There are **10 moonshine truck runs**. The brother-in-law asks the farmer to haul jars of moonshine in the red truck. The runs use the **lake-loop road and the shoreline trails** in Zone 3, and some reach into town. All runs are **cozy and comedic, never violent**.

*(Suggestion: all run names, routes and twists below are placeholders to react to.)*

| # | Run name | Route / zone | Twist |
|---|---|---|---|
| 1 | **First Batch** | Still on the far shore → bait shop, along the shoreline trail | A simple first delivery. The brother-in-law insists on riding along and gives directions that are mostly wrong. |
| 2 | **Lake Loop** | Full lap of the lake-loop road, dropping jars at fishing spots | Every stop has a fisherman who wants to chat, and the jars clink loudly in the truck bed. |
| 3 | **Dockside Delivery** | Far shore → dock and boathouse | The dock is slick, and a jar rolls toward the water. Catch it before it floats off. |
| 4 | **The Constable's Picnic** | Lake road → town edge | The cousin constable is having lunch by the road. Sneak past, or offer him a sandwich and a story. |
| 5 | **Rain on the Ridge** | Lake loop in a rainstorm | Muddy roads make the truck slide and squeak; the brother-in-law's map turns to mush. |
| 6 | **Bait and Switch** | Bait shop → still | The bait shop owner mixed up the crates. Swap them back without anyone noticing. |
| 7 | **Harvest Festival** | Lake → town square | Deliver to the town festival, where everyone wants a taste and the cousin is judging the pie contest. |
| 8 | **Fog on the Water** | Shoreline trails in morning fog | Hard to see; follow lanterns and the sound of the still. A funny "alien lights" scare turns out to be fireflies. |
| 9 | **Snow Day** | Lake loop in winter snow | The road is snowy and slow; the truck backfires and startles a flock of birds. Ice fishermen wave you over. |
| 10 | **The Big Batch** | Still → town → back around the lake | The finale run: the whole family pitches in, the cousin "inspects" the truck and finds only apples, and everyone toasts at sunset. |

**Run rewards** *(Suggestion)*: money, upgrades for the truck or farm, new dialogue, and friendship with the brother-in-law.

---

## 9. Seasons and hunting

### 9.1 Seasons

The game has **in-game seasons, including snow**. *(Suggestion: how each season changes farming and the world.)*

| Season | Farming and grow | World | Lake (Zone 3) |
|---|---|---|---|
| **Spring** | Planting season; rain helps the dirt patch. | Fresh green hills, wildflowers, full creeks and waterfall. | Thaw; fishing opens up. |
| **Summer** | Fastest outdoor growth; watering matters more. | Long days, bright greens, busy town. | Best fishing; dock and boathouse busy. |
| **Fall** | Harvest season. | **The Mountain High look:** burnt orange and gold against deep green. | Cool mornings, fog on the water. |
| **Winter** | Outdoor patch rests; the hut and greenhouse keep growing with lights. | **Snow** on the hills, rooftops and roads; cozy lights in windows. | Lake freezes; optional **ice fishing**. |

### 9.2 Hunting (optional, fall)

- **Optional fall hunting** with a **license and tag system**.
- Buy a hunting license and tags; tags limit what can be taken in the season. *(Suggestion: sold at the hardware store or bait shop.)*
- Entirely optional; players who skip it miss nothing required.
- *(Suggestion)* Keep it gentle and non-gory to match the peaceful tone.

### 9.3 Fishing *(Suggestion)*

- Fishing at the lake is optional and relaxing: from the dock, the shore, or a boat.
- Seasonal catches; **ice fishing in winter** is optional.

---

## 10. The truck

- A **red 1950s pickup truck**, the visual anchor of the game.
- **Funny sounds:** backfires, squeaks, a silly horn, rattles, and the engine coughing on cold mornings. *(Suggestion: more sounds like a loose tailgate clang, a radio that only plays one station, and jars clinking in the bed.)*
- Tank-style driving like GTA 1, as in the GDD: forgiving and arcade-like, with no damage.
- *(Suggestion, from the GDD)* A physical truck-bed grid where crates and jars are loaded by hand.

---

## 11. Tech target

| | |
|---|---|
| **Target PC** | New **Windows PC** with an **RTX 4070** and **32 GB RAM** |
| **Prototyping now** | **Godot 4 + Blender + Krita** on Evan's **M2 MacBook (8 GB)**, using small scenes |
| **Earlier plan** | The GDD named Unreal Engine 5; the painterly style and tilted camera make Godot a good fit for prototyping. Final engine choice is an open question. |

**Style prototype steps** *(Suggestion)*
1. In **Krita**, pick colors from the Mountain High poster to make a palette, and paint 2–3 rough mock screenshots from the tilted view.
2. In **Blender**, build one small scene: the store, a stretch of road, a few trees and the red truck, with simple shapes and painted colors.
3. In **Godot 4**, add the tilted camera, warm sun, fog and a soft toon shader.
4. Compare a screenshot with the poster and adjust.

**Mac limits:** 8 GB is fine for one small scene, but not for huge fields, a full town or 1,000 NPCs. That's where the new PC comes in.

**Build order:** Zone 1 (farm hollow, ~1 km²) first, then Zone 2 (town), then Zone 3 (lake).

---

## 12. Open questions

1. What is the farmer's name? (Placeholder: "Old Earl".)
2. Names for the brother-in-law and the cousin constable?
3. Final engine: stay in Godot 4, or move to Unreal Engine 5 on the new PC?
4. Are aliens real in the game, or just the farmer's passion?
5. How does cannabis get sold: at the town market, to specific buyers, or both?
6. Which moonshine run ideas should be kept, changed or replaced?
7. How long is each season in in-game days?
8. Should the GDD be updated to match this bible, or kept as the earlier record?
9. Does the grandfather-inheritance backstory from the GDD and README stay?
