# Aquasample
## Developers / Team
- Zsolt Hevesi C22387231, TU858/4

## Video
[![YouTube](https://youtube.com)](https://www.youtube.com/watch?v=BlHLasnToGc)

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

- species.gd is a database for creature and quiz data including paths to the creature scenes, quiz questions, answers and facts.
- 
