# A Spark Unbound — Game Design Document

### A world of machines, magic and memory

**Metroidvania · Precision action combat · Modular builds**  
*Consolidated working draft · 21 December 2026*  
*Project title: not yet determined*

This single document consolidates the original GDD, the World, Regions, Progression & Systems amendment, and subsequent
design decisions. It incorporates the current world geography, revised critical path, movement and combat systems,
Loomworks story phases, water storyline, Rime Peaks structure, character and boss updates, and late-game route towards
Eva.

It is a living design reference, not a locked production specification. It distinguishes established decisions from
working directions, open questions and illustrative examples.

**Revision note — 22 December 2026:** Integrates the amendment and later decisions. The Loomworks faction conflict now
occurs after the player obtains the standard Grapple and before the Mountain Biome. Skein’s first encounter grants Wall
Climb; the second visit resolves the Loomling–Viridan conflict and grants Anchor Joints / Retrieval Winch support. The
Rime Peaks are developed as the upper region of the broader Mountain Biome. Aeralis is its main guardian; Zephyr and
Squall are an optional summit boss. Nivis is removed from the current roster. Lumen is relocated to the Greenhouse and
receives a new title. “A Spark Unbound” is a provisional game-title candidate, not a locked commercial title.

---

# How to use this document

| Status                | Meaning                                                                                                         |
|-----------------------|-----------------------------------------------------------------------------------------------------------------|
| **ESTABLISHED**       | Explicitly stated or confirmed by the creator.                                                                  |
| **WORKING DIRECTION** | A current proposal that fits the concept and has been discussed, but may still change.                          |
| **OPEN**              | A decision that has not yet been made.                                                                          |
| **EXAMPLE**           | An illustrative weapon effect, quest, numerical value, location connection or scenario; not final balance data. |

When a topic includes both established facts and unresolved implementation details, the established facts are stated
first and the open details are identified separately.

# Contents

1. High concept and design pillars
2. Core player experience and gameplay loop
3. World structure, geography and biomes
4. Story premise and historical timeline
5. The World Heart, purposes and robot cores
6. The forces from the Depths: darkness, corruption and green blood
7. The player, shell and core progression
8. Weapons, techniques and mastery
9. Combat system
10. Movement and exploration abilities
11. Upgrades, equipment and economy
12. Enemies, bosses and changing world states
13. NPCs and factions
14. Player menu, map, memories and records
15. Repair Stations, death and recovery
16. Metro, train, Major Anchors and teleportation
17. Quests and collectibles
18. Story progression, Eva and the endings
19. Area design sheets and geographical connections
20. Scope, priorities and unresolved decisions  
    Appendix A. Terminology and system boundaries  
    Appendix B. Working principles for future additions

---

# 1. High concept and design pillars

A precision-focused Metroidvania about an ancient robot awakening after the Great Collapse in a world shaped by a fallen
civilisation, abandoned machines, plant societies and energy originating from the Depths.

The player has lost their memories and identity. They explore interconnected regions, recover memories, meet robots and
plant beings, defeat guardians, improve their equipment and investigate the spreading corruption. Their unusually
capable core is connected to the World Heart, the energy beneath the world and the being called Eva, who begins
communicating with them after their awakening.

The player was created during the final conflict before the Great Collapse. The Scientist who created them recognised
that the World Heart was failing and developed a special core with unusually high capacity and compatibility with dark
energy. The player was originally assigned the purpose of preserving the world, but the Wayfinder later removed that
binding and hid them away from the Reaper. The player therefore begins the present-day journey without the purpose for
which they were created.

The central narrative question is whether a world can remain stable without controlling the purposes and identities of
the beings living in it.

## 1.1 Design pillars

| Pillar                    | Player promise                                                              | Design implication                                                                                                                       |
|---------------------------|-----------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------|
| Precision combat          | Victory comes from reading enemies and executing well.                      | Dodge, parry, interrupt, projectile interaction, stagger windows and readable boss patterns matter more than raw statistics.             |
| Build freedom             | Players can create distinctive and unconventional loadouts.                 | Shell, core and weapon modifications interact through capacity limits and optional synergies.                                            |
| Meaningful exploration    | Curiosity leads to abilities, upgrades, shortcuts, lore and changed routes. | Movement abilities gate critical routes; weapons can help with exploration but are never mandatory for critical progression.             |
| An evolving world         | The world reacts to major events.                                           | Boss victories, facility changes, corruption and quests can alter NPCs, enemies, routes and services.                                    |
| Mystery through discovery | The world does not explain itself immediately.                              | Memories, environments, NPC testimony, records and contradictions gradually reveal the collapse, the World Heart, the Wayfinder and Eva. |
| Identity and purpose      | The player can choose what they become.                                     | Robot purpose-bindings, the player's removed purpose and the endings all explore autonomy, control and responsibility.                   |

## 1.2 Design guardrails

- Player skill should remain the dominant factor in combat. Equipment supports a preferred playstyle or introduces
  options; it should not become a mandatory answer to a boss.
- No weapon should be required to complete a mandatory route. Weapons may reveal optional interactions, shortcuts or
  rewards.
- Installable upgrades should be recoverable and rearrangeable. Permanent progression is reserved for abilities, story
  unlocks and deliberate integrations such as the map being absorbed into the shell.
- Dark energy, corruption and green-blood infection are related but are not interchangeable concepts.
- The World Heart is both a major energy reservoir and the centre of systems that regulate robot purposes, core
  maintenance and ancient infrastructure. The exact technical boundaries between these functions must remain consistent.
- World changes should feel consequential without arbitrarily removing large amounts of content or making the player
  feel punished for progressing.
- The standard endings should each feel like legitimate conclusions. The Eva ending is the most complete resolution of
  the world's major conflicts, not a declaration that the other endings are invalid.

## 1.3 At a glance

| Item              | Current direction                                                                                                                                                                                                                    |
|-------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Genre             | Metroidvania / action-adventure with precision-focused combat.                                                                                                                                                                       |
| Combat philosophy | Skill-dominant: dodge, parry, interrupt, read telegraphs and punish openings.                                                                                                                                                        |
| Build philosophy  | Extensive modular customisation; builds change approach and comfort, not whether content is beatable.                                                                                                                                |
| World structure   | An interconnected network organised around a central ancient capital, outer biomes and deep underground regions.                                                                                                                     |
| Target length     | Approximately 25–40 hours; a design target, not a production estimate.                                                                                                                                                               |
| Primary mystery   | Why the player was created, what happened to the World Heart, what lies in the Depths and why Eva can contact the player's core.                                                                                                     |
| Distinctive hooks | Purpose and identity; darkness/green-blood interactions; weapon mastery; the Combat Archive; a build-reflecting death manifestation; an expanding metro cart; Eva's relationship with the player and a multi-stage ending structure. |

---

# 2. Core player experience and gameplay loop

## 2.1 Main gameplay loop

1. Explore a biome, uncover routes, secrets, Repair Stations, Sanctums, NPCs and environmental clues.
2. Fight enemies using timing, positioning, dodges, parries, interruptions and weapon-specific tools.
3. Collect scrap, quest items, Pure Steel, memories, maps, specimens and unique components.
4. Restore infrastructure: Repair Stations, Forges, Major Anchors, metro stations and other facilities.
5. Improve the character through shell capacity, core upgrades, weapon techniques, weapon modifications and
   darkness/green-blood-related progression.
6. Revisit earlier areas with new movement abilities or changed world states; discover altered enemy populations, new
   quests and new paths.
7. Use memories, NPC testimony and records to piece together the Great Collapse, the Scientist, the Reaper, the
   Wayfinder, the World Heart, the Depths and Eva.

## 2.2 Progression layers

| Layer                  | What it changes                                                                          | Primary sources                                                                                                                  |
|------------------------|------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------|
| Player skill           | Execution, timing and encounter knowledge.                                               | Practice, enemy telegraphs, boss patterns and Combat Archive challenges.                                                         |
| Movement progression   | Access to new routes and traversal options.                                              | Permanent movement abilities and story/boss rewards.                                                                             |
| Shell progression      | Number of modifications and gadgets that can be installed.                               | Ancient Forges, Pure Steel and components.                                                                                       |
| Core progression       | Health, energy, capacity, structural integrity, stability and story-defined core states. | Core materials and upgrades applied at Forges; quests and major story events for story-defined states such as the Verdant Heart. |
| Weapon progression     | Moves, specialisations, capacity and combat effects.                                     | Teachers, weapon discoveries, Forges, components and bosses.                                                                     |
| Darkness / green blood | Risk-reward and organic effects, including specific synergies.                           | Sanctums, plant-related shrines, exploration and NPCs.                                                                           |
| World progression      | Access, NPC availability, infrastructure and enemy/world states.                         | Bosses, quests and facility restoration.                                                                                         |
| Narrative progression  | Understanding of the player's creation and the world's history.                          | Memories, records, character quests, the Archives, Cradle, Crucible and Depths.                                                  |

---

# 3. World structure, geography and biomes

The world is an interconnected 2D Metroidvania network organised around a central ancient Capital, outer natural and
industrial regions, the Underworks, specialised Deep Facilities and the alien Depths. Regions are not separate
horizontal layers: passages, shafts, lifts, metro routes, aqueducts and maintenance systems connect areas at different
elevations and depths.

The critical path is guided, but the world should increasingly branch and loop. Players should see significant
destinations before they can fully reach them, return to familiar places with new traversal abilities, and encounter
story-driven changes that make revisits meaningful.

## 3.1 Geographical principles

### Capital and central hill

The Capital occupies the central region and is built around a rising hill. Sacred Ascents climb the hill towards the
Spire. The Spire’s foundations extend down through the hill and bedrock; the World Heart is housed high within the
central structure. The Capital contains civic and residential districts, Central Station, a lower freight terminal,
Archives access, Greenhouse access and routes towards the Crucible.

### Outer regions

- **South-west / western starting side:** Broken Factory and Freight Outskirts village, near the western side of the
  Capital and the broken factory.
- **Eastern natural belt:** Ancient Woods, Swamp, Filtration Works, Aqueduct Gardens, Overgrown and the eastern
  archive/water network.
- **Western hinterland:** Harvestlands, Stonewake Quarry, Ironvein Mine, Vault and Seed Vault.
- **Highlands:** Mountain Biome, with Aqueduct Rise, Windscar Pass and the upper Rime Peaks.
- **Industrial outskirts:** Foundry and routes into the Deep Powerplant.

### Underground and deep regions

The Underworks is an extensive infrastructure network beneath and between surface regions. It includes metro passages,
Waterworks, Conduit Galleries, Loomworks and the Rootways. The Cradle lies deep beneath the Capital. The Crucible is a
separate activation and combat-training complex in the Capital’s inner district, preferably on an elevated or fortified
terrace. The Prisons are an underground containment facility in the world above the Depths. The Deep Powerplant provides
a route to the Threshold and the Depths.

## 3.2 Regional and facility overview

| Region / facility                | Role and identity                                                                                                                                       | Status                               |
|----------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------|--------------------------------------|
| Broken Factory                   | Starting area: abandoned robot assembly / storage facility containing the Awakening Chamber and the Wayfinder’s hidden research facility.               | ESTABLISHED                          |
| Freight Outskirts village        | Early settlement west of the Capital, near the Broken Factory. The Elder helps install the salvaged Dash component at a Repair Station.                 | ESTABLISHED DIRECTION                |
| Capital                          | Central ancient city, civic districts, metro interchange and access to major facilities.                                                                | ESTABLISHED                          |
| Sacred Ascents                   | Religious and processional district climbing the central hill towards the Spire; includes the early combat-calibration chamber in Lower Sacred Ascents. | ESTABLISHED DIRECTION                |
| Ancient Woods                    | Natural woodland, ruins and ecosystems predating the ancients.                                                                                          | ESTABLISHED                          |
| Swamp                            | Untamed wetland and catchment terrain; route towards Filtration Works.                                                                                  | ESTABLISHED                          |
| Filtration Works                 | Industrial water-treatment facility; restoration changes downstream water flow.                                                                         | ESTABLISHED DIRECTION                |
| Aqueduct Gardens                 | Designed public gardens and water architecture; visibly changes when water is restored.                                                                 | ESTABLISHED DIRECTION                |
| Overgrown                        | Home of the Viridans and Ilyra’s Verdant Court.                                                                                                         | ESTABLISHED                          |
| Rootways                         | Underground extension of Overgrown, where roots follow old drainage and water networks.                                                                 | ESTABLISHED NAME; retain             |
| Stillwater Grotto / East Archive | Eastern archive and submerged lake complex; shallow and deep sections are gated by swim equipment.                                                      | ESTABLISHED DIRECTION                |
| Harvestlands                     | Outdoor agricultural hinterland, terraces, orchards, granaries and irrigation infrastructure.                                                           | ESTABLISHED                          |
| Stonewake Quarry                 | Exposed stone extraction landscape between Harvestlands and Mine; abandoned machinery, cliffs and freight routes.                                       | WORKING NAME; preferred              |
| Ironvein Mine                    | Underground extraction and freight network with shafts, ore processing, cargo lifts and rail connections.                                               | WORKING NAME; preferred              |
| Vault / Seed Vault               | Secure storage complex; Seed Vault remains within this biome. Latch grants Grapple.                                                                     | ESTABLISHED                          |
| Loomworks                        | Specialised Ferrosilk workshop in the Underworks, adopted by Skein and the spider colony. Two distinct story visits.                                    | ESTABLISHED                          |
| Mountain Biome                   | Broad highland region linking the Harvestlands aqueducts to the upper mountains.                                                                        | WORKING DIRECTION; adopted structure |
| Rime Peaks                       | Cold, high-altitude upper region of the Mountain Biome, not a separate umbrella biome.                                                                  | WORKING DIRECTION; adopted structure |
| Greenhouse                       | Controlled botanical research and preservation facility connected to the Capital. Lumen’s encounter is located here.                                    | ESTABLISHED / UPDATED                |
| Foundry                          | Industrial refining and manufacturing of Pure Steel, alloys, shells and weapons.                                                                        | ESTABLISHED                          |
| Deep Powerplant                  | Geothermal / industrial energy-generation facility and approach to the Depths.                                                                          | ESTABLISHED                          |
| Threshold                        | Ancient entrance facility at the bottom of the Deep Powerplant; contains the sealed Deep Seal.                                                          | WORKING NAME; preferred              |
| The Depths                       | Alien domain of void-like beings and dark-energy phenomena; no metro or ordinary teleportation.                                                         | ESTABLISHED                          |
| Cradle                           | Underground robot-creation facility beneath the Capital.                                                                                                | ESTABLISHED                          |
| Crucible                         | Separate activation, combat-training and qualification facility in/near the Capital.                                                                    | ESTABLISHED                          |
| Prisons                          | Artificial ancient containment facility; Eva’s Binding Chamber is here, not in the Depths.                                                              | ESTABLISHED                          |
| Spire / World Heart              | Central vertical structure and high citadel containing the World Heart.                                                                                 | ESTABLISHED                          |

## 3.3 Mountain Biome and Rime Peaks structure

The Mountain Biome is the umbrella region. The Rime Peaks are its colder, higher-altitude section. This preserves the
mountain’s connection to the Harvestlands and aqueduct system while giving the upper region a distinct glacial identity.

| Sub-area                   | Identity and function                                                                                                                                               |
|----------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Aqueduct Rise**          | Lower mountain foothills and aqueduct infrastructure supplying water to the Harvestlands. The player can discover this area before being able to explore it deeply. |
| **Windscar Pass**          | Exposed cliffs, narrow paths, powerful winds, broken bridges and vertical traversal. Grapple and Wall Climb become useful here.                                     |
| **Rimefield Basin**        | Glacial valley with frozen lakes, ice caves, research remnants and frozen aqueduct infrastructure.                                                                  |
| **Sky Aerie**              | High-altitude sanctuary and natural territory of Aeralis, the main Mountain guardian.                                                                               |
| **Stormwatch Observatory** | Optional summit facility and ancient atmospheric / communication research station. Zephyr and Squall live at the peak and guard it.                                 |
| **Glacier Underways**      | Optional ice-cave and maintenance network that creates shortcuts and hidden routes beneath the basin.                                                               |

Aeralis is the main progression guardian and grants Double Jump / wings. The Stormwatch Duet is an optional summit
encounter reached after Double Jump opens the upper route. The summit should be visible or hinted at from lower mountain
areas, creating a long-term destination for the player.

## 3.4 Broad connectivity and infrastructure

The following is a planning relationship, not a final tile-by-tile map:

```mermaid
flowchart TD
  BF[Broken Factory] --> FV[Freight Outskirts village]
  FV --> CAP[Capital / Lower Sacred Ascents]
  CAP --> EW[Eastern wilderness]
  EW --> OG[Overgrown]
  EW --> SA[Stillwater Grotto / East Archive]
  EW --> UW[Underworks / Conduit Galleries]
  UW --> LW[Loomworks]
  SA --> SW[Sunken Archives]
  SW --> FW[Filtration Works]
  CAP --> HL[Harvestlands]
  HL --> SQ[Stonewake Quarry]
  SQ --> IM[Ironvein Mine]
  IM --> VA[Vault / Seed Vault]
  VA --> LW2[Loomworks return route]
  HL --> AR[Aqueduct Rise]
  AR --> WP[Windscar Pass]
  WP --> RB[Rimefield Basin]
  RB --> SAe[Sky Aerie / Aeralis]
  SAe --> SO[Stormwatch Observatory / optional Duet]
  CAP --> GH[Greenhouse / Lumen]
  IM --> FD[Foundry]
  FD --> PP[Deep Powerplant]
  PP --> TH[Threshold]
  TH --> DEP[The Depths]
  CAP --> CRA[Cradle]
  CAP --> CRU[Crucible]
  CAP --> PR[Prisons]
  CAP --> SPI[Spire / World Heart]
```

Walkable routes must be distinguished from infrastructure links. Aqueducts, rails, pipes and communication repeaters may
connect distant regions functionally without being traversable player routes. The metro is one passenger/freight
transport system; it is not the same as water conduits or communication relays. The Depths remain outside ordinary metro
and teleportation networks.

