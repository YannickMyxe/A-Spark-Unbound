# A Spark Unbound — GDD Addendum

### Identity, Eva's ending, NPC recognition and the Combat Archive

*Working design document · 23 December 2026*  
*Companion to the repository README / Game Design Document*

This addendum consolidates the latest decisions and working directions concerning the protagonist's identity, the spread
of the Wanderer title, Aster's intervention, Eva's sealing and epilogue, and the Combat Archive. It is written to be
merged into the existing GDD. It does **not** replace unrelated world, biome, progression, weapon or quest sections.

The document distinguishes established direction from proposals that still need narrative or implementation review.

---

# How to use this addendum

| Status                    | Meaning                                                                                     |
|---------------------------|---------------------------------------------------------------------------------------------|
| **ESTABLISHED DIRECTION** | Explicitly preferred or confirmed in discussion.                                            |
| **WORKING DIRECTION**     | Strong current proposal; retain unless later design or testing gives a reason to change it. |
| **OPEN**                  | Not yet selected or requires implementation testing.                                        |
| **EXAMPLE**               | Illustrative dialogue, presentation or data; not final game text or balance values.         |

When merging this document into the main README, use the section references in **Appendix A — README merge guide**.
Where
this addendum updates an older description, the newer direction in this addendum takes precedence.

# Contents

1. Identity design and naming layers
2. The Stray and the Wanderer: how the titles enter the world
3. Aster, the Wayfinder
4. Discovering the protagonist's original name and title
5. Eva's defeat, the invitation and the sealing
6. Eva's epilogue and post-ending presentation
7. The Combat Archive: boss statistics and records
8. Boss mastery medals and completion percentage
9. Save-slot labels and optional homage
10. Open decisions and implementation notes
11. README merge guide
12. Terminology updates

---

# 1. Identity design and naming layers

## 1.1 Identity is revealed in layers

**ESTABLISHED DIRECTION:** The protagonist has one canonical personal name, but neither the player nor the people they
meet know it at the beginning of the game. The name is discovered through optional exploration in hidden late-game
areas. It is not entered by the player and is not retrieved from a platform profile or third-party service.

The protagonist should be referred to naturally in dialogue. Characters may call them *you*, *stranger*, *stray*,
*Wanderer* or another locally appropriate term. Not every NPC should use the same label, and the title **The Wanderer**
should not replace the protagonist's actual identity in the narrative.

The identity layers are distinct:

| Layer                  | Current direction                                                  | Function                                                                                                         |
|------------------------|--------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------|
| Save-slot label        | Player-defined label, e.g. `Hardcore`, `Speedrun` or `Exploration` | Organises the player's save files; has no in-world meaning.                                                      |
| Early designation      | Unknown / unregistered unit                                        | What ancient systems and advanced scanners initially report.                                                     |
| Derogatory label       | **The Stray**                                                      | A term first applied by the Broken Factory guardian and later used by dismissive or hostile NPCs.                |
| Public reputation      | **The Wanderer**                                                   | An informal name that spreads as stories of the protagonist's actions travel between regions.                    |
| Original personal name | **Ash** is the leading candidate; not locked                       | The name originally engraved on the protagonist's core, recovered through hidden late-game records.              |
| Protagonist's title    | **A Spark Unbound**                                                | The protagonist's eventual identity/title, presented like a boss title card. It is not the same as The Wanderer. |

The distinction between the public title and the protagonist's eventual identity is important. **The Wanderer** is what
other people call the protagonist because of the journey they witness. **A Spark Unbound** expresses what the
protagonist has become after discovering and choosing their own path.

## 1.2 Do not use the player's platform name

**ESTABLISHED DIRECTION:** Do not use the Steam display name or another platform account name as the protagonist's
canonical name. Do not ask the player to enter a character name.

Reasons:

- The protagonist's identity is part of the central mystery and should be discovered inside the world.
- Platform usernames may be jokes, temporary names or personal identifiers that do not fit the story.
- The game should retain the same narrative identity across PC, console and other potential platforms.
- A fixed name supports authored records, the core engraving, dialogue and the late-game title reveal.

## 1.3 Save-slot labels are separate from character identity

**ESTABLISHED DIRECTION:** Give each save slot a player-editable label. This label is for file organisation only and
must not be treated as the protagonist's name or title.

Suggested preset labels include:

- Story
- Exploration
- Speedrun
- Hardcore
- Challenge
- 100% Run

Players may also enter their own save-slot label. The label should be changeable without affecting story flags,
character identity, dialogue or the Combat Archive. Presets are suggestions, not game modes: naming a file `Hardcore`
does not enable a hardcore ruleset.

---

# 2. The Stray and the Wanderer: how the titles enter the world

## 2.1 The Cargo-hauler introduces The Stray

**WORKING DIRECTION:** The Broken Factory Cargo-hauler is the first character to identify the protagonist as an
unregistered unit and call them **a Stray**. This gives the term a concrete origin in the story rather than introducing
it as an arbitrary insult later.

The Cargo-hauler sees the protagonist as an intruder trespassing in a restricted facility. It attempts to identify the
unit before deciding how to respond. Its scan fails because Aster removed the protagonist's original name engraving
and erased their identity from the connected ancient records. The scan can still detect that the purpose-binding has
been severed.

**EXAMPLE — encounter dialogue / presentation:**

