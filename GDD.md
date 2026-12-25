# Iron and Acre: Game Design Document & Steam Research

*Prepared for Evan Langston, Ethos Creative Works. Draft, December 25, 2026.*
*Research sources are official Steamworks/Steam pages unless marked otherwise. Anything marked **Estimate** or **Suggestion** is my judgment, not a sourced fact.*

---

## 1. Steam Direct: requirements, fees, timelines, and cannabis content

### 1.1 Fee and recoup
- **App fee:** **$100 USD (or equivalent) per new app.** It can be paid with any Steam-supported payment method in your country except Steam Wallet funds. Paying it attaches an "app credit" to the Steam account that paid. [Steam Direct Fee](https://partner.steamgames.com/doc/gettingstarted/appfee)
- **Refunds and recoup:** The fee is **not refundable**. It **is recouped** "in the payment made after your product has at least **$1,000.00 Adjusted Gross Revenue**" from the Steam Store or in-app purchases, and it shows as a separate line on the monthly report. [Steam Direct Fee](https://partner.steamgames.com/doc/gettingstarted/appfee)
- **Taxes on the fee:** VAT/GST may be added. The invoice goes to the individual Steam account that paid. [Steam Direct Fee](https://partner.steamgames.com/doc/gettingstarted/appfee)

### 1.2 Onboarding (identity, bank, tax)
- Steps: sign the digital paperwork (NDA and Steam Distribution Agreement), pay the app fee, then complete **bank, tax, and identity verification**. [Onboarding](https://partner.steamgames.com/doc/gettingstarted/onboarding)
- **Onboarding paperwork takes 15–30 days**, per the Steam Direct page. [Steam Direct](https://partner.steamgames.com/steamdirect)
- **Bank:** You need routing/account details. **The bank account holder name must match the legal name you onboard with.** You can onboard as an individual, but the bank account must be in that same name. If you onboard as Ethos Creative Works, the account should be in the company's name. [Onboarding](https://partner.steamgames.com/doc/gettingstarted/onboarding)
- **Tax:** A tax questionnaire sets your withholding rate. US persons give W-9-type information; treaty-country persons give W-8BEN-type information. [Onboarding](https://partner.steamgames.com/doc/gettingstarted/onboarding) Withholding on US-source income ranges from **0% to 30%**. [Taxes FAQ](https://partner.steamgames.com/doc/finance/taxfaq)
- **Identity:** Verification can include a selfie of you holding your legal ID. [ID Documents Best Practices](https://partner.steamgames.com/doc/gettingstarted/documents)

### 1.3 Review and release timelines
| Item | Timing | Source |
|---|---|---|
| Onboarding paperwork | 15–30 days | [Steam Direct](https://partner.steamgames.com/steamdirect) |
| Store page or build review (general) | "between 1-5 days" | [Onboarding](https://partner.steamgames.com/doc/gettingstarted/onboarding) |
| Store page review | "typically takes 3-5 business days"; submit at least 7 days (elsewhere "7 business days") before you want the page live | [Release Process](https://partner.steamgames.com/doc/store/releasing), [Coming Soon](https://partner.steamgames.com/doc/store/coming_soon) |
| Build review | "typically within 3-5 business days", but Valve said on Nov 3, 2026 it was "taking up to 12 business days" | [Updates to the Pre-Release Review Process (Nov 3, 2026)](https://store.steampowered.com/news/group/4145017/view/696528162820984745) |
| Order of submission | The store page must be submitted for review **before** the build | [Release Process](https://partner.steamgames.com/doc/store/releasing) |
| Waiting period after paying the fee | **21 days** between paying the app fee and being able to release (stated for your first titles) | [Onboarding](https://partner.steamgames.com/doc/gettingstarted/onboarding) |
| "Coming Soon" page | Must be publicly visible for **at least two weeks** before release | [Coming Soon](https://partner.steamgames.com/doc/store/coming_soon), [Release Options](https://partner.steamgames.com/doc/store/types) |
| Release date lock | Once Coming Soon is live and the release date is within 14 days, you can't change the date without contacting Valve | [Release Options](https://partner.steamgames.com/doc/store/types) |
| Release itself | Manual: approved titles don't release on their own; you press "Release App" | [Release Process](https://partner.steamgames.com/doc/store/releasing) |

- **Build checklist items worth knowing:** the game must have been launched through Steam for at least 5 minutes in the past 7 days, required redistributables must be confirmed, and at least 5 screenshots must be categorized as gameplay. [Updates to the Pre-Release Review Process](https://store.steampowered.com/news/group/4145017/view/696528162820984745)
- **What reviewers check:** whether the store page is clear, whether the build matches what the store page promises, and whether the build has sensitive content that isn't disclosed in the content survey. [same source](https://store.steampowered.com/news/group/4145017/view/696528162820984745)
- **Content Survey:** It must be completed before you submit for review. It has three parts: General Content (generates regional ratings), Mature Content, and Generative AI Content. You must disclose all adult content in your builds. [Content Survey](https://partner.steamgames.com/doc/gettingstarted/contentsurvey)

### 1.4 Mature content policy and cannabis
**What Steam's published rules say.** Steam Direct lists what you "shouldn't publish." The items relevant here are:
- "Adult content that isn't appropriately labeled and age-gated"
- "**Content that violates the laws of any jurisdiction in which it will be available**"
- "Content that is patently offensive or intended to shock or disgust viewers"

**Drugs and cannabis are not named** in that list. [Steam Direct: Rules and guidelines](https://partner.steamgames.com/steamdirect)

**Precedent on the store (checked Dec 25, 2026):** Cannabis-themed games are listed on Steam. For example, [*Medicinal Herbs - Cannabis Grow Simulator*](https://store.steampowered.com/app/1056230/) carries the developer note "In this game, you can grow and consume legal, medical cannabis." [*Weed Lord Simulator*](https://store.steampowered.com/app/4825910/) discloses "illegal drug-related themes, drug use…" in its Mature Content Description. [*Weed Empire*](https://store.steampowered.com/app/4130400/) is listed as Coming Soon with a "General Mature Content" note. So cannabis as one background crop in a peaceful farming game is very unlikely to be a barrier. This is an inference from precedent, not a written Valve guarantee.

**Descriptors and adult-only flags:**
- The Mature Content part of the survey decides how a game shows up against each customer's content preferences. [Content Survey](https://partner.steamgames.com/doc/gettingstarted/contentsurvey)
- The public mature-content categories I could find are: *Some Nudity or Sexual Content*, *Frequent Nudity or Sexual Content*, *Frequent Violence or Gore*, *Adult Only Sexual Content*, and *General Mature Content*. There is no separate drug category in that list. The source is third-party ([nsfwgamereviews guide](https://nsfwgamereviews.com/guides/find-adult-games-steam/)), so treat it as unverified.
- The store page's "Mature Content Description" is free text written by the developer (see the examples above).
- **Suggestion:** Disclose the cannabis crop honestly in the survey and in the mature-content note, e.g. "The player can grow and sell cannabis as one of several farm crops; no drug use is depicted." Reviewers compare the survey against the build.

**Regional ratings:**
- Steam's Content Survey generates ratings shown in **Brazil, Germany, and Indonesia**. [Indonesia ratings news (Mar 4, 2026)](https://store.steampowered.com/news/group/4145017/view/528746250052306249)
- **Germany:** Since Nov 15, 2024, games without a valid age rating (USK, or one issued by Valve from the content survey) are hidden from German customers. Valve says some content isn't allowed for sale in Germany and must be disclosed. [Age Ratings Mandatory in Germany](https://partner.steamgames.com/doc/gettingstarted/contentsurvey/germany) I found **no** Steam statement that cannabis depictions specifically are restricted there.
- **Australia:** Steam requires age verification (18+) for Australian users to view store and community pages of games rated **R18+**. [Age Assurance in Australia](https://help.steampowered.com/en/faqs/view/338D-F465-0937-FA65) The Australian Classification Board lists "drug use" as one of its classifiable elements. [What are the ratings?](https://www.classification.gov.au/classification-ratings/what-are-ratings) I found no evidence that a farming game with a cannabis crop would get an R18+ rating. **Unverified.**
- **IARC:** Steam does not appear to use IARC. It runs its own survey-based ratings. The only source I found for this is third-party ([Veilwright](https://veilwrightstudio.com/journal/iarc-rating-explained/)), and I found no official Steamworks page that says it. **Unverified from an official source.**

**Verdict:** Nothing in Steam's published rules prohibits cannabis as a minor crop. Expect it to be handled through honest disclosure in the Content Survey, possibly with a "General Mature Content" note. It should not need an Adult Only flag, since those flags are about sexual content. Regional ratings come out of the survey.

### 1.5 Practical implications (Suggestions, not Steam requirements)
- **Framing:** Present cannabis as one legal farm crop among many, like tomatoes or corn. Keep it non-glorifying: no consumption scenes, no intoxication effects, no dealing or crime storyline. This fits the peaceful tone anyway.
- **Marketing:** Keep capsule art and trailers focused on the farm, truck, and landscape. Don't make cannabis the hook. Store capsules must be appropriate for all audiences.
- **Optional regional toggle:** Build a data-driven crop swap (e.g., cannabis becomes hemp or hops) that can be turned on per region or build. Only do this if a rating or regional issue actually comes up. Nothing I found requires it.
- **Timeline planning (Estimate):** Start onboarding early, since it takes 15–30 days. Plan for the 21-day post-fee wait, at least 2 weeks of Coming Soon, and review buffers. With the current build-review backlog, allow about 6+ weeks from "store page ready" to launch.

### 1.6 Could not verify
- The exact questions in the Content Survey about drugs. The survey is behind the Steamworks login.
- Whether Steam officially uses or doesn't use IARC.
- Any Germany- or Australia-specific rule about cannabis depictions in games.
- Whether the 21-day wait applies beyond a developer's first titles. The docs say "your first few titles."

---

## 2. One-Page Game Design Document

**Working title:** Iron and Acre. **Platform:** PC (Steam). **Engine:** Unreal Engine 5. **Players:** Single-player.

**Pitch:** You are an old hippie who inherited his grandfather's beautiful farm outside a small town of about 2,000 people, set among rolling hills, mountains, and a lake. You grow food, raise a cow and chickens, split firewood, and drive your red truck down scenic roads to sell what you made. It's a peaceful, cinematic farming life for adults who are tired of the city.

**Design pillars**
1. **Peaceful by design.** No violence, no fail states, no chores that feel like punishment. Every task ends in a small, satisfying payoff.
2. **Cinematic and grounded.** Golden-hour light, valley fog, real-feeling work, beautiful landscapes.
3. **The drive is the reward.** The trip to town is part of the pleasure, not travel time to skip.
4. **Tangible.** Goods are physical objects you carry, stack, and load into the truck bed.

**Core loop:** Plant → Tend → Harvest → Load the truck → Drive the scenic route to town → Sell → Drive home → Repeat. Side loops feed the same truck: milking, collecting eggs, splitting and stacking firewood.

**Camera: "crane cam"**
- High-angle third-person camera, tilted about 40–55° down (**Estimate**, to be tuned). Not top-down, not first-person.
- Smooth, slightly lagging follow, like a crane or drone shot. It pulls back a little at speed while driving and settles closer on foot.
- Optional gentle rotation (e.g., Q/E or right stick) in fixed steps. Collision handling keeps the truck visible under trees.

**Driving: tank controls + fatigue**
- Tank controls in the style of the original GTA 1: left/right rotate the truck relative to its own heading, up accelerates, down brakes/reverses. The camera stays world-aligned, so the truck turns under it.
- Arcade handling: forgiving, weighty, no damage, no crashes that punish. Bumping a fence just slows you down.
- **Fatigue fade ("drove home tired"):** If the player drives too long, or wanders far past the scenic route, the screen slowly fades to black. They wake up in bed the next morning with the truck parked at the farm and the cargo intact. It's framed warmly ("You must have driven home tired"), never as a penalty. A soft cue beforehand, like a yawn, heavier eyelids in the audio, or the sun dipping, hints that it's coming.

**Physical truck-bed inventory**
- The truck bed has a fixed grid of slots (e.g., 2×4 = 8 crate slots, **Estimate**). Each crate or bundle is a physical object placed in a slot.
- The player carries one crate at a time from the field, barn, or woodpile to the truck and sets it into a slot. Loading is a small ritual with nice animation and sound.
- Capacity is the main planning constraint: what goes to market today? There's no weight math and no spoilage punishment.

**Town (pop. ~2,000)**
- A compact main street: general store / feed & seed, farmers' market stalls, a café or diner, the firewood buyer, a dairy/creamery buyer, and a few homes.
- A handful of named NPCs with short, warm dialogue and light routines. Relationships grow slowly through repeated sales and small favors. No romance or conflict systems in the prototype.
- Selling: pull up to a stall or buyer, unload crates, and get paid with a satisfying tally.

**Scenic drive mechanic**
- The road from farm to town winds past the lake, through a foggy valley, and over a mountain overlook. It's the signature moment of each loop.
- Optional **scenic pull-offs**: stopping at a viewpoint plays a slow camera drift and ambient sound, and can give a small reward (a photo for the farmhouse wall, a mood boost). Stopping is never required.
- Time of day and weather shift the look: morning mist, golden hour, dusk.

**Crops, animals, firewood**
- **Crops:** vegetables (carrots, lettuce, potatoes), tomatoes, corn, and **cannabis as one of many crops, not the focus**. Growth is shown in clear visual stages. Watering is gentle and rhythmic, never a daily obligation that punishes you.
- **Animals:** one milk cow (milking is a calm, rhythmic interaction) and a small flock of chickens (collect eggs, scatter feed).
- **Firewood:** fell or collect logs, split them on a block (satisfying chop), stack bundles, and sell them in town, especially as the seasons turn.

**Progression and economy (light touch)**
- Money buys seeds, tools, truck-bed upgrades (more slots), and farm restoration (fix the barn, paint the farmhouse, repair fences).
- Seasons change crops and scenery. There's no bankruptcy, no debt pressure, and no timers that expire.
- Long-term goal: restore the grandfather's farm to its former beauty and become a familiar face in town.

**Art and lighting direction**
- UE5 Lumen global illumination, volumetric fog in valleys, and a warm golden-hour palette as the default mood.
- Stylized-realistic: grounded proportions and materials, slightly softened and painterly. The red truck is the visual anchor in every wide shot.
- Sound: birds, wind, the truck engine, crate thuds, and a sparse acoustic/folk score.

---

## 3. Top 3 Technical Risks (solo dev, UE5)

**Risk 1: Open landscape performance with Lumen and fog**
A large world of hills, mountains, a lake, and valley fog, lit by Lumen and viewed from a crane camera that sees far, can get expensive on mid-range PCs and Steam Deck-class hardware.
*Mitigations:*
- Use **World Partition** with streaming and HLODs. Keep the playable area compact (a few km², **Estimate**) and fake distant mountains with background meshes.
- Use **Lumen software ray tracing** as the baseline, with hardware Lumen optional. Profile early with `stat gpu` and Unreal Insights.
- Set a target frame rate and minimum spec in week 1. Use Nanite foliage carefully and test foliage density.
- Keep volumetric fog localized to valleys rather than global and heavy.

**Risk 2: Vehicle feel: arcade tank controls vs. physics simulation**
UE's Chaos Vehicles is built for realistic wheeled physics. Forcing tank controls onto it can feel floaty or twitchy, and the controls have to read well under a rotating high-angle camera.
*Mitigations:*
- Prototype a **custom arcade vehicle**: a pawn moved with simple kinematic or physics-driven motion, with rotation tied to input and speed-based turn rate. Don't start from full simulation.
- Tune with curves: acceleration, turn rate by speed, and gentle grip. Add camera-relative clarity, such as a subtle heading indicator.
- Playtest the driving feel with 3–5 people by the end of week 2. If it isn't fun in greybox, fix it before adding art.

**Risk 3: Scope and content: animals, NPCs, animation, and world art for one person**
A cow, chickens, town NPCs, the farmer's work animations (planting, carrying, milking, chopping), and a beautiful landscape add up to a lot of assets and animation for a solo developer.
*Mitigations:*
- For the prototype, use placeholder or marketplace/Fab assets and a small animation set. Rely on simple interaction montages and props snapping to hands.
- Limit NPCs to 3–5 with idle and talk loops. Use simple spline or schedule movement, not full AI.
- Keep the vertical slice to one farm, one road, and one town street. Lock scope after the prototype and add content only after the core loop is proven fun.
- Consider a stylized art direction that is cheaper to produce while still cinematic through lighting.

---

## 4. 30-Day Prototype Milestone Plan

**Goal:** Prove that the core loop (plant → harvest → load → drive → sell → return), the tank-control driving, and the crane camera feel good and peaceful.

**Week 1 (Days 1–7): Foundation, camera, and on-foot movement**
- UE5 project setup, source control (local or private), and World Partition landscape blockout: farm, road, lake, town site.
- Crane camera rig: tilt angle, follow lag, zoom by state, optional rotation.
- Farmer on foot: move, interact, pick up and carry one crate.
- Basic Lumen + golden-hour lighting pass and valley fog test.
- **Deliverable:** Walk around the greybox farm with the crane camera.
- **Done when:** The camera feels cinematic and readable, and carrying and dropping a crate works.

**Week 2 (Days 8–14): Truck driving and fatigue fade**
- Red truck placeholder with tank controls (custom arcade pawn), enter/exit vehicle.
- Camera behavior while driving: pull-back, keeping the truck in frame.
- Road spline from farm to town with a scenic stretch.
- Fatigue timer/distance trigger: warning cue, fade to black, wake up in bed, truck reset, cargo kept.
- **Deliverable:** Drive the route to town and back; trigger the "drove home tired" fade.
- **Done when:** Driving feels pleasant and controllable to outside testers, and the fade reads as gentle, not punishing.

**Week 3 (Days 15–21): Farming, truck-bed inventory, and selling**
- Planting plots, growth stages (timer or day-based), watering, harvesting into crates. Include at least 2 crops (e.g., tomatoes and one vegetable).
- Truck-bed slot grid: place and remove crates physically.
- Town market stall: unload crates, sell, simple money counter.
- Optional: one firewood interaction (split and stack) or egg collection as a second goods source.
- **Deliverable:** A full loop from planting to selling and returning.
- **Done when:** A player can complete 3 loops in a row without help or blockers, and loading the truck feels satisfying.

**Week 4 (Days 22–30): Feel, atmosphere, and playtest**
- Lighting and audio polish: golden hour, fog, ambient sound, crate and engine sounds.
- One scenic pull-off with a camera drift.
- Simple day cycle so the fade-to-bed leads into a new morning.
- Placeholder cow or chickens only if time allows. Otherwise skip them.
- Performance check against the target spec. Fix major hitches.
- Playtest with 5+ target-audience players (adults who like cozy games). Record where they smile, get confused, or get bored.
- Capture a short gameplay video.
- **Deliverable:** A 10–15 minute playable prototype and a short capture.
- **Done when:** Most testers finish several loops voluntarily, describe the drive as relaxing, and the build runs at the target frame rate on the target hardware. Write down what to keep, cut, or change for pre-production.

**Buffer:** Days 29–30 are for fixes and the write-up.