### Water network

The eastern water system links the Swamp catchment, Filtration Works, Aqueduct Gardens, the East Archive / Stillwater
Grotto and the Sunken Archives. The mountain aqueducts supply the western Harvestlands. These are connected water
systems, not necessarily continuous walkable passages. Restoring Filtration Works should visibly improve water quality
and downstream flow; Nacre verifies the restored water before opening the deep lake / Archive routes. Aqueduct Gardens
should visibly refill as a consequence.

### Communication network

The ancients also maintained a long-distance communication network using relay stations and repeaters. Stormwatch
Observatory is one summit node. Activating its repeater can restore a local link or provide a small world-state / lore
reward, but should not be confused with the metro or the World Heart's power network. The exact extent, functionality
and quest role of the wider network remain open.

## 3.5 World-state progression

Major events should use explicit world-state flags rather than relying only on a global corruption value. Examples
include `Skein_First_Encounter_Resolved`, `Latch_Defeated`, `Loomworks_Conflict_Resolved`, `Filtration_Restored`,
`Nacre_Gates_Opened`, `Aeralis_Defeated`, `Stormwatch_Duet_Defeated`, `Power_Relay_Restored` and
`Verdant_Heart_Stabilised`.

| World-state change                               | Possible consequence                                                                                      |
|--------------------------------------------------|-----------------------------------------------------------------------------------------------------------|
| Guardian defeated                                | Security systems become passive, routes open, lifts activate or NPCs return.                              |
| Filtration restored                              | Water quality and flow visibly change; Aqueduct Gardens refill.                                           |
| First Skein encounter resolved                   | Original Loomlings become friendly / neutral unless provoked.                                             |
| Grapple acquired and player returns to Loomworks | The faction conflict is revealed in its active state; combat defenders and barricades alter the workshop. |
| Loomworks conflict resolved                      | Loomlings and Viridans can coexist; later green-blood infection remains a separate future event.          |
| Power Relay restored                             | Power-dependent Deep Facility machinery and routes reactivate.                                            |
| Green-blood infection spreads                    | Selected areas of Rootways, Overgrown and Loomworks change, with distinct infected enemies and hazards.   |

## 3.6 Geography and scope guardrails

Not every named place must be a full-sized biome. Stonewake Quarry, Ironvein Mine, the Threshold, Stormwatch Observatory
and Glacier Underways can be substantial sub-regions or facilities. The Rime Peaks should initially be scoped as a
compact major branch within the Mountain Biome, not automatically as a separate full biome. The target game length
remains approximately 25–40 hours and should guide production decisions.

# 4. Story premise and historical timeline

## 4.1 Opening premise

The player is an ancient robot that awakens after hundreds or possibly thousands of years of dormancy. Their body and
mind are damaged, and they no longer know who they are, where they are or what happened before they went dormant.

The player awakens in the Broken Factory, not the Crucible where they were originally meant to complete activation and
combat training. The Wayfinder moved them there after the Great Collapse, removed their original purpose-binding and hid
them. The player begins the game without the assigned purpose of preserving the world.

Shortly after the player's core is reactivated, Eva makes contact. The player initially assumes she is an internal core
system or operating-system assistant.

## 4.2 The ancient civilisation and the Great Collapse

1. The ancient civilisation discovered and used dark energy originating from the Depths. It created robot cores using
   ancient runes and magic to contain dark energy safely inside a core. A metal shell was built around each core, then
   cogs and mechanical components gave the body physical function.
2. The World Heart became the central reservoir and regulator of the civilisation's energy systems. It assigned purposes
   to robots and reinforced their purpose-bindings. It also supported core maintenance, repair infrastructure and
   ancient facilities.
3. The ancients became increasingly consumed by greed. They neglected the World Heart, stopped maintaining it properly
   and stopped visiting or repairing it as they once had.
4. The World Heart began cracking and releasing uncontrolled corruption. Its influence amplified emotions and greed
   among the ancients, intensifying conflict over resources and dark energy.
5. Multiple wars broke out. The conflict further damaged the World Heart and the civilisation's infrastructure.
   Shockwaves and failures destroyed routes and facilities, leaving people, robots and plants isolated or trapped in
   their respective biomes.
6. The World Heart eventually ruptured or suffered a catastrophic failure. The remaining ancients died or disappeared,
   the containment of dark powers weakened, and the world entered a long period of decay.
7. The World Heart retained some remaining strength after the collapse, but its ability to sustain infrastructure, core
   repairs and the containment of dangerous powers continues to deteriorate.

The exact sequence of the final wars, the rupture and the deaths of the remaining ancients still needs a detailed
canonical timeline. The player's original purpose was to preserve the world, but the Wayfinder removed that
purpose-binding after the collapse.

## 4.3 The Scientist and the player's creation

The Scientist was one of the few ancients who recognised that the World Heart was failing. During the final conflict,
before the Great Collapse, the Scientist created the player using a specially designed core.

The player's core is not made from a fundamentally different substance than ordinary robot cores. All robot cores
contain dark energy sealed within ancient runes and magic. The player's key difference is unusually high capacity and
compatibility: it can contain much more dark energy and interact with it in unusual ways.

The player was assigned the purpose of **preserving the world** by the World Heart. They were placed in the Crucible,
where their activation and combat training were meant to be completed. The Great Collapse interrupted this process
before it was finished.

The Scientist's full identity, methods, precise design goal and fate remain major narrative mysteries.

## 4.4 The Wayfinder's intervention after the collapse

The Wayfinder is one of the earliest robots. Before the collapse, they spent time researching the world in the Archives
and knew the Scientist, although they were not especially close.

After the collapse, the Wayfinder travelled the world, searched for answers and investigated the World Heart. Through
their research, they discovered the Scientist's work and found the player still dormant in the Crucible.

The Wayfinder:

- moved the player from the Crucible to the Broken Factory;
- used knowledge of runes, ancient magic, core research and their own experiments on cores to remove the player's
  weakened purpose-binding;
- hid the player to protect them from the Reaper and to let them exist without an assigned purpose;
- continued researching how the world and the World Heart might be repaired;
- eventually reactivated the player when time was running out and the conditions for the Wayfinder's plan were in place.

The Wayfinder does not initially know that Eva will be able to communicate with the player's core after awakening. The
player's unique capacity and compatibility create a connection the Wayfinder did not anticipate.

The Wayfinder may have been created as a guardian of Eva or may have taken on that role. The exact origin and nature of
this guardianship remain OPEN. The Wayfinder is also unusually capable of harnessing both dark energy and plant-related
power, making them resemble the player in some respects, but their capacity is lower. They may test the player's
abilities to determine whether the player can help repair or stabilise the world.

## 4.5 The Reaper

The Reaper is a robot whose original purpose was assigned by the World Heart: destroy the ancients and robots believed
to be sources of evil, in order to restore peace to the world.

The Reaper interprets that purpose as the destruction of robots and the remaining ancient civilisation. The
purpose-binding does not make the Reaper a mindless machine; it constrains their ability to abandon the task. Because
the World Heart has not reinforced the binding for centuries, it has gradually weakened. The Reaper has become more
autonomous and increasingly conflicted about whether destroying all robots is truly the best way to protect the world.

The Reaper knows the player from before the collapse through the Scientist and recognises the Scientist's work. Seeing
the World Heart broken and the player alive makes the Reaper consider helping repair it with the player.

The Reaper eventually confronts the player and, after being defeated later in the story, surrenders the Scythe. The
weapon was made by the ancients in a forge using special runes and was given to the Reaper to help fulfil their purpose.
It can damage a robot's shell and disrupt or destroy the sealed core more effectively than ordinary weapons.

The Reaper's surrender marks a transfer of responsibility: they entrust the player with protecting the world and
deciding its fate.

## 4.6 Eva and the Depths

Eva is a powerful being from the Depths. She is not imprisoned in the Depths; she is imprisoned in an ancient
containment facility in the world above, within the Prisons. Her bindings are made from powerful runes and dark magic.

Beings from the Depths are manifestations of the void. They do not have ordinary feelings, emotions or personal goals.
Their nature is to spread nothingness into the world. Their actions should feel alien and unnatural rather than
motivated by conventional hatred, revenge or ambition.

Eva needs a being with sufficient capacity and compatibility to break her bindings. The player's unusual core can hold
far more dark energy than an ordinary robot core, making them capable of releasing her.

Eva makes contact with the player after the player's core is reactivated. She presents herself as an internal assistant
or core system. Her communication can include accurate information, lies, partial truths, omissions and redactions. Her
guidance is useful, but it gradually becomes clear that it is not neutral.

When the player releases Eva's bindings, she does not simply become an ally. She instinctively attacks the player, then
flees towards the World Heart, drawn to its enormous concentration of dark energy. The player can pursue her and witness
her absorb a significant amount of the World Heart's energy before the final confrontation.

After Eva is defeated, the player seals her inside their own core. The core suppresses or locks away Eva's original void
influence and impulses. She enters a blank state, analogous to waking from a nightmare without the thoughts and
compulsions that previously defined her. Through her connection with the player, she gradually begins developing her own
emotions and individual identity.

In the Eva ending, Eva eventually gains full control of the player's body without realising that the player's
consciousness remains somewhere inside the core. The ending shows Eva travelling beyond the playable world and later
visiting the player's grave. Her grief suggests that she has developed feelings and that the player may still exist
within her.

## 4.7 The plant societies

The world contains several plant-related regions with different histories and communities:

- The Forests are ancient natural ecosystems that existed before the ancients arrived. Their plant life and mysteries
  are not simply products of ancient experiments.
- The Greenhouse is an ancient research facility. The ancients experimented with plants and dark energy there. Their
  work produced or accelerated green-blood phenomena and affected the development of sentient plant life.
- The Overgrown contains the largest known plant community, protected and governed by **Ilyra, Queen of the Verdant
  Court**. Her common epithet is **the Briar Queen**. The inhabitants have developed their own rules and society.

**The Viridans** is the preferred collective name for the sentient plant peoples. A single member is a *Viridan*; the
plural is *Viridans*, and *Viridian* can be used as an adjective. The term describes a broad people, not a single
biological origin. Some sentient plant life may predate the ancients, while other forms of sentience were influenced or
accelerated by Greenhouse experiments and exposure to dark energy.

Possible lineages such as Rootborn, Bloomkin, Thornkin and Sporekin are optional cultural or biological groupings, not
established taxonomy. A plant being affected by uncontrolled green-blood infection may be described as
**Blight-Touched**; this is a condition, not a separate species.

Ilyra's title refers to the major plant society of the Overgrown. It does not require every natural plant community,
especially older forest communities, to be governed by her. The plants distrust the ancients and, by extension, robots
built as tools of the ancient civilisation.

The Verdant Heart is not a trophy dropped by Ilyra. It is a story and progression outcome created through the broader
plant questline and the relationship built with the Viridans. Its exact creation process and mechanics remain OPEN. No
plant-based movement ability is currently selected.

## 4.8 Narrative delivery principles

- Let the player infer history from environmental details, records, memories, boss encounters and NPC reactions.
- Allow memories to contradict what NPCs have said. Contradictions should prompt investigation rather than immediately
  identify one source as correct.
- Foreshadow Eva through unusual knowledge, selective warnings, redactions and interest in specific facilities or
  bindings.
- Keep the true purpose of Sanctums mysterious until later in the story. Their visual language can differ without giving
  away their shared history.
- Let the Reaper's recognition of the Scientist's name or work be a strong clue that the player's creation predates the
  present journey.
- Do not let the Wayfinder know everything. Their long research history gives them substantial knowledge, but the
  player's connection with Eva is initially unknown to them.
- Reveal the relationship between the World Heart, robot cores, the Prisons and the Depths in stages.

---

# 5. The World Heart, purposes and robot cores

## 5.1 The World Heart

The World Heart is the central ancient power source and regulator. It contains a massive reservoir of dark energy—the
same underlying energy contained in robot cores—and was central to the ancient civilisation's ability to maintain its
systems.

Its established or strongly supported functions include:

- assigning purposes to newly created robots;
- reinforcing robot purpose-bindings over time;
- supporting or synchronising robot cores;
- supplying energy to the network of Repair Stations and Major Anchors so damaged robot cores can be restored;
- powering or regulating ancient facilities;
- helping contain dangerous dark powers associated with the Depths.

These functions should be distinguished even if they draw upon the same reservoir. The exact technical relationship
between core synchronisation, repair, purpose-binding and containment remains a design detail to finalise.

The World Heart has been deteriorating since the Great Collapse. It has lost much of its strength and is gradually
losing the ability to contain the dark powers sealed within and to sustain the systems connected to it.

## 5.2 Robot cores

All robot cores contain dark energy. Ancient runes and magic form a seal around that energy, keeping it contained and
making it safe while the core remains intact.

A core is both a source of power and a magical containment vessel. When its seal cracks or the core is damaged, dark
energy can leak out and destabilise the robot.

The player's core follows the same fundamental principles as ordinary robot cores. Its special qualities are:

- unusually high dark-energy capacity;
- unusual compatibility with dark energy;
- the ability to interact with green-blood-related energy in ways ordinary cores cannot safely manage;
- the ability to hold an entity from the Depths after the relevant story event.

The player is not immune to all dark-energy effects. High capacity is not the same as unlimited stability or immunity.

## 5.3 Purpose assignment and purpose-bindings

The World Heart gives robots a purpose. A purpose establishes the task or direction that a robot is bound to fulfil. It
does not dictate every movement or decision like a simple command script.

A robot interprets its purpose itself. It can think, develop a personality, form relationships and choose how to pursue
its assigned task. However, while the binding is strong, it cannot deliberately abandon the underlying purpose.

The World Heart periodically reinforces or refreshes purpose-bindings. When the World Heart stops doing this, the
binding gradually weakens. As it weakens, the robot gains more autonomy, thinks more independently and may gradually
move away from its original interpretation or task.

Purpose and sentience are separate concepts: a robot can be intelligent and emotionally expressive while still being
constrained by a purpose-binding.

| State                   | Effect                                                                                                       |
|-------------------------|--------------------------------------------------------------------------------------------------------------|
| Strong binding          | Robot retains its own personality and interpretation but cannot deliberately abandon the underlying purpose. |
| Weakening binding       | The robot becomes more autonomous; its interpretation and behaviour may drift.                               |
| Severed or lost binding | The robot is no longer constrained by the assigned purpose and can choose its own direction.                 |

The Reaper illustrates a purpose that has weakened over a very long period. The player is a different case: the
Wayfinder
deliberately removed the weakened binding using knowledge of runes, ancient magic, core research and personal
experiments.

## 5.4 Repair infrastructure and World Heart dependency

Repair Stations and Major Anchors are connected to the ancient energy network. They use energy from the World Heart to
repair robot shells, stabilise damaged cores and synchronise core systems. This is why robots with different shells and
purposes can still use the same repair infrastructure: their cores contain the same underlying dark energy.

If the World Heart is destroyed or loses its remaining power, the repair network will eventually stop functioning. The
loss is not necessarily instantaneous because stations and conduits may retain residual energy, but the long-term
consequence is severe:

- damaged robot cores can no longer be properly repaired;
- broken robots may be impossible to restore;
- some robots may eventually die if their cores depended on World Heart support;
- Anchors and other network services may become unreliable or stop working.

The exact degree of dependency may differ between robots and facilities. Some robots may be able to operate
independently for a long time, while others rely more heavily on synchronisation.

## 5.5 The Reaper's purpose as a case study

The Reaper's purpose is to destroy the ancients and robots deemed responsible for evil, in order to restore peace. The
Reaper's own interpretation once made this task seem absolute. Over centuries without purpose reinforcement, the binding
has weakened and the Reaper increasingly questions whether destroying every robot is compatible with protecting the
world.

This is not an exception to the purpose system. It is an example of a binding becoming weak enough for the robot to
reconsider how to interpret and fulfil its original purpose.

## 5.6 The player's removed purpose

The World Heart originally assigned the player the purpose of preserving the world. The Great Collapse interrupted the
player's activation and training in the Crucible. After the collapse, the Wayfinder found the player, moved them to the
Broken Factory and removed the remaining purpose-binding and their name engraved into the core.

The player therefore awakens without a name and the task that originally justified their creation. This is central to
the game's
theme of identity and self-determination.

---

# 6. The forces from the Depths: darkness, corruption and green blood

## 6.1 Dark energy and the Depths

Dark energy originates from or is associated with the Depths. The ancient civilisation learned to harness it and used it
in robot cores, magic, machinery and containment systems.

Dark energy itself is not identical to corruption. Inside an intact robot core, it is sealed by ancient runes and magic
and can be safely contained. Uncontrolled exposure to dark energy can infect or destabilise living systems.

The Depths are not a prison. They are a deep, alien domain inhabited by void-like beings and dangerous phenomena. Eva is
a being from the Depths, but her prison is an artificial facility in the world above.

## 6.2 Corruption

Corruption is an external form or effect of dark energy infecting a life form. It can destabilise identity, behaviour
and physical structure. In robots, corruption may cause aggression, unpredictable behaviour and mechanical/organic
transformation. It is not the same thing as the safely contained dark energy inside an intact core.

The Great Collapse and the World Heart's deterioration allowed uncontrolled dark energy and corruption to spread through
the world.

## 6.3 Green blood

Green blood is a plant-associated infection or manifestation produced through the interaction of plant life and dark
energy. The ancients experimented with plants and dark energy in the Greenhouse, and their work produced or accelerated
the spread of green-blood phenomena.

Green blood can encourage growth and organic adaptation, but it can also overwhelm a plant's identity and control.
Infected plants may become dangerous or monstrous, much as corrupted robots can lose control of themselves.

Green blood is not automatically a benevolent counterpart to darkness. Raw infection is dangerous. The player may
eventually learn a controlled relationship with green-blood energy through the plant storyline and the Verdant Heart.

## 6.4 Sentient plants and plant societies