> **CARGO-HAULER:** UNREGISTERED UNIT DETECTED.  
> **CARGO-HAULER:** TRESPASSER. IDENTIFY YOURSELF.  
> *[Scanning sequence. Identification data attempts to populate, then fails.]*  
> **CARGO-HAULER:** DESIGNATION: NOT FOUND.  
> **CARGO-HAULER:** CORE INSCRIPTION: MISSING.  
> **CARGO-HAULER:** PURPOSE-BINDING: SEVERED.  
> **CARGO-HAULER:** NO NAME. NO PURPOSE. NO OWNER.  
> **CARGO-HAULER:** YOU ARE A STRAY.  
> **CARGO-HAULER:** LEAVE THIS FACILITY.

Exact wording is **EXAMPLE**, not locked script. The important beats are:

1. The guardian identifies the protagonist as unregistered.
2. It challenges them as a trespasser and requests identification.
3. Its scan cannot recover a designation or core inscription.
4. It detects the severed purpose-binding.
5. It dismissively labels the protagonist a Stray.

The guardian's wording should feel like an old security or logistics machine applying a classification, not like a
character who understands the full history behind the missing identity.

## 2.2 The name and purpose are missing for different reasons

**ESTABLISHED DIRECTION:** The protagonist's missing name and missing purpose-binding are separate alterations.

- **Purpose-binding:** Aster deliberately removed the protagonist's weakened purpose-binding so they would no longer
  be constrained by the World Heart's assignment.
- **Identity record:** Aster removed the protagonist's physical core engraving and erased or disconnected their identity
  records from the ancient network, preventing ordinary systems from identifying or tracking them.

The protagonist's identity is not merely absent from one damaged database. The physical inscription that should identify
their core has also been removed. This is unusual and should be recognisable to advanced machines or characters with
knowledge of ancient core construction.

## 2.3 The Freight Outskirts village introduces The Wanderer

**WORKING DIRECTION:** Tarn, the Elder of the Freight Outskirts village, is the first character to use **The Wanderer**
as a positive or neutral description of the protagonist.

The protagonist is still unfamiliar to the village. Some residents may use *stray* or another dismissive term. Tarn
reframes the situation: the protagonist may have no known designation or destination, but that does not make them
worthless or unwanted.

**EXAMPLE — Tarn:**

> "A stray, perhaps. Though I would say a wanderer. There's a difference."

Alternative, warmer line:

> "You have no designation, no destination and seemingly no master. A wanderer, then. Welcome."

Prefer the shorter version unless the scene needs a more explicit moment of welcome. Tarn is not assigning the
protagonist a destiny. He is offering a more humane interpretation of their circumstances.

## 2.4 The Wanderer becomes a rumour

**ESTABLISHED DIRECTION:** The Wanderer title spreads gradually as the protagonist's deeds become known. It is an
informal reputation, not an official rank, universal honorific or title that every NPC must use.

Rumours can spread through travelling merchants, metro passengers, Rook, settlement visitors, workers moving between
regions and other recurring NPCs. Story progression flags can determine which characters have heard about the
protagonist. A global reputation simulation is not required for the initial implementation.

**EXAMPLE dialogue variations:**

| NPC attitude        | Example                                                                 |
|---------------------|-------------------------------------------------------------------------|
| Curious / surprised | "So you're the Wanderer? You're smaller than I imagined."               |
| Curious follow-up   | "I was expecting someone... taller."                                    |
| Admiring            | "I've heard what you've done. I never thought I'd actually meet you."   |
| Welcoming           | "Ah, finally we meet, Wanderer. I've heard stories about you."          |
| Sceptical           | "You're the Wanderer? I expected someone considerably more impressive." |
| Boastful / jealous  | "The Wanderer? Don't make me laugh. I've accomplished twice as much!"   |
| Dismissive          | "I know what they call you. I won't."                                   |
| Hostile             | "Move along, Stray. Your little reputation means nothing here."         |
| Cruel               | "Wanderer? You're still nobody to me."                                  |
| Unimpressed         | "You're the Wanderer? Hm. Anyway, could you help me with something?"    |

The smaller-than-expected joke works particularly well because the protagonist remains a small, generic-looking robot
regardless of how impressive the rumours become. Use it sparingly so it remains characterful rather than becoming a
repeated joke.

## 2.5 Bragg and other sceptics

**WORKING DIRECTION:** Bragg / Bragg the Mighty is a natural character to question or belittle the protagonist's
reputation. He boasts about his own achievements and may claim that his accomplishments are more impressive than the
Wanderer's. This is not his only possible reaction; scepticism, jealousy and refusal to acknowledge the title can also
appear in other NPCs.

Some NPCs know the name **The Wanderer** but deliberately refuse to use it. They may continue to call the protagonist
*Stray*, *nobody* or simply *you*. Their refusal should reflect their personality, prejudice, rivalry or distrust.
It should not automatically mean that they have incorrect information.

**EXAMPLE — Bragg:**

> "So YOU'RE the Wanderer? Hah! I expected someone a little more... impressive."  
> "Don't get too comfortable. Once people hear about MY accomplishments, they'll forget all about you!"

The world should not treat the Wanderer as universally admired. Some characters believe the stories, some exaggerate
them, some are unimpressed and some actively reject the reputation.

## 2.6 Advanced NPC scans

**WORKING DIRECTION:** Keep direct identity scans mostly to advanced NPCs, ancient constructs, researchers and
characters
who plausibly have access to core-reading technology or ancient knowledge.

Possible scan results include:

- designation / name record: not found;
- core inscription: missing or removed;
- purpose-binding: severed;
- core signature: unusual or incomplete;
- origin record: unavailable.

