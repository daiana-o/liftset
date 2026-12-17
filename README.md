# Liftset

**Author:** Daiana Ortiz · **Course:** CMP 464/343 Product 1 · **Last updated:** December 14, 2026

---

## 1. About Me (the User)

I am a person who works out in order to achieve my gym and physical goals.

**The last 3 times this happened:**
*Real, recent moments. For each: when and where, what went wrong, what it cost, what you did.*

1. After taking a short break from the gym I couldn’t remember the weight I did last time and started guessing. This isn’t great because hitting the same weight week after week does not allow you to do progressive overload, helping build more muscle.
2. When I started going with my friend to the gym, we were all doing different weights. I had to not only remember my weights but also hers because she was new to the gym and not tracking hers.
3. I got overwhelmed with finals, so I decided to focus on school fully. This affected my recall of the past weight I did, so I either went easier on myself or harder which is not great for preventing injury.

**What it costs me:**
*Be specific. How often, how much?*

- ⏱️ Time: About 1 hour plotting the workout and weight before the gym and during when I realize it might be too easy to lift
- 💸 Money: $2+ on energy drinks 
- 🔋 Energy: Not enough exertion/ too much exertion when doing a set
- 🙂 Joy: Minimal by not meeting my goal as quickly as I could because of not seeing progress

---

## 2. Problem Statement

**Gut check:**

> I need **to keep a history of my weights and reps at the gym** because **it will help me to reach my gym goal of building the physique that I want and improve my health*.

**Five Whys:**
1. Why? To gain muscle 
2. Why? To avoid injury
3. Why? To become healthier
4. Why? To spend less time calculating
5. Why? To use my energy to its full capacity

**Problem statement:**

> **When** I go to the gym I feel like I keep doing the same/similar weights,
> **I struggle to** remember the last weight I did prior,
> **which costs me** time: about a 30 minutes to an hour plotting the weight: to do before the gym, during my workout, readjusting my weights/ cost: me roughly 2-3 of the energy drinks I buy that’s going to waste / energy: the mental load needed to remember weeks prior of everything / joy: makes me feel like I didn’t get a good workout in.
> **This happens because** I rely on my memory or notes on my phone that I don’t organize and rarely check back on.
> **Right now I** attempt to keep it all in one file in notes, **but** it falls short because the file is disorganized and there's just a bunch of random numbers.

**I'll know this is solved when:** I can see prior weights lifted in compared to the new ones done, reaching progressive overload 

*Check: none of these words appear: app, website, platform, dashboard, tool, AI, track, automate, notify, feature.*

---

## 3. Existing Solutions

#### | What I use or tried | What it does well | Why it falls short *for me* |


- | Notes | Allows to store anything | disorganized |

- | Habit Tracker | You can see where you want to focus on | Not meant to track workouts |

- | Apple Fitness | Tracks exertion | Does not track weights and reps |

**The gap:** *In one sentence, what's still missing for me?*

- Weights, reps, and sets history viewing

---

## 4. Features & Benefits

*Every feature should move me toward my "solved when" line.*

| Feature (what it does) | Benefit (how my life gets better) | MVP or Later? |

| Workout Routine | Easy to  view | MVP |
| Table for: weight, sets, reps | easy to update/modify | MVP |
| History viewing | Viewing progressive overload |  MVP |
| New weight prediction | can choose if I want to focus on strength building or endurance | Later |
| Compare weights with hormonal time | See progression during hormonal changes | Later |

**MVP (2–3 features):** *The skateboard: the smallest version I'd actually use.*

1. Workout routine
2. Table for weights, reps, sets
3. History viewing

**Later:**

New weight prediction
Muscle group targetting

**Not doing:** *Things I'm deliberately leaving out.*

Comparing weights with hormonal time and changes

---

## 5. Tech Stack

### Front end
- **Surface:** Mobile - IOS APP
- **Tools:** Swift, SwiftUI, Xcode, VScode
- **Why:** *How does this fit where and when I have the problem?* I have an IPhone so it makes it convenient to open an app

### Back end
| Piece | Choice | Why |
|---|---|---|
| Server / API | None | Handed locally in Swift |
| Data storage | SwiftData | Stores and retrieves workout history from the device and can be used offline|
| Outside services (optional) | None | Does not need other services to function |
| Hosting / deploy | Xcode |  Built and installed directly using Xcode |

### Architecture sketch

```mermaid
flowchart LR
  U["Me"] --> FE["Front end: SwiftUI"]
  FE --> API["Back end / API: Swift"]
  API --> DB[("Data: SwiftData")]
```

---

## 6. Open Questions

*What am I still unsure about? What do I need to figure out or test first?*

If it would be better to use codable and filemanager for storage. Would need to see how it would affect the files and management of it

## 7. Demo


<img width="1206" height="2622" alt="Screenshot iPhone 17 12-17-2026 at 1 19 28 AM" src="https://github.com/user-attachments/assets/0e696f8d-e35a-412e-8d6c-87012685c28f" />
<img width="1206" height="2622" alt="Screenshot iPhone 17 12-17-2026 at 1 19 21 AM" src="https://github.com/user-attachments/assets/9f57de31-ea36-4be2-bab3-adcbe1d6e9fc" />
<img width="1206" height="2622" alt="Screenshot iPhone 17 12-17-2026 at 1 19 13 AM" src="https://github.com/user-attachments/assets/bb5dcadd-274b-4e6b-b979-052bad429e50" />
<img width="1206" height="2622" alt="Screenshot iPhone 17 12-17-2026 at 1 19 01 AM" src="https://github.com/user-attachments/assets/33ce87d5-084b-417f-ba8a-95dcc3f688c8" />