Sentient plant life is not necessarily all created by the ancients. Some forests existed before the ancient civilisation
arrived, and some plant intelligence may have developed independently. Ancient experiments altered plant life and caused
or accelerated other forms of sentience.

The plant societies have their own rules, history and distrust of ancient machinery. The Overgrown contains the largest
known plant community, protected by the Plant Queen.

## 6.5 Beings from the Depths

Beings from the Depths are void-like entities. They do not have ordinary feelings, emotions or personal goals. Their
nature is to spread nothingness into the world. Their behaviour should feel alien, unnatural and difficult for ordinary
living beings to understand.

Eva's behaviour before containment is an expression of her void nature, not conventional hatred or a human-like desire
for revenge. When she is later sealed inside the player's core, the core suppresses or locks away her original void
influence and impulses. She enters a blank state and gradually develops her own feelings through her connection with the
player.

## 6.6 Sanctums and discovery

Use the general name **Sanctums** rather than revealing a taxonomy such as Dark Sanctum or Corruption Sanctum early in
the story. Some locations may be ancient ruins associated with unusual energy; others may be plant-related shrines or
overgrown structures. Their real purpose and relationship to the Depths should be revealed gradually.

## 6.7 Upgrade examples and synergies

| Upgrade family            | Illustrative effects                                                                                                                                                     |
|---------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Dark modifications        | Higher weapon damage at a health cost; special attacks gain an additional dark wave; stronger stagger at an energy cost; enhanced attacks at low health.                 |
| Green-blood modifications | Heal on successful hits; root or slow enemies; release spores; create thorns; apply seeds that trigger later; form temporary organic armour; change attacks or movement. |
| Hybrid synergies          | One effect may offset part of another's negative cost, amplify a property or create a new effect. These can be hidden discoveries.                                       |

### Example: Scythe synergy

- **Dark modification:** The Scythe deals increased damage, but attacks consume some health.
- **Green-blood modification:** Successful hits restore health.
- **Secret synergy:** The two effects create a risk-and-reward loop: missed attacks still cost health, while successful
  hits help sustain the player.

Exact values and whether the effect converts or independently heals are open balance details.

## 6.8 Hidden efficiencies and synergy rules

- Weapons may have separate internal efficiency values for lifesteal, organic buildup, status effects and
  stagger-related modifications.
- Rapid multi-hit weapons should not automatically dominate healing effects.
- Use per-hit efficiency, diminishing returns, an internal recovery limit or a short effect cooldown where necessary.
- Communicate outcomes clearly through consistent feedback, animation and upgrade descriptions, even if exact
  coefficients remain hidden.
- Secret synergies should be specific to combinations. Green blood does not inherently cancel darkness; a particular
  pair of modifications may compensate for a particular drawback.

---

# 7. The player, shell and core progression

## 7.1 Core and shell are distinct

The shell is the physical body surrounding the core. It contains mechanical parts, modification slots, gadgets, movement
systems and protective structures. The core is the player's soul-bearing inner object and the sealed container of dark
energy. The core is never replaced.

| System                   | Purpose                                                                              | Upgrade location                                                                                          |
|--------------------------|--------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------|
| Shell                    | Physical capacity, body slots and room for installed modifications/gadgets.          | Ancient Forges, using Pure Steel and potentially recovered components.                                    |
| Core — ordinary upgrades | Permanent health, energy, capacity, structural integrity and stability improvements. | Forges, using appropriate core components and resources.                                                  |
| Core — story state       | Condition and special properties of the player's unique core.                        | Major story events and quests, including core repair, Verdant Heart progression and advanced containment. |

Forges therefore serve three related but distinct upgrade functions: reinforcing the shell, improving weapons and
enhancing the player's existing core. Core upgrades are not boss drops and should not be locked behind a specific boss
encounter. A boss may restore a Forge, open a route to one or provide optional materials, but the core-enhancement
system itself belongs to the Forge network.

## 7.2 Core capacity and stability

The player's core has unusually high capacity and compatibility, but capacity and stability are distinct:

- **Capacity** is how much dark energy the core can contain.
- **Stability** is how safely the core can manage that energy and resist external dark-energy pressure.

The player begins with unusual capacity but is not automatically prepared for every region. Before entering the Depths,
the player must obtain an upgrade that allows the core to withstand the dark-energy pressure there.

**Abyssal Stabilisation** is a working name for this enhancement. The important progression decision is that the player
obtains and applies core upgrades at a Forge. Abyssal Stabilisation is not the reward for defeating Voltrix or any other
specific boss. Its exact resource cost, Forge requirements and implementation remain OPEN.

## 7.3 Story-defined core states

| State                      | Narrative role                                                                          | Potential gameplay significance                                                                               |
|----------------------------|-----------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------------------------|
| Dormant / limited core     | Initial state after long dormancy.                                                      | Baseline core functionality.                                                                                  |
| Fractured / corrupted core | Cracks appear and dark energy begins to leak or destabilise the core.                   | Visible story crisis; may temporarily affect core functions.                                                  |
| Restored core              | A quest repairs and stabilises the core. The same core remains; it is not replaced.     | Enables further progression and advanced resonance abilities.                                                 |
| Verdant Heart              | A controlled relationship with green-blood energy achieved through the plant storyline. | Required for Ending 3 and the Eva ending; exact capabilities and acquisition sequence remain to be finalised. |
| Advanced containment state | The player's core contains or stabilises a very large amount of World Heart power.      | Forms the basis of Ending 3 or the advanced Eva route, depending on the final ending logic.                   |

**Core rule:** The player's core is never replaced. Its condition, stability and relationship with dark energy and
green-blood energy evolve.

## 7.4 Normal core upgrades: health and energy

Separate from story-defined core states, the player can discover core components or upgrade materials in ancient ruins
and core-related facilities, then bring them to a Forge to enhance the existing core.

A working proposal is to use one shared pool of Core Resonance fragments or another core resource, then let the player
choose whether to invest in Vitality (maximum health) or Energy Capacity. Individual caps, exact costs and possible
reallocation at a Core Sanctum remain open. The Forge is the application point for core upgrades.

## 7.5 Shell capacity and body slots

Upgrades are installed into specific parts of the body and consume shell capacity points. The player has a maximum
capacity. Ancient Forges, hidden throughout the world and unlocked through exploration, quests or boss outcomes, use
Pure Steel to reinforce the shell and increase available capacity.

| Body region    | Possible upgrade themes                                                                          |
|----------------|--------------------------------------------------------------------------------------------------|
| Head           | Scanning, detection, targeting, Combat Archive analysis and stagger-meter visibility.            |
| Arms           | Weapon interactions, parry-related effects, attack modifiers and combat gadgets.                 |
| Torso          | Defence, health-related modifications, energy interfaces and corruption-related parts.           |
| Legs           | Movement, dash, aerial control, speed and traversal modifications.                               |
| Core interface | Energy handling, special systems and core-linked equipment; exact slot structure to be designed. |

Installable modifications and tools are removable and can be rearranged at Repair Stations. There are no intended
unrecoverable ordinary upgrades. Permanent unlocks include movement abilities, story unlocks and deliberate system
integrations such as permanently integrating map functionality into the shell.

---

# 8. Weapons, techniques and mastery

The player equips one weapon at a time. Weapons have distinct attack styles, damage profiles, special abilities and
potential interactions with modifications. Weapons can be changed at Repair Stations. The aim is to make each weapon a
different way to play, not a straight upgrade over the previous one.

## 8.1 Current weapon roster

The player equips one weapon at a time. Weapons have distinct attack styles, damage profiles, special abilities and
potential interactions with modifications. Weapons can be changed at Repair Stations. The aim is to make each weapon a
different way to play, not a straight upgrade over the previous one.

| Weapon       | Core identity                                                                                             | Illustrative combat role                                                                 | Boss / source direction                                                 |
|--------------|-----------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------|-------------------------------------------------------------------------|
| Energy Sword | Balanced standard weapon with energy slashes.                                                             | Reliable baseline, flexible combos and counterplay.                                      | Starting / early weapon; exact source OPEN.                             |
| Scythe       | Medium-fast weapon with a long curved reach.                                                              | Sweeping control, reach and possible lifesteal/darkness synergies.                       | The Reaper.                                                             |
| Hammer       | Slow, powerful weapon that creates shockwaves.                                                            | High impact, armour breaking and strong stagger/interrupt potential.                     | Bastion, the Iron Warden.                                               |
| Whip-sword   | Sword that can split or extend into a whip.                                                               | Adaptable range, pulling or controlling enemies and optional environmental interactions. | Source OPEN.                                                            |
| Axe          | Powerful sweeping weapon.                                                                                 | Heavy hits, armour damage and committed attacks.                                         | Source OPEN.                                                            |
| Storm Blades | Twin daggers with rapid attacks and a special circular attack that can provide temporary invulnerability. | Speed, combo routes, mobility and multi-hit interactions.                                | Zephyr and Squall, the Stormwatch Duet.                                 |
| Spear        | Precise weapon with long reach and narrow attack coverage.                                                | Spacing, accurate thrusts and punishing exposed targets.                                 | Nythra, the Venom Coil, is a proposed source; reward link remains OPEN. |

The Spear's identity should be precision and range rather than simply being a stronger version of the Scythe or
Whip-sword.

Possible distinction:

- Scythe: sweeping attacks, broad arcs, reach and crowd control.
- Whip-sword: flexible range, enemy manipulation and versatile attacks.
- Spear: narrow thrusts, controlled spacing and precise weak-point punishment.

## 8.2 Weapon progression layers

| Layer                       | What it provides                                               | Possible source                                                  |
|-----------------------------|----------------------------------------------------------------|------------------------------------------------------------------|
| Techniques                  | New moves, combos, follow-ups or special attacks.              | Teachers, guardians, memories, NPC quests and secret challenges. |
| Weapon-specific discoveries | Unique abilities or special modifications for one weapon.      | Special locations, hidden weapon shrines, ruins and exploration. |
| Weapon modifications        | Passive effects and changes to how the weapon applies effects. | Loot, shops, quests, bosses and components.                      |
| Weapon capacity             | More room for installed weapon modifications.                  | Weapon Forges, Pure Steel and specific components.               |
| Specialisation paths        | Alternative versions of a weapon's overall playstyle.          | Unlockable paths, switchable at Repair Stations.                 |
| Mastery                     | Recognition of skilled use and combat accomplishments.         | Combat Archive statistics and weapon-specific challenges.        |

No direct crafting system is currently planned. Weapon improvement may use Pure Steel and weapon-specific resources at
Forges, while component collection can support NPC quests. The exact material/currency model is not final.

## 8.3 Specialisation paths and technique loadouts

Weapons may have their own modification capacity, separate from the shell's capacity. The player installs weapon
upgrades into limited slots or capacity. Weapons can also have separate paths that change their playstyle and can be
switched at a Repair Station.

Illustrative branches:

- Hammer: armour breaking and interrupts, or shockwaves and crowd control.
- Scythe: reach/control, or wide multi-target attacks.
- Spear: long-range precision and weak-point punishment, or faster multi-thrust pressure.

Techniques may be permanently learned but limited to a small equipped selection. The exact relationship between
permanent unlocks, technique slots and weapon branches remains OPEN. A late-game ability to mix and match special moves
across weapons remains a possible endgame reward.

## 8.4 Weapon mastery and Combat Archive records

The Combat Archive should track weapon-specific statistics, including kills, hits, damage, special attacks, enemy
interrupts, successful parries and dodges, aerial attacks and boss defeats.

Mastery should reward meaningful skill rather than repetitive grinding. Possible challenges include interrupting a set
number of attacks, defeating armoured enemies with a weapon, landing a multi-target special, or completing a combat
feat. Rewards could include techniques, cosmetic details, records or optional modifications.

---

# 9. Combat system

Combat is precise and skill-dominant. The player reads enemy attacks, chooses an appropriate response and punishes
recovery windows. Builds affect comfort, options and weapon behaviour, but should not determine whether an encounter is
beatable.

## 9.1 Core defensive and offensive interactions

| Interaction            | Function                                                                                      | Current direction                                                                                                                                                                |
|------------------------|-----------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Dodge                  | Avoid attacks and reposition.                                                                 | Baseline defensive option; invulnerability and recovery rules need tuning.                                                                                                       |
| Parry                  | Deflect a parryable attack using a dedicated button.                                          | Unlocked as a permanent ability, like a movement ability. It complements dodging and is never the only intended response. Costs Combat Resonance; a perfect parry restores some. |
| Interrupt              | Attack during a vulnerable enemy wind-up or charge to stop or stagger it.                     | Weapon and timing can affect effectiveness.                                                                                                                                      |
| Projectile interaction | Use a basic attack with precise timing to destroy or potentially deflect certain projectiles. | Projectile properties should be readable.                                                                                                                                        |
| Stagger                | Build hidden posture/stagger pressure until an enemy becomes vulnerable.                      | Meter is hidden by default; an equippable analyser upgrade can reveal it.                                                                                                        |
| Aerial attacks         | Attack while airborne; some attacks can stall the player in the air or extend combos.         | Weapon-specific air routes may differ.                                                                                                                                           |
| Punish window          | Exploit an enemy's recovery, stagger or interrupted state.                                    | A key reward for reading and executing correctly.                                                                                                                                |

## 9.2 Parry and dodge relationship

Parrying is a permanent unlock, not a removable equipment modification. It is an additional defensive and offensive
option rather than a replacement for dodging.

- Dodging remains a valid response to attacks.
- Parrying is useful when the player wants to take a risk and create a punish opportunity.
- Perfect parries restore Combat Resonance.
- An attack should not require a parry unless the player has made a mistake or chosen to accept the risk; ordinary
  encounter design must preserve alternatives such as dodging or repositioning.
- Exact parry cost, timing windows and resource behaviour remain subject to testing.

## 9.3 Enemy telegraphs and readability

- Enemies should communicate intent through animation, sound and visual effects. A player should understand why an
  attack landed or why a counter failed.
- Not every attack must be parryable or interruptible. Some attacks should require dodging, leaving an area or
  repositioning.
- Attacks can carry properties such as parryable, interruptible, unblockable, projectile, area attack or delayed attack.
- The Combat Analyser can reveal numerical stagger information and potentially additional details such as weak points or
  interruptible attacks, but baseline visual feedback must remain adequate without it.

## 9.4 Energy and Combat Resonance

Two separate resources are intended:

| Resource         | Purpose                                                                                                        |
|------------------|----------------------------------------------------------------------------------------------------------------|
| Core Energy      | Used for healing and selected utilities or active abilities.                                                   |
| Combat Resonance | Used for parrying and weapon-special or other combat abilities. Perfect parries restore some Combat Resonance. |

Combat Resonance replaces the earlier working label of weapon-special charge. Exact generation rates and costs remain
open. It may be generated through combat actions such as attacks, perfect dodges and parries, with weapon-specific
modifiers.

Healing uses Core Energy and should have a meaningful commitment or vulnerability window. Exact animation length,
amount, recharge and interruption rules remain to be tested.

## 9.5 Posture and boss encounters

Enemy stagger is tracked internally and normally hidden. The Combat Analyser upgrade reveals the meter. Successful
attacks, heavy attacks, perfect defensive actions, interrupts and weapon-specific abilities can contribute. Bosses may
have bespoke stagger windows or phase-specific vulnerabilities.

---

# 10. Movement and exploration abilities

|   Order | Ability                                    | Function                                                                                 | Source / notes                                                                                                                                                 |
|--------:|--------------------------------------------|------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Opening | Basic movement                             | Walk, jump, attack and interact.                                                         | Starting kit; evasion initially relies on positioning.                                                                                                         |
|       1 | Sprint + Dash                              | Faster sustained ground movement and a short directional burst.                          | Restored after the Broken Factory cargo-hauler encounter. The Elder in the Freight Outskirts village helps install the salvaged component at a Repair Station. |
|       2 | Parry                                      | Timed defensive action using Combat Resonance.                                           | Permanent combat ability taught through the combat-calibration chamber in Lower Sacred Ascents.                                                                |
|       3 | Wall Climb                                 | Cling to and climb suitable vertical surfaces.                                           | Skein crafts and installs mechanical spider legs during the first Loomworks visit.                                                                             |
|       4 | Basic flippers                             | Swim and explore shallow submerged areas.                                                | Upper East Archive.                                                                                                                                            |
|       5 | Improved swim gear                         | Improve underwater movement and dash control.                                            | After Filtration Works is restored.                                                                                                                            |
|       6 | Pressure-diving gear                       | Withstand deep-water pressure and reach deep sections.                                   | Nacre, Sunken Archives, after verifying the water is safe.                                                                                                     |
|       7 | Grapple                                    | Pull the player towards anchors, objects, walls and eligible enemies.                    | Latch, Vault. Must be acquired before the second Loomworks visit.                                                                                              |
|       8 | Anchor Joints / Retrieval Winch refinement | Brace while retrieving heavy objects; pull eligible objects towards the player.          | Skein, during the second Loomworks storyline after the player returns with Grapple and the conflict is resolved.                                               |
|       9 | Double Jump / wings                        | Reach higher platforms and elevated routes.                                              | Aeralis, Sky Aerie, Mountain Biome.                                                                                                                            |
|      10 | Glide                                      | Controlled horizontal travel and descent across long gaps.                               | Lumen, Greenhouse.                                                                                                                                             |
|      11 | Cinderjets                                 | Charged vertical propulsion.                                                             | Kiln, Foundry.                                                                                                                                                 |
|      12 | Anchorfall                                 | Downward propulsion impact that breaks designated floors and activates heavy mechanisms. | Later Cinderjet refinement; preferably a return reward rather than bundled with Cinderjets.                                                                    |

Weapons may assist with exploration but are never mandatory for critical progression. Movement abilities should combine
with one another rather than function only as keys to isolated doors.

## 10.1 Sprint and Dash