Scans should be used sparingly. Ordinary NPCs should not all inspect the player and report the same missing data.
Advanced NPCs can react differently: confusion, suspicion, fascination, concern or recognition that the absence is
impossible under normal ancient construction practices.

**EXAMPLE dialogue:**

> "That's strange... Your designation is missing. And your purpose-binding..."  
> "Who are you?"

## 2.7 Queen Ilyra asks the protagonist's name

**WORKING DIRECTION:** Queen Ilyra should ask the protagonist for their name during their meeting. The protagonist
cannot provide one because they do not know it. Ilyra notices the absence and understands that something unusual has
happened to the protagonist's identity.

This helps establish Ilyra as knowledgeable about the world, plant / ancient history and the normal relationship
between a robot's core, name and purpose. She should recognise the anomaly without immediately knowing the whole
explanation or revealing the late-game answer.

**EXAMPLE dialogue:**

> **ILYRA:** "Tell me, little wanderer. What is your name?"  
> *[The protagonist does not answer.]*  
> **ILYRA:** "Surely you have one?"  
> *[A pause as Ilyra considers the response.]*  
> **ILYRA:** "I see. Your purpose has been severed, and even your name has been lost."  
> **ILYRA:** "A name is not a purpose. Do not mistake the absence of one for the absence of the other."

Exact script remains open. The key scene outcome is that Ilyra asks, the protagonist cannot answer, and Ilyra responds
with insight rather than treating the protagonist as an ordinary nameless stray.

---

# 3. Aster, the Wayfinder

## 3.1 Name and title

**ESTABLISHED DIRECTION:** The character previously referred to as **the Traveler** is now preferably named **Aster, the
Wayfinder**.

Aster is one of the earliest robots. They researched the world and the Archives, knew the Scientist, found the player
after the Great Collapse, moved them from the Crucible to the Broken Factory, removed their purpose-binding and hid
them from the Reaper. Aster's intervention gives the protagonist the opportunity to exist without their original
assigned purpose.

The title **the Wayfinder** suits Aster's role: Aster finds routes, knowledge and possibilities for others. The
protagonist later becomes known as **the Wanderer**, the one who travels the world and discovers their own direction.
This creates a thematic relationship without making their titles interchangeable.

## 3.2 Aster's identity-removal actions

Aster's intervention includes three separate actions:

1. Remove the protagonist's purpose-binding using knowledge of ancient runes, magic and core research.
2. Remove the original name engraving from the protagonist's core casing / identification surface.
3. Erase or isolate the protagonist's identity record from the connected ancient registry and central systems.

The exact mechanism, tools and time required remain OPEN. The result is established: ordinary scans cannot recover the
protagonist's name or identify them through the ancient network.

## 3.3 Aster is not omniscient

Aster has substantial historical and technical knowledge, but should not know everything. In particular, Aster did not
anticipate that Eva would be able to communicate with the player's core after reactivation. Their knowledge of Eva,
the Depths, the Scientist and the World Heart should be defined carefully so later revelations remain meaningful.

---

# 4. Discovering the protagonist's original name and title

## 4.1 The original name is fixed and discovered through exploration

**ESTABLISHED DIRECTION:** The protagonist has one canonical original name. It is not selected by the player, and it
should only be discovered by exploring hidden late-game areas or records.

**Ash** is the leading name candidate because it is short, memorable, gender-neutral and thematically associated with
what remains after destruction and the possibility of renewal. It is **not yet locked as canon**.

**Orion** was also liked for its slightly robotic / celestial sound. A more feminine variation has not been selected;
possible alternatives such as Riona or Auren were discussed, but none is confirmed. Avoid making a major character with
an Ori-like name solely to evoke the Ori games. A subtle, optional environmental homage is preferable (see Section 9.2).

## 4.2 Physical core engraving and hidden records

**ESTABLISHED DIRECTION:** A robot's original personal name is physically etched or engraved onto its core casing /
identification band as part of its creation. The ancient registry also stores the name digitally.

Aster removed the protagonist's physical engraving and central identity record. The late-game name discovery therefore
cannot be solved by asking an ordinary terminal connected to the main ancient network.

The name survives only in isolated traces, such as:

- a hidden research archive disconnected from the central servers;
- an offline Scientist's record or creation log;
- a physically stored inscription, core mould record or isolated data medium;
- another concealed record that escaped the registry purge.

These records must be discoverable through optional late-game exploration. They should not be automatically surfaced
by the main server network, because that would contradict Aster's intervention.

## 4.3 The name is not the title

The protagonist's original personal name and their eventual title are separate reveals.

- The original name answers: **What were they called?**
- **A Spark Unbound** answers: **What have they become?**

The protagonist was originally assigned the purpose of preserving the world. The title A Spark Unbound should not
simply restate that old purpose. It describes the identity the protagonist develops by being free to choose what they
become.

## 4.4 The final title-card concept

**ESTABLISHED DIRECTION:** The protagonist should receive a boss-style title card showing their revealed personal name
and title. The preferred title is:

> **[PROTAGONIST NAME]**  
> **A SPARK UNBOUND**

The Wanderer is not the final title card. It remains the name by which much of the world knows the protagonist.

During Eva's takeover, the player's title card can distort, corrupt or glitch into Eva's name and eventual title. This
visually communicates that the protagonist's identity is being displaced. The exact timing, typography and visual
sequence remain implementation details.

## 4.5 Eva's title candidates

Eva's final title has not been selected. The following candidates were liked:

