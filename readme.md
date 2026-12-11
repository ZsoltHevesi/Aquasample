# Aquasample
## Developer
- Zsolt Hevesi C22387231, TU858/4

## Video
[![YouTube](http://img.youtube.com/vi/BlHLasnToGc/0.jpg)](https://www.youtube.com/watch?v=BlHLasnToGc)

## Description of the project
A game about learning aquatic ecology through finding and inspecting various creatures from a freshwater stream sample using a sampling tray.

1. Players scoop a net sample from a virtual stream tank and tip it into a tray and a variety of creatures spill out and wriggle around.
2. The player then learn ways to identify the creature they are inspecting (holding in their hand) by being quizzed on the organism's features.
3. If they get a feature wrong, they are shown the correct answer and facts about the organism are displayed once the creature is identified.
4. Once the creature is identified, they are placed in sample jars.
6. A quiz score is displayed.

## Instructions for use
(Make sure hands are visible to headset when performing actions)

Form a fist = Grab creature

Open fist = Drop / let go of creature

Index finger = Press button

1. Press the SCOOP button above the stream tank on the left to scoop a creature into the sampling tray in the middle
2. Grab a creature in the sampling tray to inspect it and a quiz will pop up above the tray.
3. Answer the quiz questions. If wrong, quiz will tell you why.
4. Upon finishing the quiz, facts are displayed and creature is placed in the identified creature jars on the right.
5. Repeat until all 3 creatures are identified and game displays completion text with overall quiz score.

## How it works
This project is using the Godó Hands repo as a base. Full XR and passthrough with hand tracking.
* [Hands](https://github.com/skooter500/hands)

- **species.gd** is a database for creature and quiz data including paths to the creature scenes for instancing, quiz questions, answers and facts.
- **creature.gd** extends XRToolsPickable, and uses light central and impulse torques to mimic "wriggling" movement
- **quiz_panel.gd** uses three buttons from Godó Hands and controls the buttons and labels (also from Hands) based on a Dictionary from the species.gd DB.
- **game_manager.gd** manages the overall game state, controlling the stream tank scoop, synching the quiz_panel with the last picked up creature, score and transferring creatures to the identified creature jars.

## List of classes/assets in the project
| Class/asset | Source |
|-----------|-----------|
| species.gd | Self written |
| creature.gd | Self written |
| quiz_panel.gd | Self written |
| game_manager.gd | Self written |
| dragonfly_nymph.fbx | Self modelled in Blender |
| mayfly_nymph.fbx | Self modelled in Blender |
| blue_crayfish_godot.glb | Originally by [jeremy on Poly Pizza](https://poly.pizza/m/30x21FMhpdn), modified |

## What I am most proud of in the assignment
This is my first time making a VR game myself, and first time working with XR full passthrough and hand tracking.
The quick models were a lot of fun to make in Blender, as free low-poly style mayfly and dragonfly nymph models are practically non-existent online, so I based my
models directly on images of real nymph species.

I am also proud of the animated legs of the crayfish I created in Blender, but I was not able to implement it inside of Godot. However, I still briefly
cover the process of creating this inside of Blender further below.

## What I learned
I learned how to use the Quest 3S, developing in Godot using XR passthrough and hand tracking, and the Godot XR Tools addon (and how to expand on the scripts).

I also learned a lot about these creatures myself while working on the assignment. For example, I assumed all dragonfly nymphs had 3 gill tails, but this is actually only true to damselfly species, which often get confused with dragonflies due to being a related species.

I first learned of mayflies and their nymph stage during my time in Interlaken, Switzerland during May, when huge amounts of mayflies grow into their adult stage
and swarm around the lake, hence their name, and large presence in healthy mountain glacial water. This was the primary inspiration for the project.

<img width="3060" height="4080" alt="mayfly_adult" src="https://github.com/user-attachments/assets/ca6aa71b-9f91-4f52-b88f-6358d3855839" />

Mayfly adult hanging upside down from plants. Photo by me

<img width="908" height="1035" alt="mayfly_husk_edit" src="https://github.com/user-attachments/assets/3ea44378-839f-4192-94a7-39e7db4b56e6" />

Mayfly nymph husks in the water after they hatched into adults, you can see the 3 tail filaments if you look closely. Photo by me

## Crayfish Inverse Kinematics animation (not included in project)
For this project, I originally added legs to the crayfish model using Inverse Kinematics (IK) Targets and Bézier Circle constraints to drive motion, but I
was running low on time and couldn't get it working correctly inside of Godot.
![crayfish.gif](./ezgif_crayfish.gif)

## Proposal submitted earlier:
A game about learning aquatic ecology through finding and inspecting various creatures from a freshwater stream sample using a sampling tray.

1. Players scoop a net sample from a virtual stream tank and tip it into a tray and a variety of creatures spill out and wriggle around.
2. The player then learn ways to identify the creature they are inspecting (holding in their hand) by being quizzed on the organism's features.
3. If they get a feature wrong, they are shown the correct answer and facts about the organism are displayed once the creature is identified.
4. Once the creature is identified, they are placed in a testing jar where players are quizzed along with a fact card to determine stream health.
5. Wrong answers explain why.
6. A stream health score is displayed.