Sprint and Dash are restored together through the player's damaged locomotion system. Sprint provides faster sustained
ground movement; Dash is a short, powerful directional burst useful for evasion, gap crossing and traversal. Neither
should be available at the start of the Broken Factory. The cargo-hauler's salvageable actuator / stabilising component
is the source. The Elder in the Freight Outskirts village helps install it at a Repair Station. “Inertial Governor”
remains a possible component name, not locked terminology.

## 10.2 Wall-climbing assembly

Skein crafts an adapted mechanical climbing assembly for the player. These are specialised mechanical spider legs, not
Skein giving away or removing his own body parts. Wall Climb is granted after the first Skein encounter, before Grapple.
It must be possible to reach the lower Loomworks through accessible Underworks routes without Grapple.

## 10.3 Grapple, Retrieval Winch and Anchor Joints

The basic Grapple is quick and directional, with target assistance. It pulls the player towards valid anchors, objects
and eligible enemies; it is not a charged action. A later Retrieval Winch refinement adds the inverse interaction:
pulling eligible objects towards the player.

- Grapple input pulls the player towards a target.
- Retrieval input pulls an eligible object towards the player.
- Light objects can be retrieved while airborne or grounded.
- Heavy objects require the player to be grounded and braced using Anchor Joints.
- Embedded mechanisms have extraction resistance distinct from object weight.
- Target feedback should identify anchors, light objects, heavy objects and embedded mechanisms.

Anchor Joints are retractable ground spikes / stabilisers that brace the player during heavy retrieval. They are
separate from Wall Climb hardware and the Anchorfall mechanism. Skein installs or develops this refinement during the
second Loomworks visit, after the player has acquired Grapple and helped resolve the Loomling–Viridan conflict.

## 10.4 Underwater equipment

The player is a robot, so an oxygen meter is unnecessary. Challenge comes from pressure, currents, hazards and
restricted manoeuvrability. Basic flippers permit shallow swimming; improved swim gear improves movement and dash
capability; pressure-diving gear opens deep and high-pressure regions. Dash should be shorter or less effective
underwater until the appropriate swim upgrade is acquired.

## 10.5 Double Jump, Glide, Cinderjets and Anchorfall

- **Double Jump:** associated with Aeralis and wing-like movement hardware; adds vertical reach.
- **Glide:** associated with Lumen; adds controlled horizontal travel and long-gap traversal. It is not assumed to
  consume energy.
- **Cinderjets:** charged upward rocket propulsion from Kiln.
- **Anchorfall:** later airborne Cinderjet upgrade. The player's legs fold into a reinforced anchor-like configuration
  and use downward propulsion. Impact strength depends on downward velocity / height. Sufficient impact breaks
  designated floors, activates heavy pressure plates or dislodges objects. Its hardware is distinct from Anchor Joints.

## 10.6 Parry

Parry is a permanent combat ability, not a weapon or movement upgrade. The preferred acquisition is a combat-calibration
chamber in Lower Sacred Ascents. Do not assign Tarn or the Elder as the teacher without an explicit decision. Parry and
weapon Ultimates use the shared Combat Resonance resource described in Section 9.

# 11. Upgrades, equipment and economy

## 11.1 Upgrade categories

| Category                   | Purpose                                                      | Examples                                                                     |
|----------------------------|--------------------------------------------------------------|------------------------------------------------------------------------------|
| Body / shell modifications | Change basic statistics or specific body functions.          | Speed, health, defence, detection and attack-related components.             |
| Gadgets / tools            | Add utility or special functions and consume shell capacity. | Map functions, scanners, special movement interactions and combat tools.     |
| Dark modifications         | High-risk power and unstable effects.                        | Overclock, Corrupted Heart and weapon-specific damage effects.               |
| Green-blood modifications  | Organic and adaptive effects.                                | Regeneration, thorns, spores, roots, seeds and organic protection.           |
| Weapon modifications       | Alter an individual weapon.                                  | Damage, recovery, effect efficiency, stagger, special charge and techniques. |
| Permanent progression      | Cannot be unequipped.                                        | Movement abilities, story unlocks, parry and integrated map functionality.   |

## 11.2 Example upgrades already named

| Upgrade              | Current concept                                                                                                                                                                                           |
|----------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Overclock            | Increased damage output with increased damage taken.                                                                                                                                                      |
| Corrupted Heart      | Sets health to 1 while greatly increasing damage; has a secret combination with Overclock.                                                                                                                |
| Quill                | Allows new areas to be revealed on the map in real time.                                                                                                                                                  |
| Geolocator           | Allows the player to open the map and see their location.                                                                                                                                                 |
| Mapmaker integration | Provides a mini-map or on-screen map function.                                                                                                                                                            |
| Heart                | A critical upgrade; removing it would kill the player. Its deeper significance is tied to later secrets. Clarify whether this refers to the core or a distinct installed component before implementation. |
| Combat Analyser      | An equipable tool/modification that reveals enemy stagger information; possible expanded analysis features are optional.                                                                                  |
| Core stabilisation   | A Forge-applied upgrade needed to withstand the dark-energy pressure of the Depths. Working name: Abyssal Stabilisation. It is not locked behind the Powerplant boss.                                     |

## 11.3 Acquisition channels

- Exploration: hidden equipment, broken robots, abandoned laboratories, secret rooms and special locations.
- Shops: purchase upgrades, gadgets and supplies using scrap.
- NPC quests: earn specialised upgrades, access, equipment or unique information.
- Bosses: obtain weapons, tools, movement abilities, modifications, memories or access to new areas.
- Sanctums and plant shrines: discover unusual darkness- or green-blood-related modifications without revealing their
  full origin too early.
- Forges: spend Pure Steel and relevant components to reinforce the shell, improve weapons and enhance the player's
  existing core. Core upgrades, including the upgrade needed to withstand the Depths, are Forge services rather than
  boss drops.

No direct crafting system is currently planned. Collecting specific components may still be required for NPC quests or
facility repairs.

## 11.4 Currency and resources

| Resource                   | Primary use                                                                | Status                                           |
|----------------------------|----------------------------------------------------------------------------|--------------------------------------------------|
| Scrap                      | General shop purchases and other basic transactions.                       | ESTABLISHED                                      |
| Pure Steel                 | Shell reinforcement at Forges; also part of weapon upgrade material plans. | ESTABLISHED concept; exact weapon costs OPEN     |
| Weapon-specific components | Weapon improvement or special quest requirements.                          | Present in original concept; detailed model OPEN |
| Quest items / specimens    | NPC tasks, research, collection and progression.                           | ESTABLISHED                                      |
| Core upgrade resource      | Permanent health, energy, capacity or stability upgrades.                  | Resource name and model OPEN                     |

## 11.5 Scrap bank

A bank is being considered, most naturally as part of the expandable metro cart. Banked scrap would be protected from
the death penalty, while carried scrap remains at risk. The simplest model is a no-fee deposit/withdraw service with no
interest or investment system; whether this is final remains OPEN.

---

# 12. Enemies, bosses and changing world states

## 12.1 Enemy families

| Enemy family                     | Combat purpose                                                                                               |
|----------------------------------|--------------------------------------------------------------------------------------------------------------|
| Basic                            | Teach core timing, movement and attack recognition.                                                          |
| Armoured                         | Encourage heavy attacks, specific timing or posture pressure.                                                |
| Agile                            | Test tracking, reactions and positioning.                                                                    |
| Ranged                           | Encourage approach, projectile interaction and movement.                                                     |
| Elite                            | Combine mechanics and demand stronger execution.                                                             |
| Corrupted variants               | Revisit familiar enemies with new behaviours or stronger attacks.                                            |
| Green-blood / overgrown variants | Use organic attacks, seeds, spores, roots or regeneration.                                                   |
| Depths entities                  | Behave in alien, void-like ways; their attack language should feel distinct from ordinary robots and plants. |
| Unique enemies / mini-bosses     | Introduce one-off mechanics tied to a region or story.                                                       |

## 12.2 Known bosses and guardians

Names and encounter roles below reflect the current naming pass. “Working direction” and “open” indicate that
implementation or details remain provisional.

| Boss / encounter                                               | Location                                  | Encounter identity                                                                                                                                                                                                                                                           | Reward / consequence                                                                                                                                 | Status                                                                            |
|----------------------------------------------------------------|-------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------|
| **Cargo-hauler**                                               | Broken Factory                            | Large, slow, rusted and overgrown cargo robot blocking the route to the elevator.                                                                                                                                                                                            | Salvageable locomotion component; enables Sprint + Dash after the Elder installs it.                                                                 | ESTABLISHED DIRECTION                                                             |
| **Skein, the Hollow Weaver**                                   | Loomworks                                 | Engineer-like mechanical spider; first encounter treats the player as a threat.                                                                                                                                                                                              | Mechanical spider legs / Wall Climb on first visit. Later helps install Anchor Joints and Retrieval Winch refinement after the conflict is resolved. |                                                                                   |
| **Latch, the Vault Warden**                                    | Vault                                     | Ancient retrieval and security automaton using chains and winches to manipulate storage objects and arena structures.                                                                                                                                                        | Grapple: pulls player towards valid enemies, objects, anchors or walls.                                                                              | WORKING DIRECTION; role and reward agreed                                         |
| **Aeralis, the Stormwing**                                     | Sky Aerie, Mountain Biome                 | Giant eagle-like guardian using wind, dives and aerial attacks.                                                                                                                                                                                                              | Wings / Double Jump.                                                                                                                                 | WORKING DIRECTION; main mountain guardian                                         |
| **Zephyr and Squall, the Stormwatch Duet**                     | Stormwatch Observatory, Rime Peaks summit | Optional paired electric automatons. Zephyr specialises in close-range blade attacks; Squall in ranged electrical attacks. They coordinate readable synchronized combinations, including Storm Circuit.                                                                      | Storm Blades. Optional encounter; summit destination and reward.                                                                                     | WORKING DIRECTION; replaces “Stormbound Pair” and Twin Leaves Storm Blades reward |
| **Lumen, the Dawnbound Seraph, the Unbound Bloom (2nd phase)** | Greenhouse                                | Angelic figure using light-based attacks; A two phase boss fight, when Lumen is defeated and their heatlhbar reaches 0, roots begin to sprout out of their shell and their healthbar starts to rise again, now using plant like attacks combined with their orginal attacks. | Glide.                                                                                                                                               | WORKING DIRECTION; new title avoids “Hollow”; Greenhouse placement adopted        |
| **Ilyra, Queen of the Verdant Court**                          | Overgrown                                 | Protector and leader of the largest plant society. Initially hostile or distrustful; trust may be earned. Also known as the Briar Queen.                                                                                                                                     | Plant faction and quest progression. Verdant Heart is created through the later plant questline, not dropped as a simple boss reward.                | WORKING DIRECTION                                                                 |
| **Nythra, the Venom Coil**                                     | OPEN                                      | Robotic serpent guardian with poisonous attacks.                                                                                                                                                                                                                             | Spear is proposed, not confirmed.                                                                                                                    | Name preferred; reward OPEN                                                       |
| **Bastion, the Iron Warden**                                   | Foundry                                   | Large robot guardian wielding a massive weapon and using slow, powerful attacks.                                                                                                                                                                                             | Hammer, revealed from the enormous outer hammer.                                                                                                     | WORKING DIRECTION; reward agreed                                                  |
| **Kiln, the Ember Colossus**                                   | Foundry                                   | Massive furnace-like construct using molten metal, heat, pressure and explosive bursts; arena may change as it overheats.                                                                                                                                                    | Charged Rocket Boots / Cinderjets.                                                                                                                   | WORKING DIRECTION                                                                 |
| **Voltrix, the Blackout Engine**                               | Deep Powerplant                           | Malfunctioning power regulator using electrical discharges, magnetic fields and unstable energy surges.                                                                                                                                                                      | Restores Power Relay and power-dependent infrastructure; does not award or gate Abyssal Stabilisation.                                               | PROPOSED                                                                          |
| **Nacre, the Drowned Curator**                                 | Sunken Archives                           | Submerged archival guardian with mechanical tentacles, currents and whirlpools.                                                                                                                                                                                              | Pressure-diving equipment after verifying restored water quality.                                                                                    | PROPOSED; water-story role preferred                                              |
| **Greenhouse guardian**                                        | Greenhouse                                | Encounter concept remains to be designed; earlier placeholder name Myr is not adopted.                                                                                                                                                                                       | No movement ability or reward selected.                                                                                                              | OPEN                                                                              |
| **The Quiet Maw**                                              | The Depths                                | Void-like entity whose presence distorts or erases parts of the arena; alien rather than a conventional villain.                                                                                                                                                             | Dark Resonance is proposed, connecting to advanced Combat Archive boss rematches.                                                                    | Strong concept; details OPEN                                                      |
| **Veyr, the Edge; Ordan, the Ward; Axiom, the Unified Form**   | Crucible                                  | Two-construct combat trial; Veyr is offensive / sword-focused, Ordan defensive / shield-focused; they fuse into Axiom.                                                                                                                                                       | Technique Weaving is proposed.                                                                                                                       | Encounter structure agreed; names/reward provisional                              |
| **The Reaper**                                                 | Late-game encounter                       | Robot whose original purpose was to destroy ancients and robots believed responsible for evil; increasingly conflicted as its binding weakens.                                                                                                                               | Scythe; entrusts the player with responsibility for the world's fate.                                                                                | ESTABLISHED STORY DIRECTION                                                       |
| **The Wayfinder**                                              | Major story confrontation; location OPEN  | One of the earliest robots; researched the world, knew the Scientist, found and freed the player after the Collapse, removed their purpose-binding and hid them.                                                                                                             | No conventional weapon or movement reward decided.                                                                                                   | Character established; confrontation details OPEN                                 |
| **Eva**                                                        | Prisons / World Heart story               | Being from the Depths. After bindings are released, she flees towards the World Heart, absorbs its energy and eventually confronts the player.                                                                                                                               | After defeat, she is sealed inside the player's core; central to Eva ending.                                                                         | ESTABLISHED STORY DIRECTION                                                       |

Nivis, the Stillwarden and the Rime Circuit are removed from the current planned roster. They may remain archived as
unused concepts, but should not appear as active planned content unless reintroduced deliberately.

## 12.3 Highlighted boss encounter designs

### Latch, the Vault Warden

Latch is an ancient retrieval and security automaton designed to move and secure enormous objects within the Vault. Its
chains and winches manipulate relic containers, storage racks, walls and other massive structures. The fight should make
the Vault itself part of the encounter.

**Arena manipulation:**

- Pulls massive wall sections towards itself, shrinking or changing the available fighting space.
- Pushes walls back, reopening lanes or creating new openings.
- Drags large storage blocks across the arena to create moving obstacles.
- Uses chains to suspend, reposition and swing heavy objects.

**Environmental attacks:**

- Pulls items or storage containers from overhead racks and drops them onto the player.
- Retrieves objects from ceiling-mounted storage and hurls or releases them into the arena.
- Swings large objects across the arena like improvised wrecking balls.

**Direct attacks:**

- Throws chains across the arena or uses them as enormous whips.
- Attempts to pull the player towards itself.
- Tries to pin the player between moving objects or walls.

**Readability:** Chain anchors should visibly activate and chains should tighten before a wall or large object moves.
Suspended objects should shake or otherwise telegraph a drop before falling. The encounter should demonstrate Grapple's
potential without requiring the player to already possess it.

### Zephyr and Squall, the Stormwatch Duet

Zephyr and Squall are ancient combat automatons designed to fight together. Zephyr focuses on close-range blade attacks
and mobility; Squall focuses on ranged electrical attacks. Their combat language is electricity, coordination and
complementary ranges.

Their attacks should be deliberately limited: they should not both unleash unrestricted full attack sequences at the
same time. One takes the active offensive role while the other supports or prepares a complementary action. Their
strongest attacks are synchronized combinations with clear telegraphs and readable responses.

**Storm Circuit:** The pair position themselves around the player and connect their weapons with electricity, forming a
circular electrical field. They then perform a synchronized spinning assault, creating a rapidly closing circle of
blades and lightning. This mirrors the Storm Blades' special circular attack. The exact health-pool implementation
remains OPEN; the coordinated attack cadence is the defining feature.

### Kiln, the Ember Colossus

Kiln is a massive manufacturing construct, essentially a mobile furnace. Its body combines industrial mechanisms,
compressed heat and molten metal. The arena may change as Kiln overheats, with sections becoming temporarily dangerous
or inaccessible.

**Reward — charged Rocket Boots:** The Launch ability is represented by rocket-powered boots integrated into the
player's shell. The player activates the boots and begins charging; heat and pressure build with visual and audio
feedback. Once sufficiently charged, the player releases the stored energy and is propelled vertically. The charge-up is
essential: this is not a generic instant vertical jump. **Cinderjets** is a proposed ability name.

### The Crucible: Veyr, Ordan and Axiom

The Crucible's ultimate combat trial is a two-construct encounter followed by a fusion phase. Veyr, the Edge, is the
sword-focused offensive construct; Ordan, the Ward, is the shield-focused defensive construct. They cooperate: Ordan
blocks or restricts the player's options, creating openings for Veyr to attack.

After the two constructs are defeated, their systems initiate a final protocol. Their bodies disassemble and reconnect,
merging into Axiom, the Unified Form. Axiom carries both sword and shield and introduces new combinations rather than
simply repeating the first phase with both weapons attached to one body. Its attacks should test dodge, parry, interrupt
and punish-window mastery.

**Proposed reward — Technique Weaving:** Allows the player to equip a special technique from another weapon, such as a
Hammer shockwave technique while using the Energy Sword. The encounter structure is agreed as a design direction; names
and reward remain provisional.

### The Quiet Maw

The Quiet Maw is a void-like entity from the Depths. It has no ordinary personality, human-like motive or desire to
conquer. It is an expression of the nature of the Depths: the spread of nothingness. Avoid a conventional humanoid
monster design; consider a shifting mass of darkness, with parts of the arena distorting or disappearing as it attacks.

**Proposed reward — Dark Resonance:** The player learns to manipulate dark energy from the Depths and challenge Dark
Resonance versions of previously defeated bosses. The concept is strongly liked; its exact reward implementation remains
OPEN.