| Candidate           | Main implication                                                                             | Status            |
|---------------------|----------------------------------------------------------------------------------------------|-------------------|
| **The Unwritten**   | Eva is developing an identity that was never defined or assigned to her.                     | Strong candidate. |
| **The Unbound**     | Mirrors the protagonist's freedom and suggests Eva has inherited or discovered that freedom. | Strong candidate. |
| **The First Spark** | Suggests the beginning of a new individual identity emerging from the void.                  | Strong candidate. |

Do not lock one of these titles until the final narrative meaning and title-card transition have been reviewed.

---

# 5. Eva's defeat, the invitation and the sealing

## 5.1 Central direction

**ESTABLISHED DIRECTION:** After the Eva boss fight, the protagonist is knocked to the ground and reaches a hand towards
Eva. The gesture allows or invites Eva to enter the protagonist's body / core. When Eva has fully entered, the
protagonist's body collapses and the screen fades or phases to black.

This replaces a more abstract idea of the protagonist simply opening a core interface or automatically absorbing Eva.
The hand gesture should be the emotional and visual centre of the moment.

## 5.2 Suggested sequence

1. **The aftermath:** Eva has been defeated. The protagonist is on the ground, exhausted and visibly damaged. Eva is
   unstable and close to losing her remaining form.
2. **The reach:** The protagonist raises one hand towards Eva, palm open. The animation should be deliberate enough for
   the player to understand that this is a choice.
3. **Eva's hesitation:** Eva does not immediately understand the gesture. She pauses, then reaches towards the
   protagonist's hand.
4. **Contact:** Their hands meet. Eva begins to dissolve or transform into dark energy and is drawn into the
   protagonist's core.
5. **The sealing:** The core reacts and contains Eva. The Verdant Heart may provide the stabilising structure needed
   to keep the two energies from destroying the core; exact mechanics remain subject to the existing Verdant Heart and
   core rules.
6. **Collapse:** Once Eva has fully entered, the protagonist's body loses strength and collapses.
7. **Transition:** The image fades / phases to black. Avoid interrupting the moment with exposition or a new tutorial.

**Presentation preference:** Let the animation, sound design, music and timing carry the scene. Dialogue is not
required; silence or a restrained soundscape may make the gesture more powerful.

## 5.3 What the protagonist is choosing

The protagonist is choosing to let Eva enter and be contained within their core. They are **not** knowingly offering
Eva permanent control of their body, and they are not consciously agreeing to lose their own identity.

This distinction is essential. The protagonist's act is compassionate and voluntary, but the eventual consequences are
not understood at the time. The gesture should read as an attempt to save or contain Eva, not as consent to possession.

## 5.4 Eva's state after containment

After entering the player's core:

- Eva's original void influence and compulsive impulses are suppressed or locked away by the core's containment.
- Eva enters a blank state, analogous to waking without the thoughts and compulsions that previously defined her.
- Through her connection with the protagonist and the core, she gradually develops emotions and an individual identity.
- The protagonist's consciousness remains somewhere inside the core.
- Eva eventually gains control of the outer body without realising that the protagonist's consciousness is still
  present.

The takeover should be gradual and connected to Eva's development, not framed as an intentional theft by a fully
self-aware Eva. She does not understand that she has displaced someone else.

## 5.5 Relationship to the Verdant Heart

The Verdant Heart is a strong candidate for the stabilising element that allows Eva to exist inside the player's core
without destroying it. This should connect the plant questline to the Eva ending in a meaningful way.

The precise mechanism remains OPEN:

- whether the Verdant Heart actively stabilises the seal;
- whether it creates a compatible interface between the player's core and Eva;
- whether it suppresses void influence directly or helps the core do so;
- what visible changes occur in the core after the sealing.

Do not describe the Verdant Heart as replacing the player's core. The core remains the protagonist's original core.

---

# 6. Eva's epilogue and post-ending presentation

## 6.1 Epilogue format

**WORKING DIRECTION:** Prefer a short, guided walk-and-talk epilogue over a long sequence of static cutscenes, provided
it can be produced without creating a full new playable character system.

Eva should not receive a unique combat moveset, new traversal abilities or a second gameplay progression system. If the
player has control during the epilogue, it is limited to moving through authored spaces and approaching or speaking to
NPCs. No combat is required.

This is best treated as a sequence of controlled, low-pressure scenes rather than a new gameplay chapter. Camera
framing, character movement and scene transitions remain authored and can take control when necessary.

## 6.2 Why use limited movement

A short walkable section can:

- let the player revisit familiar locations after the takeover;
- make NPC reactions feel immediate and personal;
- communicate Eva's curiosity through movement and observation;
- preserve a connection to the Metroidvania world without promising new combat content;
- show that the world continues after the final boss.

Keep the section brief and purposeful. Avoid open-ended exploration that suggests Eva is now a permanently playable
character or that new gameplay progression has begun.

## 6.3 NPCs recognising Eva as the Wanderer

**ESTABLISHED DIRECTION:** Some NPCs should recognise Eva's body as the Wanderer after the takeover. Reactions should
vary. Not every character realises that the person inside the body has changed.

**EXAMPLE dialogue:**

| Reaction              | Example                                                            |
|-----------------------|--------------------------------------------------------------------|
| Friendly recognition  | "Welcome back, Wanderer! ...You look different."                   |
| Uncertain recognition | "Wanderer... No, something is off. Who are you?"                   |
| Unquestioning welcome | "Ah, the Wanderer returns! It is good to see you again."           |
| Advanced scan         | "Your body is familiar, but the core signature is not the same..." |
| Eva's answer          | "I am Eva."                                                        |