## 12.4 Boss rewards and consequences

Bosses can give weapons, tools, upgrades, movement abilities, progression items, memories or access to new locations.
Some rewards may require a follow-up quest or collecting parts. Boss defeats should also be able to change the
associated biome, enemy behaviour and NPCs.

Some guardians may be protecting systems that keep other dangers contained, so their defeat can have mixed consequences.
Optional corrupted boss versions and special refights are part of the concept.

**Reward-design principle:** A boss should demonstrate the defining quality of its reward before the player receives it.
Latch manipulates the Vault with chains before granting Grapple; Zephyr and Squall demonstrate synchronised electrical
blade combat before granting the Storm Blades; Kiln uses heat and pressure before granting charged Rocket Boots; Skein
climbs and clings using mechanical legs before granting wall climbing; Aeralis uses powerful wings before granting the
double jump.

Not every boss needs to award a new ability or weapon. Restoring infrastructure, changing faction relationships and
revealing the player's past can be equally meaningful rewards.

## 12.5 Combat Archive boss rematches

After defeating a boss, the player can add the encounter to the Combat Archive and challenge it again. The Archive
stores encounter statistics, including:

- total attempts;
- victories and defeats;
- best completion time;
- damage received;
- weapon and loadout used;
- successful parries, interrupts and other combat actions.

The exact statistics and rewards remain OPEN. Rematches can support practice, weapon mastery and optional challenges.

## 12.6 Dark Resonance boss encounters

The player can eventually learn to harness dark energy from the Depths to challenge corrupted or dark-resonance versions
of defeated bosses. These versions should be more challenging and may gain new moves, phases or altered mechanics.

After a Dark Resonance boss is defeated, that version is also added to the Combat Archive for future challenges. It is
separate from the ordinary boss record.

Example: the Stormwatch Duet could gain an altered Dark Resonance version, extending the fight and changing its
synchronised attack patterns. Or even adding a third clone/shaddow to expand the fight, keeping in mind the fights
design and purpose.

The exact source and presentation of Dark Resonance recreations remain OPEN, but the system should be consistent with
the world’s dark-energy rules.

The Combat Archive will display the Dark Resonance stats separate from the normal boss encounters.

## 12.7 Eva as a personalised encounter

Eva is a possible final boss in the advanced story route. During the journey she has observed the player's weapons,
techniques and the abilities of guardians the player has defeated. Her fight can draw on the player's combat history and
selected boss abilities.

Rather than adapting continuously in response to every action during the fight, Eva should switch between weapon forms
and techniques during the encounter. Her selection can draw from the player's weapon-use history, Combat Archive records
and defeated-boss records. She copies and interprets abilities; she does not steal or disable the player's abilities.

| Information source        | Possible material for Eva's moveset                                               |
|---------------------------|-----------------------------------------------------------------------------------|
| Player weapon records     | Frequently used weapons, combos, special attacks and learned techniques.          |
| Player combat records     | Aerial attacks, parries, dodges, interruptions and other repeatedly used actions. |
| Defeated guardian records | Signature attacks or weapon-like abilities from bosses the player has defeated.   |

Eva should use a curated, readable selection rather than every recorded action at once. Players who skip optional bosses
should still receive a complete fight, with Eva using her own abilities or other available techniques.

The Combat Archive will only display Eva (and her stats) after the first boss encounter.

---

# 13. NPCs and factions

NPC relationships should be affected primarily by player choices, quests and story events, not by the player's currently
equipped modifications. Particular items or weapons may trigger optional special dialogue. Defeating bosses can alter
NPC behaviour, services and availability.

## 13.1 NPC and character concepts

The following is the current preferred naming pass. Treat the names as working names unless a character's identity is
already established in the story.

| NPC / character                     | Preferred name / how to refer to them | Role and current story idea                                                                                                                                                                                                                                  |
|-------------------------------------|---------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Robot who has forgotten its purpose | **Morrow**                            | Quest helps the character discover or choose a new purpose. The character may choose the name as part of this journey.                                                                                                                                       |
| Artifact collector                  | **Vellum**                            | Buys ancient relics and explains lore about collected objects.                                                                                                                                                                                               |
| Broken shopkeeper                   | **Clink**                             | Found damaged; a Cog Heart must be recovered and installed to establish a shop in a village.                                                                                                                                                                 |
| Robot plant scientist               | **Dr. Mosswick**                      | Researches plants and plant-related technology; accepts specimens and can provide organic upgrades. May be overtaken by plants later. The potted plant gag is a recurring comic detail.                                                                      |
| Corruption scientist                | **Dr. Sable**                         | Researches darkness/corruption and requests corrupted parts. Later becomes close to corruption and needs the player's help to recover.                                                                                                                       |
| Mapmaker                            | **Meridian** (travelling alias)       | Sells maps and hides their identity; may have a quest and optional boss reveal. Meridian may not be the character's original name.                                                                                                                           |
| Explorer                            | **Rook**                              | Travels through parts of the world with the player, provides arrival information and is not expected to survive to the end.                                                                                                                                  |
| The cat                             | **Mote** (possible nickname only)     | Ordinary-looking black cat with mysterious dark magical abilities. Helps reveal secrets and appears unaffected by corruption. The explanation may remain understated.                                                                                        |
| Robot who blames the player         | **Cairn**                             | Initially fights the player, gradually changes their view and helps rescue the player late in the story.                                                                                                                                                     |
| The Mighty                          | **Bragg / Bragg the Mighty**          | Comic character who boasts about great power but is weak; has one easily won fight.                                                                                                                                                                          |
| The Elder                           | **Tarn**                              | Old warrior guarding the first village. Challenges the player but visibly deteriorates and asks for mercy to protect the village; later quest can repair them partly.                                                                                        |
| The Lady                            | **Lady Aveline**                      | Powerful robot in a dress, known through stories and rumours. Details remain OPEN.                                                                                                                                                                           |
| Plant shopkeeper                    | **Burl**                              | Runs a shop in a plant settlement.                                                                                                                                                                                                                           |
| Plant artisan / plant scientist     | **Yarrow**                            | Plant character who improves the player's robotic powers through plant-based upgrades; distinct from the robot plant scientist unless later merged.                                                                                                          |
| Aster, The Wayfinder                | **The Wayfinder**                     | One of the earliest robots; researched the world, knew the Scientist, found and freed the player after the collapse, and has a long history connected to Eva. **Aster** is a possible name found in an old record, but whether it is ever confirmed is OPEN. |
| The Reaper                          | **The Reaper**                        | Robot with an ancient purpose to destroy robots and ancients to restore peace. Its binding has weakened, and it becomes conflicted. Gives the Scythe to the player.                                                                                          |
| Eva / the voice                     | **Eva**                               | Presents herself as an internal assistant; communicates through the player's core while pursuing a separate, initially unclear purpose.                                                                                                                      |
| The Scientist                       | **The Scientist**                     | Keep the title until a major revelation, if a personal name is ever revealed.                                                                                                                                                                                |

### 13.1.1 Queen Ilyra — The Wanderer's name

During the protagonist's first meeting with Queen Ilyra in the Overgrown, she asks for their name.

Interaction:

- Ilyra politely asks the protagonist's name.
- The protagonist cannot provide one.
- Ilyra notices the hesitation and realises something is unusual.
- She understands that the protagonist has lost more than their memories: their identity has been removed.
- Her knowledge of ancient robot creation and core inscriptions allows her to recognise the significance of this
  absence.
- She doesn't immediately know who removed the protagonist's identity or why.

Illustrative dialogue:
Ilyra: "Tell me, little Wanderer. What is your name?"

(The protagonist remains silent.)

Ilyra: "You do not know?"

"Curious... Even your core carries no inscription?"

"A name is not a purpose, little one. Do not mistake the absence of one for the absence of the other."

## 13.2 Naming conventions and identity

Use different naming traditions to make the world feel culturally varied:

- Ordinary robots generally have short, memorable personal names, sometimes with a mechanical quality.
- Ancient constructs and major guardians can use a proper name followed by a functional or legendary epithet.
- Researchers can use a personal name and professional title.
- Plant peoples can use botanical or nature-inspired names without making every name an obvious plant reference.
- Mysterious characters can remain known by a title or alias when that is more evocative than a revealed name.
- Beings from the Depths can have simple, distinctive names or unsettling epithets.

Reserve elaborate titles for characters with meaningful reputations. Names can reinforce the themes of identity and
purpose: Morrow may choose their own name; Meridian may be an alias; the Wayfinder's original name may never be
confirmed; Mote may only be a nickname; and the Reaper can remain known by its title.

The player gains the title 'The Wanderer' from the village elder in the Freight outskirts village. Thenceforth they will
sometimes be called by that title. Depending on a characters behaviour, they might call the player by other names.
The player would be referenced as a "Stray", first referenced by the guardian of the broken factory since their name
could not be read, used mostly in a negative sense but depends on the character.

The players true title at the end of the game will be 'The Spark Unbound', referencing multiple aspects of the game. The
spark references the robots relegion/cores, while Unbound references the fact that the player was stripped of their name
and title. This is reserved for a final reveal in the post-game/credits.

The rumours about the player spread, some react differently then others, some examples are

- "So you're the Wanderer? You're smaller than I imagined!"
- NPCs who refuse to acknowledge the title and continue calling the protagonist a Stray or a nobody.
- Bragg refusing to believe the protagonist is responsible for the stories.

## 13.3 Relationship and dialogue rules

- Equipment should not generally alter NPC affinity or make characters like/dislike the player.
- Specific weapons, relics or modifications can trigger optional recognition dialogue.
- Player choices, completed quests, boss outcomes and world-state changes determine meaningful relationship changes.
- Some NPCs may die, become corrupted, relocate or disappear. Important consequences should be foreshadowed where
  possible.
- NPCs can travel using the metro and may visit or reside in the player's expandable metro cart.
- The train/metro cart can become a recurring social hub where NPCs interact with each other, not only with the player.
- The Wayfinder should have substantial knowledge but must not know everything. In particular, they initially do not
  know
  that Eva can communicate with the player's core.
- Make rumours spread about the player, using their multiple titles (depending on the character). Having multiple moods
  or characteristics, like not saying their title, expecting someone-else or something differently looking, etc.

### 13.3.1 Player name and title

The player gets called 'Stray' for the first time by the Broken Factory guardian, here is how such conversation could
go.

- UNREGISTERED UNIT DETECTED
- Identification scan initiated.
- Name/designation not found.
- Core inscription missing.
- Purpose-binding absent.
- The guardian calls the protagonist a Stray.

---

# 14. Player menu, map, memories and records

## 14.1 Menu organisation

| Menu section       | Contents                                                                                                                                         |
|--------------------|--------------------------------------------------------------------------------------------------------------------------------------------------|
| Equipment          | Current weapon, shell modifications, gadgets, body slots, capacity and loadout configuration.                                                    |
| Weapon records     | Weapon-specific statistics, techniques, mastery progress, weapon modifications and specialisation paths.                                         |
| Combat Archive     | Enemy and boss records, combat statistics, known abilities, boss history, standard rematches, Dark Resonance rematches and player combat habits. |
| Map                | Collected maps, current location, map upgrades and revealed routes.                                                                              |
| Quests             | Main objectives, NPC quests, hunts, collection tasks and progression requirements.                                                               |
| Memories / Archive | Recovered memories, ancient records, character memories and contradictory historical accounts.                                                   |
| Inventory          | Scrap, Pure Steel, quest items, specimens, relics and other resources.                                                                           |
| Transit            | Discovered metro stations, Major Anchors and available travel routes.                                                                            |
| Ending Records     | A record of completed endings and the discoveries or echoes carried forward between ending attempts. Working direction.                          |

## 14.2 Map progression and map slots

Map functions are intentionally part of build customisation. The player can use shell capacity to equip mapping tools,
creating a trade-off between a combat-focused build and an exploration-focused build. Getting lost, learning the
geography and choosing when to equip mapping tools are part of the intended Metroidvania experience.

| Map-related upgrade          | Function                                                                                                                                                              |
|------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Geolocator                   | Allows the player to open the map and see their current location.                                                                                                     |
| Quill                        | Reveals or updates newly discovered areas in real time.                                                                                                               |
| Mapmaker / mini-map function | Provides an on-screen map or mini-map.                                                                                                                                |
| Shell map integration        | A midgame NPC quest integrates map functionality into the shell permanently, freeing the capacity points previously used by the corresponding removable map upgrades. |

Maps are collected throughout the world. Some are sold or provided by the mapmaker; others are found or downloaded from
facilities. Some maps may be outdated because areas have changed or degraded, and may need to be updated.

The exact number of map slots, the capacity cost of each mapping tool and the timing of permanent shell integration
remain OPEN.

## 14.3 Memories

The player has lost their memories and original purpose. Memory fragments reveal:

- the player's past and creation;
- the civilisation before the collapse;
- interactions with characters who no longer exist;
- the creation of the first robots and the World Heart;
- the Scientist's work;
- events that contradict NPC explanations;
- the history of the Reaper and Wayfinder;
- the relationship between the ancient world and the Depths.

Bosses may provide memories that reveal their own history and purpose.

## 14.4 Memory Echoes — optional mechanic proposal

A possible expansion is to let the player's core resonate with ancient machines, locations and objects, revealing echoes
of the past. Some echoes would be narrative-only; others could temporarily reconstruct machinery or reveal routes and
puzzle solutions. This idea connects memory, exploration and environmental puzzles, but it is a WORKING DIRECTION rather
than a locked mechanic.

## 14.5 Player Saves

The player would be allowed to store multiple saves, depending on selected options icons will appear displaying the
selected options. Example: Hardcore mode

The player would be able to tag/name their save files to differentiate them. Examples: hardcore, no-damage, speedrun,
100% etc.

## 14.6 Combat Archives, records and statistics

The Combat Archives will be a location where data about certain boss fights would be stored. It would contain a general
statistics page, with playtime, deaths, game completion etc.
It would also contain a way to refight the boss by simulations. Bosses will be added when encountered and show limited
stats, like attempts, damage dealt etc.
After their first defeat more stats would open, like most used weapon, most used weapon victories

The records would hold multiple sections displaying their respective stats:

- The normal encounters (combined stats/averages)
- First encounter
- Latest encounter
- The Dark Resonance encounters (combined stats/averages)
- First Dark Resonance encounter

### 14.6.1 Rematches

When a player has successfully defeated a boss the boss will gain a button in the Combat Archive to start a rematch.
The player would be able to select a boss in the list of bosses defeated and be able to see their respective stats.
There would be a button to start a boss fight simulation, allowing the player to rematch a boss without any changes to
the fight.

### 14.6.2 Dark Resonance

After unlocking *certain darkenergy* ability the player can try to fight a Dark Resonance version of the bossfight.
These would become harder by adding new attacks, dealing more damage and/or being faster.

Example Stormduet:
Gain a third twin shadow, instead of 2 bosses now you have to fight a faster version and a third one.

### 14.6.3 Archive achievements

The records would reveal achievements for a given boss, ranging from the generic to unique ones, the current list of
generic achievements includes:

- Unscathed: Defeat a boss without your HP being lowered. (You can use blocks/parries)
- Untouched: Defeat a boss without losing HP and without being hit.
- Overwhelmed: Defeat a boss without healing any HP. (cannot use the players heal or any other form of healing)
- Swift: Defeat a boss under a certain time frame
- ... More can be added ...

### 14.6.4 Tracked stats

Here is a list of the currently decided stats to track

- Total attempts
- Total Victories
- Total damage dealt (round up)
- Average damage dealt (in either a percentage or flat rounded up stats)
- Total damage taken (round up)
- Average damage taken (in either a percentage or flat rounded up stats)
- Fastest victory: timeframe in minutes : seconds
- Total parries
- Total perfect parries
- Total perfect dodges
- Total (successful) interrupts
- Total amount of heals used/total amount of HP healed (either successfully healed amount or the flat hp healed)
- Most used weapon
- Most used weapon (victories): only counting victories
- Time first encounter
- Time first victory
- Time latest victory
- Total time spent in fight
- Average encounter duration: how long on average a fight lasts
- Longest no damage streak: How many times this boss was defeated without taking damage in a row
-

---

# 15. Repair Stations, death and recovery

## 15.1 Repair Stations

Repair Stations are ordinary save points and maintenance interfaces. They allow the player to save, restore health and
energy, respawn there after death, and rearrange weapons, gadgets and modifications.

They are also part of the ancient repair network. They draw on the World Heart's energy through connected infrastructure
to repair robot shells and stabilise damaged cores. This is why the deterioration or destruction of the World Heart
threatens the long-term survival of robots.

Equipment changes are available at these stations rather than anywhere in the world.

## 15.2 Major Anchors

Major Anchors are larger ancient facilities used for long-distance core synchronisation and teleportation. Their network
is restored by exploration and the recovery of Anchor Points or related components.

They also connect to the ancient energy infrastructure that helps repair and synchronise cores. Exact component
architecture and terminology remain OPEN.

## 15.3 Death and the darkness manifestation

When the player dies, the shell shuts down and the core fractures or ruptures temporarily. A darkness manifestation
takes the player's form and remains near the death location.

The manifestation mirrors the player's build at the moment of death. It can use the same weapon, tools and installed
upgrades, creating the impression that the player has left their shadow behind. Its behaviour should be a simplified but
recognisable version of the player's combat style.

1. The player returns at the last activated Repair Station.
2. Carried scrap is lost on death; scrap already deposited in the bank is protected if the bank feature is implemented.
3. The player returns to the death area and fights the darkness manifestation.
4. On defeat, the manifestation is drawn back into the core. The core collects and reseals the escaped darkness.
5. The player regains lost carried scrap, plus some health and energy.

There will be ways to recover a manifestation without returning to the exact death location, but doing so will have a
cost. The specific service, cost and unlock timing remain OPEN.

The manifestation should be a compact recovery encounter, not a full boss fight. Its difficulty and the amount of
recovered health/energy require balancing.

## 15.4 Death-system edge cases to define

- What happens if the player dies again before recovering the manifestation?
- What happens if the player dies during the recovery fight?
- What happens if the player dies in a boss arena?
- Does one outstanding manifestation persist, with lost scrap accumulating into it?
- Can a manifestation be recovered through a service from any Repair Station, or only from particular locations?

A single outstanding manifestation and an accumulating lost-scrap total are a sensible working rule.

---

# 16. Metro, train, Major Anchors and teleportation

## 16.1 The metro and train are the same system

The train is not a separate transport feature from the metro. It is the player's metro cart, which can be expanded into
a multi-carriage mobile hub as the story progresses.

The conductor is a robot physically attached to or operating from the initial cart. The player encounters the conductor
early and helps restore the railway. Conductor quests unlock further cart improvements, carriage modules and cosmetic
customisation.

## 16.2 Metro network

The ancient metro transported people, robots, cargo, machinery and research materials. It remains the primary physical
travel network between major regions.

Most major locations should be reachable by metro once their stations and connections are restored. Stations are
discovered or unlocked through exploration, events, quests, boss outcomes or facility restoration.

| Unlock method       | Example                                                                 |
|---------------------|-------------------------------------------------------------------------|
| Discovery           | Find an abandoned station hidden in a biome.                            |
| Repair              | Recover a power component or restore a track connection.                |
| Quest               | Help a railway maintenance robot or the conductor.                      |
| Boss / story event  | Defeat a guardian or change a facility state that reactivates the line. |
| Network restoration | Restore a central interchange or power source and open multiple routes. |

The metro cart should travel physically along restored tracks. It should not become a universal teleportation system.

## 16.3 Major Anchors and Anchor Points

The player explores for an Anchor Point or its missing relay/component and brings it back to a Major Anchor to restore
or extend the local teleportation network. Activated Anchor Points become destinations.

Current direction:

- Initial capability: teleport between activated Anchor Points in the same or neighbouring biomes, within a limited
  range.
- Later core progression: extend the network's reach, allowing travel between more distant biome anchors and reducing
  the need to take the metro for shorter journeys.
- The metro remains useful for longer physical journeys, NPCs, cargo, access to stations without Anchor infrastructure
  and worldbuilding.

The Depths do not have metro service or ordinary Anchor teleportation.

## 16.4 Distinction between travel systems

| System               | Primary job                                                                             |
|----------------------|-----------------------------------------------------------------------------------------|
| Walking / traversal  | Explore local spaces, uncover secrets and connect routes.                               |
| Metro / player train | Physical transport between major regions, once stations are unlocked.                   |
| Anchor Points        | Fast local teleportation within an activated network.                                   |
| Major Anchors        | Larger hubs that enable limited-range and eventually longer-range core synchronisation. |

## 16.5 Possible train carriage modules

| Carriage                    | Function                                                               | Design notes                                                                                                          |
|-----------------------------|------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------|
| Conductor / locomotive cart | Starting vehicle and control unit.                                     | Conductor's home and initial transport; defines the train's personality.                                              |
| Passenger carriage          | Extra seats and room for travelling NPCs.                              | Allows rescued or recurring characters to travel and interact.                                                        |
| Shop carriage               | Travelling merchant and general supplies.                              | Inventory can expand as the world opens.                                                                              |
| Bank carriage               | Deposit and withdraw scrap.                                            | Deposited scrap is protected from death.                                                                              |
| Bar / lounge carriage       | Social space, bartender, seats and decorations.                        | NPC conversations, rumours, character moments and optional hints.                                                     |
| Cargo carriage              | Storage and transport of specimens, relics, machinery and quest cargo. | Supports collection and delivery quests.                                                                              |
| Repair carriage             | Mobile maintenance and equipment service.                              | Convenience feature; should not replace world Repair Stations or undermine World Heart dependency.                    |
| Anchor carriage             | Train-mounted Anchor service.                                          | The cart already has an Anchor carriage/interface in the current concept; exact limits and functionality remain OPEN. |

NPCs may travel, visit or temporarily inhabit the train as the story progresses. The train can become a recurring social
hub where characters meet, talk about events, share rumours and respond to the player's actions. It should not replace
unique biome shops, Forges, Sanctums or important NPC locations.

---

# 17. Quests and collectibles

## 17.1 Quest types

| Quest type                 | Example                                                                                  |
|----------------------------|------------------------------------------------------------------------------------------|
| Rescue / search            | Find a missing NPC.                                                                      |
| Recovery                   | Recover an ancient or legendary weapon; the real item and a fake may both exist.         |
| Hunt                       | Track down and defeat a specific powerful enemy.                                         |
| Extermination              | Defeat a set number of a particular enemy type.                                          |
| Corrupted Peak             | Clear a nest of corrupted enemies and seal or contain its source.                        |
| Research collection        | Bring plant specimens, corrupted parts or ancient components to a scientist.             |
| Infrastructure restoration | Recover an Anchor Point, repair a metro station or restore a Forge.                      |
| Character questline        | Help an NPC recover a purpose, repair their body or resolve a personal conflict.         |
| Major faction questline    | Establish trust with the Plant Queen or another faction and resolve a regional conflict. |

## 17.2 Collectible categories

- Memory fragments and boss memories.
- Ancient relics and artefacts for the collector.
- Plant specimens for research or plant-related rewards.
- Corrupted parts for the corruption scientist or related upgrades.
- Pure Steel and mechanical components for Forges.
- Weapon-specific components and technique records.
- Maps, route records and transit information.
- Anchor Points or relay components for Major Anchors.
- Records and discoveries related to the Scientist, Wayfinder, Reaper, World Heart and Depths.

## 17.3 Major quests and the advanced endings

The Eva ending is intended to require completion of all **major** questlines and discoveries, not every minor side quest
or collectible task.

Important requirements are expected to include:

- completing the relevant plant storyline and obtaining the Verdant Heart;
- establishing the necessary relationship with the Overgrown and Plant Queen;
- discovering the true nature of the Depths and preparing the core to withstand its dark-energy pressure;
- uncovering the relevant history of the Wayfinder, Scientist and Eva;
- investigating the World Heart and its relationship to the ancient containment and repair systems;
- completing the other major narrative questlines.

The exact prerequisite flags and the required order remain OPEN. Side quests can provide extra dialogue, memories and
epilogue variations without all being mandatory.

---

# 18. Story progression, Eva and the endings

## 18.1 Broad narrative and player progression

The progression model uses a guided opening, a branching and revisit-heavy middle game, and a converging late game. The
player should discover destinations before fully accessing them. New abilities should open several routes, while major
story events should change previously visited areas. The sequence below is the preferred working critical path; optional
branches can be completed in a flexible order.

### Chapter I — Awakening and the first settlement

1. **Broken Factory:** Learn basic movement, jumping, attacks, interaction and enemy telegraphs. The player initially
   evades through positioning; Dash and Parry are not yet available.
2. **Cargo-hauler:** Defeat the large, slow, rusted and overgrown cargo robot blocking the elevator. Its defeat
   reactivates the cargo elevator and provides a compatible locomotion component.
3. **Freight Outskirts village:** The player emerges near a village west of the Capital, close to the Broken Factory.
   The Elder helps install the salvaged component at a Repair Station.
4. **Sprint + Dash:** The locomotion system is restored. “Inertial Governor” is a possible component name, not final
   terminology.
5. **Capital / Lower Sacred Ascents:** Explore the lower Capital and complete the combat-calibration chamber to learn
   Parry and Combat Resonance.

### Chapter II — Eastern wilderness and first Loomworks visit

6. **Ancient Woods:** Establish natural woodland, ruins, early water rules and optional hidden routes. Surface
   swimming / shallow water may be introduced, but deep diving is not yet possible.
7. **Swamp:** Explore wetland and reach Filtration Works outskirts. Deeper facility sections are blocked or unsafe.
8. **Filtration Works foreshadowing:** Discover that treatment is inactive or sealed. The reason for the guardian's
   intervention is not yet fully understood.
9. **Underworks / Conduit Galleries:** Find an accessible route into the Underworks. The lower Loomworks must be
   reachable without Grapple.
10. **First Loomworks visit — Skein:** The player may fall through a maintenance vent or enter through another
    still-undecided route. They see spiderlings working: transporting materials, repairing cables and maintaining
    machinery. Skein treats the player as an enemy and attacks. After Skein is defeated, the spiderlings become
    friendly / neutral and attack only if provoked. Skein survives and recognises the player is not a threat to the
    colony. He constructs and installs mechanical spider legs.
11. **Wall Climb:** The player uses the new legs to climb out of the lower workshop. The upper Loomworks remains partly
    inaccessible. Subtle signs foreshadow later tension: roots entering drainage passages, damaged silk supports,
    blocked water conduits and spiderlings repairing root damage. The faction war does not begin yet.

### Chapter III — Overgrown and the eastern water story

12. **Overgrown:** Meet Ilyra and the Viridans. Develop the relationship with the Verdant Court and learn that the
    Viridans need access to old water-distribution routes. Queen Ilyra asks the player their name. Ref: #13.1.1
13. **Upper East Archive:** Wall Climb opens access to the upper Archive above Stillwater Grotto. The player obtains
    basic flippers.
14. **Sunken Archives, first visit:** Explore accessible shallow submerged sections, learn about the Collapse and
    discover gates / control infrastructure. An access card or equivalent system key may open routes and shortcuts.
15. **Underwater limitation:** Basic traversal is deliberately restricted. Dash distance is reduced underwater until
    swim equipment is improved; deeper pressure areas remain inaccessible.

### Chapter IV — Restore filtration and resolve the lake crisis

16. **Return to Swamp / Filtration Works:** With better traversal options, reach the deeper facility sections and
    confront its guardian.
17. **Restore Filtration Works:** Restore treatment. The facility and downstream water distribution visibly change.
18. **Return to East Archive / Sunken Archives:** Nacre initially refuses to believe the water is safe and fights the
    player.
19. **Nacre's resolution:** After the encounter, Nacre verifies water quality, opens the gates and grants
    pressure-diving equipment. This allows access to the deep control centre and deepest lake / Archive sections.
20. **Environmental payoff:** Water returns to Aqueduct Gardens. Changed flow can affect fountains, pools and
    waterfalls.

### Chapter V — Western hinterland and standard Grapple

21. **Harvestlands:** Explore agricultural hinterland, granaries, terraces, orchards and irrigation infrastructure.
    Mountain aqueducts are visible and establish the water supply relationship.
22. **Stonewake Quarry:** Explore extraction sites, abandoned heavy equipment and routes into the Mine.
23. **Ironvein Mine:** Explore collapsed shafts, freight lifts, processing areas and deeper branches leading towards
    Vault and Foundry routes.
24. **Vault / Seed Vault:** Reach Latch through passages that do not require Grapple. Seed Vault remains within this
    biome and can hold optional or later-access chambers.
25. **Latch, the Vault Warden:** Defeat Latch and acquire the standard Grapple. This is the first chain-retrieval
    upgrade; do not require the ability to reach its own guardian.

### Chapter VI — Second Loomworks visit and the Loomling–Viridan conflict

26. **Return to Loomworks after Grapple:** The player returns intending to find Skein and obtain the later retrieval /
    bracing upgrade. The workshop has changed: Loomlings and Viridans are at war. Some original worker spiderlings
    remain friendly / neutral, while newly produced combat spiderlings attack Viridans and also treat the player as a
    threat.
27. **Skein behind the shutter:** Skein has sealed himself behind a large shutter door to protect the colony. He is
    producing new defensive spiderling enemies to fight off Viridans entering the facility. He is not simply a villain;
    his actions come from fear for the colony.
28. **Resolve the conflict:** The player investigates both sides, understands the roots / water / infrastructure dispute
    and resolves the immediate conflict. Earlier environmental signs now make sense. The resolution should preserve the
    possibility of Loomlings and Viridans coexisting.
29. **Anchor Joints and Retrieval Winch:** Skein helps install the Anchor Joints and the Retrieval Winch refinement.
    This is a later Grapple expansion, not a second Wall Climb reward.

### Chapter VII — Mountain Biome and the Rime Peaks summit

30. **Mountain discovery:** The lower mountain and aqueduct foothills may have been seen from Harvestlands earlier.
    Grapple and Wall Climb open deeper traversal through Aqueduct Rise and Windscar Pass.
31. **Rimefield Basin / Sky Aerie:** Explore the glacial upper region and reach Aeralis, the main Mountain guardian.
32. **Aeralis:** Defeat Aeralis and acquire wings / Double Jump. This is the main progression reward of the Mountain
    Biome.
33. **Stormwatch Observatory:** Double Jump opens the summit route. Zephyr and Squall live at the peak and are an
    optional secondary boss encounter, not a critical-path gate. Defeating them grants the Storm Blades and may activate
    the observatory’s communication repeater.

### Chapter VIII — Greenhouse, upper Capital and advanced traversal

34. **Greenhouse revisitation:** The Greenhouse entrance and lower rooms may be discovered earlier, but Double Jump
    opens upper botanical chambers. Lumen, the Dawnbound Seraph, is located here and grants Glide.
35. **Upper Sacred Ascents:** Double Jump and Glide open elevated sanctuaries and further Spire approaches. Records
    reveal more about the World Heart, but the Heartward Vault remains sealed.
36. **Foundry:** Revisit Mine / industrial routes with advanced traversal. Bastion grants the Hammer; Kiln grants
    charged Cinderjets. Anchorfall is a later return reward / refinement.

### Chapter IX — Deep Facilities and the Depths

37. **Deep Powerplant:** Reach the failing power-generation facility. Confront Voltrix, the Blackout Engine.
38. **Power Relay:** Defeating Voltrix restores generators, lifts and power-dependent infrastructure. Voltrix does not
    award or gate the core upgrade.
39. **Abyssal Stabilisation:** The player acquires this core enhancement through a Forge and resources, not as a boss
    drop. It is required to withstand dark-energy pressure in the Depths.
40. **The Threshold:** Discover the ancient entrance facility and its sealed Deep Seal. The precise gate mechanism and
    any lift / vessel requirement remain open.
41. **First Depths expedition:** Treat the first visit as an expedition, not full completion. Discover alien entities,
    dark-energy phenomena and evidence about Eva. Optional deeper regions and the Quiet Maw can remain for later.

### Chapter X — Green-blood crisis and Verdant Heart

42. **Separate later crisis:** After the original Loomworks conflict has been resolved and the factions have had time to
    rebuild, green-blood infection appears in selected parts of Rootways, Overgrown and Loomworks. This is not a
    continuation of the earlier faction war.
43. **Ilyra's second encounter:** Ilyra's heart becomes infected. The player fights her to restrain and save her, not
    kill her. Her familiar attacks are amplified and supplemented by infection-driven patterns; she remains conscious
    and resists the infection.
44. **Mechanical Heart quest:** Major characters collaborate on a mechanical replacement heart. Skein contributes
    Ferrosilk and precision engineering; Foundry artisans provide Pure Steel components; plant artisans contribute
    healthy root tissue; Dr. Mosswick and Dr. Sable contribute botanical and medical knowledge.
45. **Verdant Heart:** Ilyra's original green-blood-infected heart is stabilised / contained within the player's core
    interface. It is not a replacement core, ordinary core upgrade or healthy offshoot. The player's core remains
    unchanged. This is a major story unlock required for advanced endings.

### Chapter XI — Cradle, Crucible, Prisons and the Spire

46. **Cradle:** Investigate the robot-creation facility beneath the Capital: core creation, rune sealing, shell
    manufacturing and purpose assignment.
47. **Crucible:** Return to the facility where the player was meant to complete activation and combat training. Discover
    original diagnostics and the truth about the player's intended role. The Veyr / Ordan / Axiom trial and Technique
    Weaving remain proposed.
48. **Prisons:** Explore the containment facility and uncover the truth about Eva, the Wayfinder and the Binding
    Chamber.
    The player should have seen or heard of the Prisons earlier; access to Eva remains gated until late story
    requirements are met.
49. **Spire descent / restoration:** Return to Sacred Ascents, descend into the Spire’s Foundations and Resonance
    Galleries, restore necessary systems and open the Heartward Vault.

### Final event — Release Eva and pursue her to the World Heart

50. **Release:** The player releases Eva from her Binding Chamber. Eva escapes through ancient infrastructure and the
    Capital towards the World Heart.
51. **Pursuit and confrontation:** Follow Eva to the Heartward Vault / World Heart. The encounter brings together the
    player's discoveries about their core, the Depths, the Wayfinder, the Scientist and the World Heart.

The four ending concepts and their unresolved implementation details remain in Sections 18.2–18.8. The current
preference is to avoid requiring a full replay for every ending: consider recording completed ending outcomes and
allowing return to the final decision point, subject to narrative and save-system design.

## 18.2 The four ending concepts

The game has four ending concepts. All should feel like satisfying conclusions, but some leave larger questions
unresolved. The Eva ending is considered the **true ending** because it resolves the greatest number of major conflicts
and reveals the most complete version of the story. The other endings remain legitimate outcomes rather than failed
playthroughs.

| Ending               | Outcome                                                                                                                                                                                                                                                                                                                                    | Thematic meaning                                                                                                      |
|----------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------|
| 1. Sacrifice         | The player is sealed inside the World Heart and ceases to exist as an individual.                                                                                                                                                                                                                                                          | Preservation through sacrifice; the old system and its order can continue, but the player is gone.                    |
| 2. Destruction       | The player attacks and eventually destroys the World Heart. Robots are freed from its purpose control, but the world is left in ruin and green-blood infection can expand. The repair network gradually fails, making damaged cores difficult or impossible to restore; some robots may die because the World Heart supported their cores. | Freedom from control without a stable system to preserve the world.                                                   |
| 3. Containment       | The player seals the World Heart's power inside their own core. The player remains present but is fundamentally changed. Requires the Verdant Heart.                                                                                                                                                                                       | Taking responsibility for dangerous power and seeking a new equilibrium.                                              |
| 4. Eva — true ending | The player follows the deeper Eva storyline. After Eva absorbs World Heart energy and is defeated, she is sealed inside the player's core. The player ultimately loses control of the body, while their consciousness remains somewhere within the core. Requires the Verdant Heart and completion of all major quests/discoveries.        | The deeper truth about the void and the possibility that an entity of nothingness can develop an individual identity. |