Some NPCs should accept Eva as the Wanderer without further question. Others may notice a difference but not know
what it means. A small number of advanced characters may recognise that the core signature or behaviour is wrong.

The world has not necessarily forgotten the original Wanderer; it simply does not know that the person walking among
it is no longer the same individual.

## 6.4 Eva's development through behaviour

Eva shares the protagonist's body, but should not move or behave in exactly the same way. The contrast can be subtle:

| Original protagonist         | Eva during the epilogue                      |
|------------------------------|----------------------------------------------|
| Familiar, practised movement | Slightly hesitant movement at first          |
| Moves with clear intention   | Pauses to observe unfamiliar things          |
| Recognises recurring NPCs    | Learns how people know the body she inhabits |
| Familiar interaction habits  | Curiosity and tentative social responses     |
| Established combat stance    | No combat stance is needed in the epilogue   |

The changes can become more natural as Eva develops. Avoid making her seem like a completely different species or
body; the player should recognise the protagonist's shell while noticing that its behaviour has changed.

## 6.5 Suggested epilogue beats

The exact route is OPEN, but a short sequence can use these beats:

1. **Return to a familiar settlement:** An NPC greets Eva as the Wanderer and comments that she looks different.
2. **An uneasy encounter:** An advanced NPC senses that the core signature or behaviour is unfamiliar and asks who she
   is. Eva answers with her own name.
3. **A short journey:** Eva travels through a familiar place and stops to observe something the protagonist would have
   recognised instinctively.
4. **The grave:** Eva visits the protagonist's grave. The scene suggests she has developed affection or grief without
   understanding that the person she misses may still exist within the core.

The grave is a strong candidate for the final epilogue scene, but the exact staging and what is written on it remain
OPEN. The final scene should not explain away the ambiguity around the protagonist's remaining consciousness.

## 6.6 Cosmetic reward

**WORKING DIRECTION:** Completing the Eva ending may unlock an optional cosmetic variant of the protagonist's shell
that resembles the Eva-ending appearance.

Possible details include a changed eye effect, a different core glow, restrained organic / Verdant Heart details or a
subtle dark-energy accent. It should be cosmetic only and should not alter combat statistics, hitboxes or ability
functionality. The cosmetic can be used on later playthroughs or through an appropriate appearance menu, subject to the
save / New Game+ design.

---

# 7. The Combat Archive: boss statistics and records

## 7.1 General purpose

The Combat Archive records how the player performs against each boss and provides a place to review combat history,
mastery and rematch access. It should describe performance without shaming the player for failing.

**ESTABLISHED DIRECTION:** Do not display a separate **Defeats** statistic. Attempts and victories are sufficient for
the player-facing record. The number of defeats can be derived internally as `Attempts - Victories` if needed, but it
should not be presented as a negative headline statistic.

Every statistic that the system tracks should be accessible to the player. Do not hide most data behind a small summary
card. Use clear sections or tabs so the full set is available without forcing everything onto one screen at once.

## 7.2 Standard and Dark Resonance records are separate

Standard boss encounters and Dark Resonance versions maintain independent records. Attempts, victories, damage,
combat actions, fastest victories and mastery medals for one version must not alter the other version's values.

A standard victory does not count as a Dark Resonance victory. A Dark Resonance victory does not unlock standard
mastery medals unless the medal is explicitly designed to apply to both variants.

## 7.3 When an entry and statistics appear

- A boss is added to the player's Combat Archive after the first encounter has started / been recorded.
- The Archive does not reveal Eva's statistics before the player has attempted her encounter.
- Once the first attempt is recorded, the relevant statistics and sections become visible.
- Attempts and aggregate values update as the player completes further encounters.

The exact distinction between an encounter being discovered and an attempt being counted should be consistent across
all bosses. A fight abandoned before a meaningful encounter begins should not accidentally inflate the attempt count.

## 7.4 Recommended statistics

The following is the current proposed full boss-stat set. Exact counters can be adjusted after combat testing, but the
Archive should make the tracked data available in clearly labelled categories.

### Encounter totals

| Statistic                  | Definition                                                                                                       |
|----------------------------|------------------------------------------------------------------------------------------------------------------|
| Attempts                   | Total number of recorded encounters started.                                                                     |
| Victories                  | Total number of successful defeats.                                                                              |
| First-try victory          | Whether the first recorded attempt was a victory; also supports the optional First Try medal.                    |
| Fastest Victory            | Shortest recorded completion time among successful victories. This replaces the ambiguous label `Personal Best`. |
| Average encounter duration | Average duration of recorded attempts, if this proves useful in testing.                                         |
| Latest Encounter           | Snapshot of the most recently completed attempt, win or loss.                                                    |

Do not display a Defeats counter. Failed attempts remain reflected in Attempts and in the aggregate damage / action
statistics.

### Damage statistics

| Statistic            | Definition                                                            |
|----------------------|-----------------------------------------------------------------------|
| Total Damage Dealt   | Sum of damage dealt to the boss across recorded attempts.             |
| Average Damage Dealt | Total Damage Dealt divided by the number of recorded attempts.        |
| Total Damage Taken   | Sum of health damage received by the player across recorded attempts. |
| Average Damage Taken | Total Damage Taken divided by the number of recorded attempts.        |