## 18.3 Ending unlock structure

Current direction:

- The first two endings (Sacrifice and Destruction) are the standard endings available through the main World Heart
  route.
- After completing the other/standard endings, the advanced endings—Containment and Eva—become unlockable, subject to
  their own story requirements.
- Ending 3 requires the Verdant Heart.
- The Eva ending requires the Verdant Heart, completion of all major questlines and discoveries, and the relevant
  understanding of Eva, the Depths and the World Heart.
- The Eva ending does not require every minor side quest to be completed.

The exact implementation of replaying endings, preserving ending records and returning to a point before the final
decision is OPEN. A persistent Ending Record in the player's Archive is a possible solution to avoid replaying the
entire game for each ending.

## 18.4 Ending 1 — Sacrifice

The player chooses to become part of the World Heart and is sealed inside it. The player no longer exists as an
independent individual.

This ending preserves the World Heart by sacrificing the player. The likely thematic outcome is that the old order and
its control systems can continue. The exact long-term state of purpose-bindings, repairs and containment should be
specified in the ending sequence.

## 18.5 Ending 2 — Destruction

The player refuses to preserve or contain the World Heart and destroys it through direct attacks. This should be a
deliberate gameplay sequence: the player repeatedly damages the Heart, its protective runes break, energy becomes
unstable and the surrounding infrastructure begins failing.

The destruction frees robots from the World Heart's purpose control, but leaves the world in ruin and gives green-blood
infection room to expand. The repair network gradually stops working because it depended on the World Heart's energy.
Damaged cores can no longer be properly repaired, and some robots may eventually die because their cores relied on World
Heart support.

The exact immediate fate of the metro, Anchors and repair stations should be shown rather than left entirely to
exposition. NPCs helped, major choices and world-state outcomes should also influence the epilogue and what happens to
communities after the final encounter.

## 18.6 Ending 3 — Containment

The player uses their core to seal the World Heart's remaining power inside themselves. The player survives, but becomes
changed by the immense power they are containing.

The Verdant Heart is required, allowing the player to maintain a stable relationship with green-blood energy while
containing the World Heart's power. The exact fate of the physical World Heart, the repair network, the purpose system
and the containment mechanisms remains OPEN.

This ending should be distinct from Sacrifice: the player remains an individual, even if their existence and role are
transformed.

## 18.7 Ending 4 — Eva (true ending)

The Eva ending is the most complete narrative resolution and requires the player to investigate beyond the standard
World Heart choice.

The intended sequence is:

1. Complete the standard endings and unlock the advanced ending routes.
2. Complete the relevant major questlines, including the plant storyline and Verdant Heart progression.
3. Prepare the core/shell to withstand the Depths and discover the nature of the void-like beings.
4. Uncover the truth about Eva and her connection to the player's core.
5. Release Eva's bindings in the Prisons.
6. Follow Eva as she flees towards the World Heart and absorbs a significant amount of its dark energy.
7. Fight Eva and defeat her.
8. The player gets knocked on the ground after the battle from the excessive amount of damage taken.
9. Eva starts losing control over her body and starts leaking dark energy.
10. The player tries to save Eva by reaching out her hand to Eva.
11. Eva acts confused, starts to calm down and then touches the players hand.
12. Eva energy begins to flow around the players arm, slowly draining Eva, eventually the energy reaches the players
    core.
13. When Eva is fully absorbed by the players core, the player falls down completely
14. The screen fades to black.
15. Eva wakes up.
16. Her original void influence and impulses are locked away, leaving her in a blank
    state.
17. In the epilogue, Eva starts to travel the world, visiting old locations. The player (not the player character) can
    take control over Eva and talking to NPC's
18. She gradually develops her own emotions. She does not realise that the player's consciousness remains somewhere
    within the core.
19. Show the last scene about Eva visiting what seems to be the players grave. With some dialogue about regret,
    emotions, wishing to travel with the player etc.
20. Finally showing a tear from Eva
21. Fades the screen to black, pause, show the boss title bar with the players true name and the given title 'Spark
    Unbound'
22. Show a glitch/corrupted or even Dark-Energy around the name and title.
23. Switch the name to Eva and the title to 'The Unwritten'
24. Show the credits.

In the playable section with Eva, you can talk to NPC's you found on your journey, when you talk to them, they sometimes
give you some lines showing that they are confused about Eva's presence.

- "Welcome back, Wanderer. You look different."
- "Wanderer... no, something is off. Who are you?"

The final scenes might show Eva travelling beyond the playable world and visiting the player's grave. Her grief suggests
that she has developed an emotional identity and that the player still exists within her. This also leaves open a
possible sequel in which Eva travels to understand the lingering consciousness inside her core and potentially find a
way to free the original player; this is a narrative possibility, not a production commitment.

### The World Heart's role in the Eva ending — unresolved design point

The World Heart must remain central to the Eva ending, not become irrelevant after the Eva boss fight. The following
points are established or current direction:

- Eva is released from her separate prison, not from the Depths.
- She flees to the World Heart because it contains an enormous concentration of dark energy.
- She absorbs a significant amount of its energy before fighting the player.
- The player's victory contains Eva inside the player's core, but leaves the World Heart depleted or destabilised.
- The Verdant Heart is required for the advanced route.

A promising **working proposal** is that the final Eva route uses the player's core and Verdant Heart to stabilise or
reconfigure the remaining World Heart power, preserving essential functions such as core repair and containment without
restoring the old purpose-binding system. This would create a new balance between stability and freedom. However, this
is a proposal, not yet a locked ending outcome.

The ending should explicitly resolve or acknowledge:

- what happens to the World Heart after Eva absorbs its energy;
- whether the repair and Anchor network survives;
- whether robot purpose-bindings are permanently removed;
- whether the ancient containment systems are restored;
- what happens to other dangerous powers from the Depths;
- what the Wayfinder and Reaper do after the final events;
- how the green-blood infection and plant societies are affected.

## 18.8 Narrative theme across the endings

The central thematic question is: **Can a world remain stable without controlling the purposes and identities of the
beings living in it?**

- Sacrifice preserves the old order at the cost of the player's individual existence.
- Destruction frees the world from central control but risks losing the infrastructure that sustains it.
- Containment makes the player personally responsible for stabilising the old power.
- Eva explores a deeper transformation: an entity from the void develops an individual identity, while the player
  becomes an unseen presence within the body they once controlled.

---

# 19. Area design sheets and geographical connections

This section expands the current area list into practical design roles. These are starting points, not final level
layouts.

## 19.1 Broken Factory

**Role:** Starting area, underground factory/storage facility and site of the player's awakening.

**Features:**

- Awakening Chamber where the player begins.
- Abandoned production, storage and logistics spaces.
- Early tutorial for movement, combat, Repair Stations and basic exploration.
- Deeper hidden section containing the Wayfinder's secret research facility.
- Evidence that someone moved the player from the Crucible after the collapse and altered their purpose-binding.

**Narrative question:** Why am I here, and who moved me?

## 19.2 Freight Outskirts village / Surface Settlement

**Role:** Early social hub and introduction to the surviving robot population.

**Features:**

- First village or settlement.
- The Elder, broken shopkeeper and other early NPCs.
- Early metro station and conductor encounter.
- A view of ordinary robots who have begun to drift away from their assigned purposes.

## 19.3 The Overgrown

**Role:** Major plant region and home of the largest plant community.

**Features:**

- Plant Queen as leader/protector. Has a large knowledgebase about the world, including robots.
- Plant settlements, shops and plant NPCs.
- Green-blood infection and controlled plant abilities.
- Faction distrust rooted in ancient exploitation.
- Major questline contributing to Verdant Heart progression.

## 19.3.1 Rootways

**Role:** Underground extension of Overgrown, where roots follow old drainage and water networks.

**Features:**

- Root-filled passages, drainage channels and forgotten water infrastructure.
- Organic routes connecting parts of Overgrown to selected Underworks branches.
- Later green-blood infection sites; this infection is distinct from the earlier Loomling–Viridan conflict.
- The name Rootways is retained as the clearest geographical term. Individual branches may have names such as Rootmaze
  or Rootwell.

## 19.3.2 Loomworks

**Role:** Former fibre-production facility adopted as a specialised Ferrosilk workshop by Skein and the spider colony.
It branches from the Conduit Galleries in the Underworks; it is not directly beneath Overgrown and is not a Forge.

**First visit — Skein and the worker colony:**

- The player enters through an accessible maintenance route; falling through a vent is one possible entrance, but exact
  staging remains open.
- Spiderlings are visible working: transporting materials, repairing cables, maintaining machinery and tending the
  facility.
- Skein initially treats the player as an enemy and attacks.
- After Skein is defeated, he survives and recognises the player is not a threat to the colony. Original spiderlings
  become friendly / neutral and attack only if provoked.
- Skein builds and installs mechanical spider legs, granting Wall Climb. The player uses them to climb out of the lower
  workshop.
- The upper workshop remains partly inaccessible. Environmental foreshadowing includes roots in drainage passages,
  damaged silk supports, blocked water conduits and spiderlings repairing root damage.

**Second visit — Loomling–Viridan conflict:**

- Occurs only after the player has acquired the standard Grapple from Latch.
- The player returns to find an active conflict between Loomlings and Viridans.
- Skein has sealed himself behind a large shutter to protect his spiderlings and is producing combat spiderlings to
  fight the invading Viridans. These defenders also attack the player.
- Distinguish original worker Loomlings from newly produced combat defenders through silhouettes, behaviour and
  environmental context.
- The player investigates both sides and resolves the immediate conflict. Skein is protective and frightened, not an
  uncomplicated villain.
- After resolution, Skein helps install Anchor Joints and the Retrieval Winch refinement. This is a later Grapple
  enhancement, not a second Wall Climb reward.

**Much later — green-blood crisis:**

- After the conflict has been resolved and the factions have had time to coexist, green-blood infection appears in
  selected Loomworks areas.
- This is a separate later story arc tied to Ilyra and the Verdant Heart. Do not collapse it into the original faction
  war.

## 19.4 Greenhouse

**Role:** Controlled botanical research and preservation facility connected to the central Capital.

**Features:**

- Research chambers, cultivation rooms and overgrown laboratories.
- Records of ancient plant experiments and the creation / spread of green blood.
- Plant specimens, containment failures and altered plant enemies.
- Lumen, the Dawnbound Seraph, is located here. Lumen uses light-based attacks; damage to its shell reveals plant-like
  internal workings.
- Lumen grants Glide, providing controlled horizontal travel and long-gap traversal.
- Lumen's title was changed from the Hollow Seraph to the Dawnbound Seraph, avoiding repetition of the Hollow epithet
  already associated with Skein.
- The Greenhouse entrance and lower rooms may be discovered earlier; Double Jump opens the upper botanical chambers and
  Lumen encounter.

## 19.5 Forests / Strange Woods

**Role:** Ancient natural region between the central civilisation and outer plant regions.

**Features:**

- Plant life that predates the ancient civilisation.
- Unusual vegetation, natural mysteries and environmental puzzles.
- Evidence that not all sentient plant life was created by ancient experiments.
- Routes between the Capital and the Overgrown or other outer areas.

## 19.6 Central Capital

**Role:** Main ancient city and central geographical hub.

**Features:**

- Residential, administrative, industrial and research districts.
- Metro interchange and Anchor infrastructure.
- Connected Archives, Greenhouse, Crucible and Spire.
- Ruined residential spaces showing how robots lived before the collapse.
- High citadel or Crown structure housing the World Heart.

## 19.7 Archives and Sunken Archives

**Role:** Research, history and memory region.

**Features:**

- Historical records and research about the World Heart, Scientist and ancient civilisation.
- Contradictory accounts of the Great Collapse.
- Wayfinder's earlier research history.
- Sunken extension with water-based traversal, currents, flooded rooms and submerged mechanisms.
- Possible connection to the Vault.
- Nacre, the Drowned Curator, is a proposed submerged guardian with mechanical tentacles, currents and whirlpools.
  Underwater propulsion / Current Drive is a possible reward, but neither boss nor reward is confirmed.

## 19.8 Vault

**Role:** Secure storage facility near the central ancient region.

**Features:**

- Ancient relics, artefacts, preserved robots, specimens and prototypes.
- Potentially dangerous or unstable items.
- Records or objects that provide evidence about the World Heart and the Scientist.
- Latch, the Vault Warden, is the proposed guardian of this region. It uses chains and winches to move massive storage
  objects and manipulate the arena, including pulling walls towards itself or pushing them back, moving storage blocks,
  and retrieving overhead objects to drop or swing at the player.
- Defeating Latch grants the Grapple, represented by its chain-retrieval mechanism integrated into the player's arm.
- Latch should demonstrate the ability without requiring the player to have Grapple already.

## 19.9 Cradle

**Role:** Underground robot-creation facility deep beneath the Capital. The Cradle creates; the Crucible prepares.

**Functions:** Core creation and rune sealing, shell manufacturing, mechanical assembly and purpose-assignment records.
It is a manufacturing / research complex, not a combat academy.

**Features:**

- Original robot construction systems.
- Core creation and rune-sealing research.
- Shell manufacturing records and purpose assignment systems.
- Lore about the first robots and how the World Heart gave them purpose.

## 19.10 Crucible

**Role:** Separate activation, qualification and combat-training facility in the Capital’s inner district, preferably on
an elevated or fortified terrace. It is geographically distinct from the Cradle. The Cradle creates robots; the Crucible
prepares selected robots for their assigned roles.

**Features:**

- The location where the player was meant to complete activation and combat training.
- Advanced combat trials, movement trials and weapon-specific challenges.
- Original player training records and diagnostics.
- Records about the Scientist's creation process and the player's original purpose.
- A major personal revelation about why the player was made.
- The ultimate combat trial is proposed as a two-construct encounter: Veyr, the Edge, is the sword-focused offensive
  instructor; Ordan, the Ward, is the shield-focused defensive instructor.
- After the first phase, the constructs fuse into Axiom, the Unified Form, which combines sword and shield techniques
  and introduces new attack combinations.
- Technique Weaving is a proposed reward, allowing a special technique from one weapon to be equipped on another.

The Crucible should be distinct from the Broken Factory. The Broken Factory answers why the player awakened where they
did; the Crucible answers who the player was intended to be.

## 19.11 Harvestlands, Stonewake Quarry and Ironvein Mine

### Harvestlands

**Role:** Outdoor agricultural hinterland connecting the Capital’s former civic life to the western industrial supply
chain.

**Features:**

- Granaries, terraces, orchards, irrigation infrastructure and cultivated fields.
- Mountain aqueducts are visible and explain the region’s water supply.
- More organised and cultivated than the eastern woodland.

### Stonewake Quarry

**Role:** Transition between agricultural land and heavy industry.

**Features:**

- Stone extraction, exposed rock faces, abandoned equipment, freight routes and processing machinery.
- Supplies raw stone and other materials to construction and industrial facilities.
- Routes into Ironvein Mine.

### Ironvein Mine

**Role:** Underground extraction and freight region beneath / beyond the Quarry.

**Features:**

- Collapsed tunnels, mine shafts, ore-processing machinery, cargo lifts, rail connections and deeper branches.
- Important junction towards the Vault and Foundry routes.
- Later traversal abilities reveal additional shafts, shortcuts and freight infrastructure.

## 19.12 Mountain Biome and Rime Peaks

**Role:** Remote highland region connecting the Harvestlands aqueducts to the glacial upper mountains.

**Sub-areas:** Aqueduct Rise, Windscar Pass, Rimefield Basin, Sky Aerie, Stormwatch Observatory and Glacier Underways.
See Section 3.3 for their geographical identities.

**Aeralis, the Stormwing:** Main progression guardian in Sky Aerie. Aeralis uses wind, aerial dives and vertical arena
movement. Defeating Aeralis grants wings / Double Jump.

**Zephyr and Squall, the Stormwatch Duet:** Optional secondary boss encounter at the summit in Stormwatch Observatory.
Zephyr is the close-range blade specialist; Squall uses ranged electrical attacks. Their synchronized signature attack
is Storm Circuit. Defeating them grants the Storm Blades and may activate an ancient communication repeater. They are
not required for the critical path.

**Observatory function:** The summit facility monitored atmospheric conditions, storms and unusual electrical phenomena
and formed part of a wider communication / repeater network. It is not another World Heart facility.

**Scope:** Treat Rime Peaks as the upper region of the Mountain Biome and initially scope it as a compact major branch.
Nivis and Rime Circuit are not part of the current planned roster.

## 19.13 Foundry

**Role:** Industrial manufacturing region on the outskirts.

**Features:**

- Shell and weapon production from Pure Steel and other metals.
- Forges and industrial hazards. Forges can reinforce the shell, improve weapons and apply upgrades to the player's
  existing core.
- Heavy machinery, molten material and mechanical traversal puzzles.
- Possible origin of the specially runed Scythe or other legendary weapons.
- Kiln, the Ember Colossus, is the proposed Foundry boss: a mobile furnace that uses molten metal, heat and pressure,
  with an arena that may change as it overheats.
- Kiln grants charged Rocket Boots (the Launch ability). The player charges heat and pressure before releasing a
  powerful vertical burst. *Cinderjets* is a proposed ability name.

## 19.14 Deep Powerplant

**Role:** Underground energy-generation facility near lava and the route towards the Depths.

**Features:**

- Magma and geothermal hazards.
- Failing power-generation systems.
- Ancient energy conduits and evidence of the World Heart's deterioration.
- A difficult transition into the deeper underground environment.
- Voltrix, the Blackout Engine, is a proposed malfunctioning power regulator. Defeating it may restore generators,
  machinery, an elevator or routes through the Powerplant. A Power Relay is a possible reward name.
- Core upgrades, including Abyssal Stabilisation for entering the Depths, are applied at Forges and are not locked
  behind Voltrix.

## 19.15 The Depths

**Role:** Very deep, alien region and origin/domain of void-like beings and dark-energy phenomena.

**Features:**

- Requires special equipment, an elevator or a suitable vessel.
- No metro, ordinary teleportation or normal Repair Station network.
- Void-like entities whose behaviour is fundamentally unlike robots and plants.
- Unstable dark-energy pressure that requires a core upgrade to withstand.
- Major discoveries about the nature of dark energy and the beings from the Depths.

The Depths are not a prison for Eva. They are where beings like Eva originate or exist.

## 19.16 The Prisons and Eva's Binding Chamber

**Role:** Artificial ancient containment facility in the world above, underground and separate from the Depths.

**Features:**

- Cells and chambers for dangerous entities and experiments.
- Decaying runic containment systems.
- Eva's isolated Binding Chamber, made with powerful runes and dark magic.
- Evidence of the Wayfinder's guardianship or history with Eva.
- The release sequence that sends Eva fleeing towards the World Heart.

## 19.17 Spire and World Heart / Crown

**Role:** Major vertical region and final approach to the World Heart.

**Features:**

- The Spire is a large tower to climb, with vertical traversal and possible enemy gauntlets.
- It may connect to the upper citadel or Crown.
- The World Heart is stored high in the central Capital, protected by ancient architecture and systems.
- The location should feel like the centre of the ancient civilisation's power and control.
- Eva's escape route from the Prisons should eventually lead here through the ancient infrastructure and city.

## 19.18 Underworks

An optional network of maintenance tunnels, conduits, drainage systems and abandoned metro passages. It could connect
the Archives, Prisons, Capital, Powerplant and other facilities, create shortcuts and show how the World Heart's energy
reached the wider civilisation.

---

## 19.19 Threshold and named Depths sub-regions

**The Threshold** is the proposed name for the ancient entrance facility at the bottom of the Deep Powerplant. The
actual barrier is provisionally called the **Deep Seal**. The descent beyond it may be called **The Black Descent**.

The broad region name **The Depths** remains preferred. Optional internal names under consideration include
**Nullreach** (first major region), **The Still** (a deeper region associated with suppressed sound / movement) and
**The Black Wound** (a particularly unstable concentration of dark energy). These are naming proposals only; do not
treat them as mapped or canonised areas until their environments are designed.

The Depths require Abyssal Stabilisation and a suitable access system such as a lift or vessel. There is no metro,
ordinary teleportation or normal Repair Station network. The first visit should be an expedition, with deeper regions
and optional encounters reserved for later exploration.

# 20. Scope, priorities and unresolved decisions

## 20.1 Current scope target

The intended game length is approximately 25–40 hours. The current location list is ambitious. A useful production
distinction is to classify locations as major biomes, secondary connecting areas and optional/secret regions. Not every
named location needs the scale of a full biome.

## 20.2 Suggested development priorities

1. Prototype movement, the Energy Sword, dodge/parry/interrupt timing and one basic enemy before broadening content.
2. Build one complete boss encounter that demonstrates telegraphs, punish windows, posture/stagger and weapon identity.
3. Prototype shell capacity and a small set of modifications, including one darkness/green-blood synergy.
4. Build a small section of the Broken Factory as a vertical slice: Repair Station, optional secret, NPC, first ability,
   boss and a return route.
5. Prototype the death manifestation and scrap recovery loop early enough to test whether it is satisfying rather than
   frustrating.
6. Prototype one metro station, one Major Anchor and the Anchor Point recovery flow to validate the relationship between
   travel systems.
7. Prototype the World Heart's relationship to Repair Stations, core repair and purpose-binding before expanding the
   entire narrative network.
8. Only after these foundations work, expand the full biome network, train carriages, boss roster and long-form
   questlines.

## 20.3 Open design decisions

| Topic                     | What remains to decide                                                                                                                                                                                                               |
|---------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| World Heart architecture  | Exact division between energy reservoir, robot core support, purpose-binding reinforcement, infrastructure power and containment of dangerous dark powers.                                                                           |
| Purpose-binding           | How often the World Heart refreshed bindings; how quickly they weaken; whether all robots lose bindings at the same rate.                                                                                                            |
| Wayfinder's original role | Whether the Wayfinder was created specifically as Eva's guardian or took on that role later.                                                                                                                                         |
| Wayfinder's plan          | Exact reason the activation happens at that particular moment and what conditions needed to be in place.                                                                                                                             |
| Wayfinder's knowledge     | Which details about Eva, the Scientist and the World Heart are known to the Wayfinder, and what remains unknown.                                                                                                                     |
| Scientist                 | Identity, motives, fate, precise core design and relationship to the Reaper and Wayfinder.                                                                                                                                           |
| Player's creation         | Exact final-conflict sequence, what remained incomplete in the Crucible and how the player was meant to be activated.                                                                                                                |
| Eva's bindings            | Exact relationship between the Prisons' runes and the World Heart's energy; how the weakening World Heart affects Eva's prison.                                                                                                      |
| Eva's escape              | How much World Heart energy Eva absorbs, how the player follows her from the Prisons to the Heart and what remains after the fight.                                                                                                  |
| Eva's containment         | Exact mechanism by which the player's core suppresses her void influence and how her emotional identity begins developing.                                                                                                           |
| Depths access             | Exact equipment, vessel or elevator requirement and the core stability upgrade needed to survive there.                                                                                                                              |
| Verdant Heart             | Exact acquisition, mechanics and how controlled symbiosis differs from raw green-blood infection.                                                                                                                                    |
| Ending 3                  | What happens to the physical World Heart, repair network, purpose system and containment mechanisms after its power is sealed in the player.                                                                                         |
| Eva ending                | How the depleted World Heart is resolved after Eva absorbs its energy; whether the remaining system is repaired or reconfigured; fate of repairs, Anchors, purposes and containment.                                                 |
| Ending unlocks            | Exact rules for recording the first two endings and unlocking Containment and Eva; whether the player returns to before the final choice.                                                                                            |
| Ending 2 consequences     | How quickly Repair Stations and Anchors fail, which robots rely on the World Heart and which can survive independently.                                                                                                              |
| Core-upgrade resource     | One shared resource for health/energy/stability, or separate resources; exact costs, caps and reallocation. Core upgrades are applied at Forges.                                                                                     |
| Energy architecture       | Exact Core Energy and Combat Resonance generation/cost rules.                                                                                                                                                                        |
| Parry ability             | Unlock location, exact cost, timing windows, what can be parried and how perfect parries refund resonance.                                                                                                                           |
| Weapon progression        | Which upgrades use Pure Steel, weapon-specific components or a generic resource; technique slots and specialisation rules.                                                                                                           |
| Weapon roster             | Whether all seven current weapons are in scope; exact spear moveset and role.                                                                                                                                                        |
| Weapon mastery rewards    | Which mastery challenges unlock techniques, cosmetics, records or modifications.                                                                                                                                                     |
| Weapon special mixing     | Whether late-game progression allows special abilities to be mixed across weapons.                                                                                                                                                   |
| Map system                | Capacity cost of Geolocator, Quill and mini-map; when the map is integrated permanently into the shell.                                                                                                                              |
| Death edge cases          | What happens after repeated deaths, during recovery, in boss encounters or when recovering from a distant area.                                                                                                                      |
| World-state persistence   | Which NPC deaths, area changes and corrupted states are permanent; which can be reversed or stabilised.                                                                                                                              |
| Combat Archive            | Exact statistics and rewards for standard and Dark Resonance boss rematches.                                                                                                                                                         |
| Boss naming and rewards   | Confirm remaining working names and provisional rewards for Nythra, Voltrix, Nacre, Veyr, Ordan and Axiom; decide the Greenhouse guardian. Lumen’s title and placement and the Stormwatch Duet’s role are current working decisions. |
| Eva encounter             | Number of weapons and boss techniques she can use; how her selection remains personalised but readable.                                                                                                                              |
| Geography                 | Exact world map, ability-gate placement, metro connections, Anchor adjacency and final sub-area boundaries. The current critical-path sequence is documented in Section 18.1.                                                        |
| Rime Peaks                | Final map placement, scale and detailed sub-area layout within the Mountain Biome; Aeralis is the main guardian and the optional Stormwatch Duet occupies the summit.                                                                |
| Area scope                | Which named regions are full biomes, facilities, sub-areas or optional branches.                                                                                                                                                     |
| Accessibility             | Remappable controls, visual telegraph alternatives, subtitles, difficulty assistance and configurable challenge settings.                                                                                                            |
| Art and audio direction   | Character silhouettes, architecture, colour language, environmental storytelling, sound design and biome themes.                                                                                                                     |
| Game title                | “A Spark Unbound” is the preferred working title, but remains provisional pending creative review, trademark and store-title clearance.                                                                                              |
| Production scope          | Content estimates, dependencies, staffing assumptions and what can be cut.                                                                                                                                                           |

---

# Appendix A. Terminology and system boundaries

| Term                                   | Meaning in this document                                                                                                                                                                                                                                                                    |
|----------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Viridans                               | Preferred collective name for the sentient plant peoples; does not imply a single biological origin.                                                                                                                                                                                        |
| Ilyra, Queen of the Verdant Court      | Preferred name and title for the Plant Queen; also known as the Briar Queen.                                                                                                                                                                                                                |
| Latch, the Vault Warden                | Proposed Vault guardian whose chains manipulate massive objects and arena structures; grants Grapple.                                                                                                                                                                                       |
| Zephyr and Squall, the Stormwatch Duet | Proposed electric duo; complementary melee and ranged roles, synchronized attacks; grants the Storm Blades.                                                                                                                                                                                 |
| Kiln, the Ember Colossus               | Proposed Foundry boss; grants charged Rocket Boots for the Launch ability.                                                                                                                                                                                                                  |
| Abyssal Stabilisation                  | Working name for a Forge-applied core enhancement needed to withstand the Depths; not a boss drop.                                                                                                                                                                                          |
| Rime Peaks                             | Proposed high-altitude ice and mountain biome; not yet approved for final scope.                                                                                                                                                                                                            |
| World Heart                            | Central ancient reservoir/regulator. Assigns and reinforces robot purposes, supports core repair and synchronisation, powers infrastructure and is involved in containing dangerous dark powers.                                                                                            |
| Core / Soul Core                       | The robot's sealed inner container of dark energy. The player's core is unusually high-capacity and compatible. It is never replaced.                                                                                                                                                       |
| Shell                                  | The mechanical body around the core. Contains body slots, gadgets and installed modifications; capacity is reinforced at Forges.                                                                                                                                                            |
| Purpose                                | A task or direction assigned to a robot by the World Heart. A robot interprets it but is bound to fulfil it while the binding remains strong.                                                                                                                                               |
| Purpose-binding                        | The magical/rune-based constraint that ties a robot to its assigned purpose. It weakens without World Heart reinforcement.                                                                                                                                                                  |
| Darkness / dark energy                 | Energy associated with the Depths and contained in robot cores. Safely sealed inside intact cores; dangerous when uncontrolled or external.                                                                                                                                                 |
| Corruption                             | External dark-energy infection that destabilises a life form.                                                                                                                                                                                                                               |
| Green blood                            | Plant-associated infection/manifestation arising from interaction between plant life and dark energy. It can cause loss of control and identity.                                                                                                                                            |
| Verdant Heart                          | A controlled core state or progression unlock associated with a stable relationship to green-blood energy. Required for Ending 3 and the Eva ending; exact implementation OPEN.                                                                                                             |
| Depths                                 | Deep, alien domain inhabited by void-like beings and dangerous dark-energy phenomena. Not a prison.                                                                                                                                                                                         |
| Void-like beings                       | Entities from the Depths whose nature is to spread nothingness; they do not have ordinary emotions or personal goals.                                                                                                                                                                       |
| Eva                                    | A being from the Depths, imprisoned in the Prisons. After release she flees to the World Heart, absorbs energy and is eventually sealed in the player's core.                                                                                                                               |
| Wayfinder, Aster                       | One of the earliest robots; after the collapse, found the player, removed their purpose-binding, hid and later reactivated them. May have been Eva's guardian.                                                                                                                              |
| Reaper                                 | Robot whose original purpose was to destroy ancients and robots to restore peace. Its binding has weakened, allowing conflict and reinterpretation.                                                                                                                                         |
| Scientist                              | Ancient researcher who recognised the World Heart was failing and created the player's special core during the final conflict.                                                                                                                                                              |
| Sanctum                                | A deliberately mysterious ancient or plant-associated location tied to unusual energy and special upgrades. Its true purpose is revealed later.                                                                                                                                             |
| Repair Station                         | Standard save and maintenance point; restores the player and uses the ancient network to repair shells and stabilise cores.                                                                                                                                                                 |
| Major Anchor                           | Large ancient facility supporting core synchronisation, repair-network functions and teleportation.                                                                                                                                                                                         |
| Anchor Point                           | A teleport destination or component recovered through exploration and linked to a Major Anchor. Exact component architecture remains to be finalised.                                                                                                                                       |
| Metro / train                          | One transport system. The player's metro cart can expand into a multi-carriage mobile hub.                                                                                                                                                                                                  |
| Combat Resonance                       | Combat resource used for parrying and weapon-special or other combat actions; perfect parries restore some.                                                                                                                                                                                 |
| Core Energy                            | Resource primarily used for healing and selected utilities.                                                                                                                                                                                                                                 |
| Combat Archive                         | Player-menu system recording weapons, enemies, bosses and player combat history; stores standard and Dark Resonance boss rematches and provides material for Eva's encounter.                                                                                                               |
| Pure Steel                             | Mechanical material used to improve shell capacity and potentially weapons at Forges.                                                                                                                                                                                                       |
| Scrap                                  | General currency used in shops and potentially other basic transactions; carried scrap is at risk on death, banked scrap is protected if the bank feature is implemented.                                                                                                                   |
| Prisons                                | Artificial ancient containment facility in the world above. Eva's Binding Chamber is located here.                                                                                                                                                                                          |
| Cradle                                 | Underground robot-creation facility beneath the Capital; creates cores, shells and purpose-assignment systems.                                                                                                                                                                              |
| Crucible                               | Separate activation and combat-training facility in the Capital’s inner district where the player was originally meant to complete activation and training.                                                                                                                                 |
| The stray                              | A name given to the player with a negative conotation                                                                                                                                                                                                                                       |
| The Wanderer                           | The title given to the player and used troughout the world, given by The elder.                                                                                                                                                                                                             |
| Spark Unbound                          | The players title on game completion, mentioning the robot religion and current game name. The unbound part means that her porpose and name where removed, becoming free of the system.                                                                                                     |
| The unwritten                          | Eva's title on game completion, it means that Eva's story is not written yet, she still has a purpose left, she has to write her own story given her new life, new emotions and a new body.                                                                                                 |
| Core engraving                         | Putting rune's on a pure steel core to enhance its features, it is used to seal the dark engergy inside and to give a robot a purpose and name. This can degrade over time and can be restored trough the repair stations or the World Heart or with an extreme amount of expert knowledge. |
| Unscathed                              | Beating a boss without losing any health                                                                                                                                                                                                                                                    |
| Untouched                              | Beating a boss without losing any health and without being hit, using parry counts as being hit.                                                                                                                                                                                            |
|                                        |

# Appendix B. Working principles for future additions

- Give every system a distinct purpose. New upgrades should create meaningful choices or interactions rather than only
  adding numbers, and should not duplicate existing systems without a strong reason.
- Keep optional content rewarding but non-mandatory. Give bosses distinct combat identities and make major victories
  matter in the world.
- Let NPCs respond to player choices and story outcomes. Foreshadow mysteries before recontextualising them, and
  preserve continuity across the Combat Archive, world-state flags, menus and travel network.
- Distinguish confirmed lore from theories held by characters. NPC dialogue can be incomplete or wrong, but the internal
  narrative bible should define what is actually true.
- Every major biome should have a clear visual identity, traversal identity, enemy ecosystem, narrative function and
  meaningful exploration rewards.
- Every major story revelation should recontextualise earlier information rather than merely introduce another unrelated
  mystery.
- Preserve the central theme: a stable world does not necessarily require imposed purposes or absolute control.

# Appendix C. Current naming decisions and superseded concepts

| Element                         | Current working decision                                      | Superseded / archived direction                                                          |
|---------------------------------|---------------------------------------------------------------|------------------------------------------------------------------------------------------|
| Game title                      | **A Spark Unbound** (provisional)                             | No previous title locked.                                                                |
| Quarry                          | **Stonewake Quarry** (preferred working name)                 | Generic “Quarry”.                                                                        |
| Mine                            | **Ironvein Mine** (preferred working name)                    | Generic “Mine”.                                                                          |
| Overgrown underground extension | **Rootways** (retain)                                         | Alternatives such as Underroot / Rootmaze are optional names for internal branches only. |
| Depths entrance facility        | **The Threshold** (preferred working name)                    | Generic unnamed gate facility.                                                           |
| Depths barrier                  | **Deep Seal** (preferred working name)                        | Unnamed gate mechanism.                                                                  |
| First descent                   | **The Black Descent** (optional working name)                 | Unnamed access passage.                                                                  |
| Depths sub-regions              | Nullreach, The Still, The Black Wound (suggestions only)      | No confirmed sub-region names.                                                           |
| Skein title                     | **Skein, the Hollow Weaver**                                  | Skein, the Loomwright.                                                                   |
| Lumen title                     | **Lumen, the Dawnbound Seraph/Unbound Bloom** (working title) | Lumen, the Hollow Seraph.                                                                |
| Twin Leaves / electric duo      | **Zephyr and Squall, the Stormwatch Duet**                    | Stormbound Pair; separate plant-themed Overgrown Twin Leaves boss encounter.             |
| Ice guardian                    | Removed from current roster                                   | Nivis, the Stillwarden and Rime Circuit retained only as archived concepts.              |

The names in this appendix are working names unless explicitly marked established. “A Spark Unbound” is not a claim of
title availability or legal clearance.