Damage values should be displayed as whole numbers in the game's normal health / damage unit. Do not display a
percentage for damage taken unless a separate, explicitly named percentage metric is designed later.

**Calculation direction:** Averages should be presented as per-attempt averages and rounded to whole numbers. Healing
does not subtract from Total Damage Taken; the statistic measures damage received, not net health lost. If an attempt is
abandoned or reset, its treatment must be consistent and should be decided during implementation testing.

### Combat-action statistics

| Statistic          | Definition                                                                      |
|--------------------|---------------------------------------------------------------------------------|
| Successful Parries | Number of successful parries against this boss.                                 |
| Successful Dodges  | Number of attacks successfully avoided through a dodge, if reliably measurable. |
| Interrupts         | Number of boss actions interrupted by the player.                               |
| Healing Uses       | Number of healing actions used during recorded attempts.                        |

The exact definition of a successful dodge must be robust enough that the game does not count ordinary movement or an
attack that would not have hit as a dodge. If this is not reliable, omit the counter rather than showing misleading
data.

### Weapon statistics

| Statistic            | Definition                                                                                                                     |
|----------------------|--------------------------------------------------------------------------------------------------------------------------------|
| Most-used Weapon     | Weapon used in the greatest number of recorded attempts, or greatest share of encounter time; choose one rule and document it. |
| Most Victories With  | Weapon associated with the greatest number of successful victories.                                                            |
| First Victory Weapon | Weapon equipped for the first successful defeat, if milestone snapshots are retained.                                          |

Avoid labelling a weapon the player's **Favourite**. The Archive can report usage objectively, but it cannot know which
weapon the player personally likes most.

## 7.5 Encounter snapshots: keep history small

**ESTABLISHED DIRECTION:** Do not store or display a full individual record for every attempt. This would create a
large, noisy history with limited player value.

Use aggregate counters plus a small set of milestone snapshots. Current useful candidates are:

- first successful victory;
- first Dark Resonance victory;
- latest encounter;
- fastest victory.

The value of storing a full first-encounter snapshot is not settled. The current preference is to avoid a general
first-encounter data page. A snapshot of the first defeat may be considered if testing shows that it provides useful
context, but it is not required for the initial design.

The system should preserve enough data to calculate totals, averages and medals without retaining every hit, attack
and frame of every fight. A compact per-boss data structure is preferred.

## 7.6 Fastest Victory label

Use **Fastest Victory**, not **Personal Best**. `Personal Best` can refer to many different performance dimensions,
including taking the least damage or completing the fight fastest. Fastest Victory states exactly what the number means:
the shortest successful boss completion time.

If the Archive later tracks a lowest-damage victory, label that separately (for example, **Least Damage Taken in a
Victory**) rather than merging it into the fastest-time record.

## 7.7 Eva in the Combat Archive and arena rematches

**WORKING DIRECTION:** Eva's encounter is recorded for the player's benefit. It does not need a lore explanation for
why it appears in the Archive after the story ending.

Eva can be rematched by returning to and entering her original battle arena, as in the story encounter. The Archive
records and displays her statistics, but the rematch is initiated through the arena rather than through a special
reconstruction explanation or a separate Archive-only simulation.

Eva's statistics should not be revealed before the player's first attempt. After that attempt, her record becomes
visible and updates normally.

The story ending and epilogue remain intact. The ability to replay the fight is a gameplay feature and does not mean
that the real Eva has been released from the player's core again.

---

# 8. Boss mastery medals and completion percentage

## 8.1 Mastery medals

**ESTABLISHED DIRECTION:** Add optional boss mastery medals. They should recognise different forms of execution rather
than only reward fast victories.

| Medal            | Requirement                                                         | Notes                                                                                                           |
|------------------|---------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------|
| **Unscathed**    | Defeat the boss without receiving HP damage.                        | A blocked or absorbed hit may still qualify if it causes no HP loss.                                            |
| **Untouchable**  | Defeat the boss without any boss attack connecting with the player. | Stricter than Unscathed. A blocked or contacted attack should normally break this medal.                        |
| **Overwhelming** | Defeat the boss without using healing.                              | A no-heal victory; exact treatment of automatic healing or passive regeneration should be defined consistently. |
| **Swift**        | Defeat the boss within a defined time threshold.                    | Threshold may be boss-specific and tuned through testing.                                                       |
| **First Try**    | Defeat the boss on the first recorded attempt.                      | Candidate medal; see Section 8.3 regarding missability and player pressure.                                     |

Use the same medal framework for standard and Dark Resonance encounters, with separate records and variant labels.

## 8.2 Unscathed versus Untouchable

These two medals should remain distinct:

- **Unscathed** means the player completed the fight without losing HP to boss attacks. It allows defensive play that
  blocks, absorbs or otherwise negates damage, provided no HP is lost.
- **Untouchable** means the player was never hit or contacted by a boss attack. It is a stricter no-hit performance
  condition.

The game must communicate the difference clearly. If the combat system cannot reliably distinguish a blocked contact
from an avoided attack, the medal logic should be simplified and tested before release.

## 8.3 First Try medal: optional and non-punitive

**WORKING DIRECTION / OPEN:** A First Try medal is appealing as a simple recognition of an immediate victory, with a
separate Dark Resonance variant. However, it may make players feel disappointed, reload saves or restart a playthrough
when they do not earn it.

If retained:

- It must remain optional.
- It must not be required for the core 100% completion achievement.
- It must not be a condition for unlocking endings, content or essential rewards.
- The game should not prominently show an empty or permanently missed medal in a way that pressures the player to
  restart.
- It may appear as a positive record after the player earns it; absence should not be framed as failure.
- Dark Resonance First Try is tracked independently.

Test whether players see the medal as satisfying recognition or as a missable challenge before making it part of the
final achievement design. It may be better as a quiet personal record than a global completion requirement.

## 8.4 Completion screen and above-100% mastery

**WORKING DIRECTION:** The completion screen may show optional mastery progress and allow total completion to exceed
100%. Boss mastery medals can contribute to this extra mastery layer.

However:

- Optional boss mastery medals do **not** count towards the core 100% game-completion achievement.
- Core 100% should represent required progression, discoveries and completion criteria selected for the main game.
- The above-100% layer is supplementary recognition for players who want to master encounters.
- First Try should not be required for either core 100% or any essential unlock. Whether it contributes to the optional
  above-100% layer remains OPEN.

This gives completionists additional goals without making highly execution-dependent or easily missed feats mandatory
for the main completion achievement.

## 8.5 Full-stat accessibility and interface organisation

All tracked statistics should be available to the player. Avoid a design where only a few selected statistics appear
while the rest are hidden or omitted.

A boss record can be organised into sections or tabs such as:

1. **Overview:** Attempts, victories, Fastest Victory, latest result and medal status.
2. **Damage:** Total and average damage dealt / taken.
3. **Combat Actions:** Parries, dodges, interrupts and healing uses.
4. **Weapons:** Most-used weapon, most victories with and relevant milestone weapon data.
5. **Milestones:** First victory, first Dark Resonance victory, latest encounter and fastest victory snapshots.
6. **Mastery:** Unscathed, Untouchable, Overwhelming, Swift and First Try medals.

These are navigation sections, not a restriction on data. Every statistic the system records should be inspectable.
The exact menu layout is an interface decision and can be tested with the full roster.

---

# 9. Save-slot labels and optional homage

## 9.1 Named save slots

Save-slot naming is a player convenience. Labels such as `Hardcore`, `Speedrun`, `Exploration` or a custom text label
must not be confused with the protagonist's identity, title, reputation or story state.

## 9.2 Optional Ori homage

**WORKING DIRECTION:** A small, optional environmental reference to the Ori games may be included as an Easter egg.
Do not create a major character with an Ori-like name or build a central story element around the reference.

A low-key visual secret—such as a small pale wisp or gentle light in a hidden area—could reward players who recognise
the inspiration while still reading naturally as an original detail to other players. The reference should be an
homage, not a recreation of a recognisable character, scene or asset.

The existing Loomworks / *Hollow Weaver* concept has been discussed as a broad homage to Hollow Knight and
Silksong.

---

# 10. Open decisions and implementation notes

The following points are not fully locked and should remain visible in the main GDD's open-decisions table.

| Topic                       | Current direction                                                                                     | Still to decide / test                                                                                   |
|-----------------------------|-------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------|
| Protagonist's original name | Ash is the leading candidate; one fixed name discovered late.                                         | Confirm final name and its intended meaning. Orion and feminine-sounding alternatives remain unselected. |
| Eva's title                 | The Unwritten, The Unbound and The First Spark are liked.                                             | Select final title and exact title-card transformation.                                                  |
| Core engraving              | Robot names are physically etched onto cores; Aster removed the player's engraving.                   | Exact visual location, material, removal method and scan language.                                       |
| Central identity record     | Aster erased or isolated the player's connected registry record.                                      | Exact network architecture and how the hidden offline record survived.                                   |
| Aster's actions             | Removed name engraving and purpose-binding, and hid the player.                                       | Exact chronology and whether the identity erasure was performed before or after relocation.              |
| Ilyra's dialogue            | She asks the player's name and notices they cannot provide it.                                        | Exact scene placement and final wording.                                                                 |
| Rumour spread               | The Wanderer title spreads through NPCs and travelling characters.                                    | Which story flags cause which regions and NPCs to recognise it.                                          |
| Advanced scans              | Mostly advanced NPCs notice the missing identity and severed purpose-binding.                         | Which named characters can scan, and what each can infer.                                                |
| Eva sealing                 | Player reaches out from the ground; Eva accepts and enters the core; player collapses; fade to black. | Exact animation, timing, audio and core / Verdant Heart visualisation.                                   |
| Epilogue                    | Short guided movement and dialogue, no combat or unique moveset.                                      | Length, route, input control and exact NPC selection.                                                    |
| Grave scene                 | Strong candidate for final epilogue moment.                                                           | What the grave says and how it is staged.                                                                |
| Eva cosmetic                | Optional post-ending shell appearance inspired by the ending.                                         | Visual design, unlock persistence and availability across save files.                                    |
| Eva rematch                 | Return to the original arena; Archive records her stats.                                              | Exact arena state after ending and how the player re-enters it.                                          |
| Combat averages             | Whole-number averages per recorded attempt.                                                           | Handling of abandoned attempts, resets and co-op / assist features if applicable.                        |
| First encounter snapshot    | Full first-encounter data is not currently preferred.                                                 | Whether the first defeat deserves a small milestone record.                                              |
| First Try medal             | Appealing, but risks restart pressure.                                                                | Keep as a positive personal medal, and decide whether it contributes to optional >100% mastery.          |
| Mastery thresholds          | Swift and other medals are optional.                                                                  | Boss-specific time targets and rules for passive healing / damage negation.                              |
| Above-100% completion       | Optional mastery may raise displayed completion beyond 100%.                                          | Exact weighting and whether medals contribute equally.                                                   |
| Save-slot labels            | Player-editable labels with suggested presets.                                                        | Maximum length, localisation, allowed characters and platform UI constraints.                            |
| Ori homage                  | Small optional environmental Easter egg only.                                                         | Exact location and visual language.                                                                      |

---

# 11. README merge guide

The addendum is intended to be merged into the existing `README.md`. The following table identifies the most relevant
locations to update.

| Existing README section                                          | Suggested update                                                                                                                                                |
|------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **4.4 The Traveler's intervention after the collapse**           | Rename the character to **Aster, the Wayfinder** and add the removal of the protagonist's physical name engraving and central identity record.                  |
| **4.6 Eva and the Depths**                                       | Replace the short post-defeat description with the hand-reach invitation, core sealing, blank state, gradual identity development and later unknowing takeover. |
| **5.6 The player's removed purpose**                             | Add that the purpose-binding was removed separately from the player's name engraving and registry identity.                                                     |
| **12.5 Combat Archive boss rematches**                           | Replace the existing preliminary list of statistics with Sections 7–8 of this addendum.                                                                         |
| **12.6 Dark Resonance boss encounters**                          | Clarify that Dark Resonance statistics and mastery are independent from standard boss records.                                                                  |
| **12.7 Eva as a personalised encounter**                         | Add the post-first-attempt statistic visibility rule and original-arena rematch direction.                                                                      |
| **13.1 NPC and character concepts**                              | Rename The Traveler to **Aster, the Wayfinder**; keep Tarn and Bragg in their existing roles.                                                                   |
| **13.2 Naming conventions and identity**                         | Add the identity layers: The Stray, The Wanderer, the hidden personal name and A Spark Unbound.                                                                 |
| **13.3 Relationship and dialogue rules**                         | Add the rumour-spread approach, NPC refusal to use the Wanderer title, sceptical reactions and advanced scans.                                                  |
| **14.1 Menu organisation**                                       | Make the Combat Archive expose all tracked statistics through sections / tabs; add named save-slot labels only if save management is documented here.           |
| **18.7 Ending 4 — Eva (true ending)**                            | Replace the generic sealing step with the player reaching out, Eva entering the core, the protagonist collapsing and fading to black; expand the epilogue.      |
| **Appendix A. Terminology and system boundaries**                | Add The Stray, The Wanderer, A Spark Unbound, Aster / Wayfinder, core engraving, Unscathed, Untouchable, Fastest Victory and mastery medals.                    |
| **Appendix C. Current naming decisions and superseded concepts** | Add Aster / Wayfinder and preserve Skein, the Loomwright as the active title.                                                                                   |

Do not delete unrelated existing GDD content while merging. Where an old sentence conflicts with this addendum, use the
newer direction and retain unresolved details in the open-decisions list.

---

# 12. Terminology updates

| Term                   | Current meaning                                                                                                                                    |
|------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------|
| **The Stray**          | Derogatory label first applied to the protagonist by the Broken Factory Cargo-hauler after its identity scan fails.                                |
| **The Wanderer**       | Informal public reputation that spreads as the protagonist's actions become known. Not a universal title and not the protagonist's final identity. |
| **[Protagonist name]** | The protagonist's fixed original personal name, discovered in hidden late-game records. Ash is the leading candidate, not yet locked.              |
| **A Spark Unbound**    | The protagonist's eventual thematic title / identity, distinct from The Wanderer and the original assigned purpose.                                |
| **Aster**              | Preferred name for the character formerly called the Traveler.                                                                                     |
| **The Wayfinder**      | Aster's preferred title, reflecting their role in finding paths and possibilities for the protagonist.                                             |
| **Core engraving**     | Physical inscription of a robot's original name on its core casing / identification band.                                                          |
| **Identity registry**  | Ancient digital record linking a robot's identity and name to connected systems.                                                                   |
| **Unscathed**          | Boss victory without receiving HP damage.                                                                                                          |
| **Untouchable**        | Boss victory without any boss attack connecting with the player.                                                                                   |
| **Overwhelming**       | Optional boss mastery medal for defeating a boss without healing.                                                                                  |
| **Swift**              | Optional boss mastery medal for defeating a boss within a defined time.                                                                            |
| **First Try**          | Optional medal for defeating a boss on the first recorded attempt; must not become a core completion requirement.                                  |
| **Fastest Victory**    | Shortest successful boss completion time. Replaces the ambiguous label Personal Best.                                                              |
| **Dark Resonance**     | Alternate boss encounter category with independent statistics and mastery records.                                                                 |

---

# Design principles to preserve

- A name is not the same as a purpose. Losing an assigned purpose does not mean a character has no identity or value.
- The Wanderer is a reputation created by the world; A Spark Unbound is the protagonist's eventual self-defined
  identity.
- The Stray should remain a label used by particular characters, not a universal designation.
- Aster's removal of the protagonist's purpose-binding, physical name engraving and central identity record are distinct
  actions with distinct narrative reasons.
- The protagonist's invitation to Eva is an act of compassion and containment, not consent to permanent possession.
- Eva's later takeover should be tragic and unintended from her perspective; she does not know the protagonist remains
  within the core.
- The Combat Archive should recognise mastery without making failure a public-facing shame statistic.
- Optional mastery should extend completion for dedicated players without becoming mandatory for the core 100% game
  achievement.
- Do not let the epilogue imply that Eva has become a full second playable character with a new moveset or combat
  progression system.
