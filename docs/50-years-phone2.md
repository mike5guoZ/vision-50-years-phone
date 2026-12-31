---
title: "50-years-phone?"
date: 2026-12-30
---
# Where the project stands

[Contents](index.md) · [part-2.md →](part-2.md)

> The current position. Everything here reflects the design after the architecture was reversed, and supersedes anything that contradicts it elsewhere in this document.

# x

**50 Years Phone**

Aerospace Software-Defined Architecture

*Introduction & Design Rationale*

Open-Source · Community-Driven · Hardware-Agnostic

March 2026

## Strategic rethink: the AI Device Doctor as the market-first Phase 1

Multiple independent reviews of this project converge on one conclusion: the strongest near-term product is not a new operating system, not even an Android optimiser framed as such, but an AI Device Doctor — a tool that tells a user, in plain language, what is wrong with their device and fixes it with their confirmation. This section adopts that market-first reframing for Phase 1, aligns it with the Microsoft Settings-agent (Settings MU) model, and resolves the single hardest technical question underneath it: how a non-root app actually gains the permission to act.

***The most compelling sentence already in this document may be the whole product: no more hunting through Settings. People do not buy operating systems — they buy solutions to ‘why is my phone slow?’ The Phase 1 product is the AI that answers that question and fixes it, on the phone they already own.***


### The reframing: from architecture-first to market-first

The document has, until now, been organised architecture-first — the five-layer governor stack, the two-layer agent OS, the governance spine. That is the right engineering foundation, but it is the wrong lead for the market. Users do not experience an architecture; they experience a slow, hot, or full phone and do not know why. The reframing keeps the entire architecture intact but changes what is presented first: a diagnosis, in plain English, of what is wrong. Every capability already documented becomes the engine beneath a single, understandable promise.


| Architecture-first framing (engine) | Market-first framing (product) |
| --- | --- |
| Five-layer AI governor stack | ‘Your device tells you what’s wrong and fixes it with one tap’ |
| ADDS telemetry and temporal causality | ‘TikTok’s background service caused 142 wake-ups last hour, cutting battery 18%’ |
| ZeroClaw cgroup governance | The one-tap fix that actually holds, instead of a fake ‘boost’ |
| Hermes natural-language control | ‘Ask your device: why is my phone hot?’ — no menu hunting |
| Phone World Model prediction | ‘Your battery will likely need replacing within 5 months’ |
| Evidence ledger and white-box execution | ‘Here is exactly what I changed, and how to undo it’ |


### The Settings MU parallel: what to copy and where to win

Microsoft’s Settings agent (The section "[Microsoft’s built-in AI agents: the settings agent and Predictive Health](technical-reference-part-2.md#microsofts-built-in-ai-agents-the-settings-agent-and-predictive-health)") is the clearest existing model for this product: a user states an intent in natural language and an on-device model finds and, with permission, applies the setting. The AI Device Doctor is the same interaction pattern — intent in, verified action out, user confirms — applied to device health rather than individual settings, and crucially applied to the old hardware Microsoft’s Copilot+ requirement excludes. The product should copy the interaction model and win on inclusivity, transparency, and longevity focus.


| Dimension | Microsoft Settings agent | AI Device Doctor (V50YP) |
| --- | --- | --- |
| Interaction | Natural-language intent → setting change with permission | Same pattern — intent → diagnosis → confirmed fix |
| Scope | Individual OS settings | Whole-device health: battery, storage, memory, thermal, apps |
| Hardware | Copilot+ PCs only (40+ TOPS NPU, 16GB) | Old phones and PCs — exactly the excluded hardware |
| Posture | Reactive to a stated intent | Proactive daily diagnosis + reactive questions |
| Openness | Closed, Windows-only | Open source, cross-platform, local-first |


### The diagnosis-first MVP sequence

The sharpest insight from the reviews is to begin with diagnosis, not fixing — like a doctor: diagnose, then treat. Diagnosis alone is valuable, is far lower risk (it changes nothing on the device), and builds the trust required before a user will allow the tool to act. The revised Phase 1 sequence:


| Step | What it does | Why this order | Risk |
| --- | --- | --- | --- |
| 1. AI Diagnosis (read-only) | Explains in plain English what is consuming battery, storage, memory, and causing heat — changes nothing | Delivers value and builds trust before touching anything · zero risk | None — read-only |
| 2. One-tap fixes | Clear cache, disable startup apps, remove duplicates, apply battery optimisation — each confirmed | Only after the user trusts the diagnosis do they let it act | Low — reversible, confirmed |
| 3. Automatic maintenance | Runs the safe subset nightly while charging, logs everything | Only after one-tap fixes have proven safe and useful | Low — bounded, logged |
| 4. Predictive maintenance | ‘Your battery will likely fail within 5 months — plan a replacement’ | Requires accumulated per-device history to be credible | None — advisory |

The morning Device Health Report is the recurring touchpoint: a short daily summary — battery health, storage, memory pressure, background app count, temperature, and a couple of suggestions. It creates a habit, surfaces problems before they become urgent, and does so without requiring the user to open Settings or ask anything. Nobody does this well today, which is precisely the opening.


### Resolving the hard question: how a non-root app gains permission to act

The reviews correctly identify that the honest technical blocker — raised sharply by developers — is that a non-root Termux script cannot clear OS-wide caches or apply system policies, because of Android sandboxing. This document already answered part of that with ADB-over-WiFi (The section "[The 50 Years Phone Phase 1 automation: complete implementation](technical-reference-part-2.md#the-50-years-phone-phase-1-automation-complete-implementation)"). The reviews add the missing piece: Shizuku, the standard framework for exactly this problem, which the consumer app should adopt rather than asking users to pair ADB manually each time.

Shizuku (github.com/RikkaApps/Shizuku, open source) lets a normal app use system APIs with ADB-level privileges without root. It works by starting a background service via app_process using an ADB session (wireless debugging or USB); compatible apps then call otherwise-blocked system APIs through that service. It preserves Play Integrity and does not modify the system, so banking apps and device warranty are unaffected. For a consumer AI Device Doctor, Shizuku replaces the manual pairing-code flow with a standard, one-time, well-understood setup that thousands of apps already use — cutting development complexity substantially.


| Permission approach | Capability | Friction | Best for |
| --- | --- | --- | --- |
| Termux only (no elevation) | Read /proc, own-app actions · cannot clear other apps’ caches | Low | Stage 0 telemetry only |
| ADB-over-WiFi (manual pairing) | System-wide cache clear, settings, package control | Medium · re-pair after reboot | Stage 1 scripts (The section "[The 50 Years Phone Phase 1 automation: complete implementation](technical-reference-part-2.md#the-50-years-phone-phase-1-automation-complete-implementation)") |
| Shizuku framework | Same ADB-level system APIs, via a clean app integration | Low-medium · standard one-time setup | Stage 3 consumer app |
| Root | Everything | High · excludes most users · breaks banking apps | Not the target — avoid |

The honest capability boundary, stated plainly for developers and users alike: Shizuku grants ADB-level privileges, not root. It acts as a controlled proxy to system services using the same permissions ADB itself receives. Every Shizuku-enabled app still runs as a normal sandboxed app — it cannot escape its sandbox, read other apps’ private data, or override a restriction enforced at the framework level. This is exactly the right honest framing for the project: meaningful non-root maintenance is possible and Shizuku makes it practical, but it is bounded, and the boundary should be stated rather than glossed over.

**Time-sensitive risk to track: Google is evaluating restricting local ADB**
- As of July 2026, an ADB maintainer at Google publicly noted the team is evaluating restricting local ADB connections to curb abuse · this is a comment on an open issue, not an announcement, with no confirmed date
- If implemented, it could break the on-device ADB workflow that both wireless-ADB scripts and Shizuku depend on
- Separately, from 2026 Google is tightening sideloading with developer identity verification — relevant to how V50YP is distributed
- Mitigation: keep the architecture channel-agnostic (The section "[Can the opencode approach work on old phones and old computers?](part-4.md#can-the-opencode-approach-work-on-old-phones-and-old-computers)") so the same governance works over ADB, Shizuku, or a future channel · do not hard-depend on one permission path · track the issue and keep the F-Droid and direct-APK routes open

### The competitive position of the AI Device Doctor


| Dimension | Android Settings | Ad cleaner apps | AI Device Doctor (V50YP) |
| --- | --- | --- | --- |
| Answers ‘why is it slow?’ | No · user hunts menus | No · fake boost | Yes · plain-English diagnosis |
| Enforcement depth | Passive toggles | Superficial killProcess (Android just restarts it) | Real cgroup + package policy via Shizuku/ADB |
| Privacy | Tied to Google/OEM | Ad networks + tracking | 100% local, open source |
| Prerequisites | Native | Native | No root, no PC (Shizuku) |
| Focus | Configuration | One-time ‘boost’ | Longevity + prediction |

**The rethink, decided**
- Lead with the AI Device Doctor: ‘your device tells you what’s wrong in plain English and fixes it with one tap’ — the market-first framing of the same architecture
- Copy the Microsoft Settings-agent interaction model (intent → verified action → confirm) and win on the old hardware Copilot+ excludes
- Sequence diagnosis first (read-only, zero risk, builds trust), then one-tap fixes, then nightly maintenance, then prediction
- Adopt Shizuku for the consumer app to gain ADB-level permissions without root or manual pairing — and state the honest boundary: ADB-level, not root, still sandboxed
- Track the Google local-ADB restriction proposal and keep the permission channel swappable so the product survives if one path closes
- The morning Device Health Report is the habit-forming touchpoint nobody does well today

## Evidence base and precise problem framing: what is proven, what is vision

Every claim this document makes falls into one of two categories: established evidence, or forward-looking vision. Conflating the two is the single most damaging mistake a technical founder can make in front of investors, academic reviewers, or the open-source community. This section separates them explicitly, provides the peer-reviewed and journalistic evidence base for the problem, and corrects one term used earlier in this document that is not defensible.


### Terminology correction: software-driven obsolescence, not planned obsolescence

Earlier drafts of this document used the term ‘planned obsolescence’. That term is contested and, more importantly, implies deliberate intent by app developers and manufacturers to render older devices unusable. That intent is rarely demonstrable and asserting it weakens rather than strengthens the argument. Application growth is more accurately attributed to accumulating features, increasing AI capability, stricter security requirements, and development-cost decisions that lead teams to drop support for older API levels. The result is identical for the user — a functional phone becomes unusable — but the mechanism is emergent rather than conspiratorial.


| Term | Meaning | Defensible? | Use in this document |
| --- | --- | --- | --- |
| Planned obsolescence | Deliberate design to force replacement | No · requires proving intent · contested | Removed · replaced throughout |
| Software-driven obsolescence | Software growth outpaces hardware, rendering it unusable | Yes · observable and measurable | Primary term used |
| Software aging | Gradual performance degradation and resource exhaustion over runtime | Yes · established academic term with peer-reviewed literature | Used for the technical mechanism |
| Aging-related bugs (ARBs) | Memory leaks, fragmentation, stale threads that accumulate over time | Yes · formal term in software reliability engineering | Used for root-cause analysis |

***Software should adapt to hardware — not force hardware replacement. AI can make that possible. This is the core 50 Years Phone thesis, stated in a form that claims a vision without asserting an unproven fact.***


### The peer-reviewed foundation: Android software aging is proven and mitigable

The strongest academic support for the 50 Years Phone thesis is Cotroneo, Iannillo, Natella, and Pietrantuono, ‘A Comprehensive Study on Software Aging across Android Versions and Vendors’, published in Empirical Software Engineering, volume 25, issue 5, pages 3357–3395 (2020), preprint arXiv:2005.11523. This paper is important to 50 Years Phone for three specific findings, each of which maps directly onto a design decision in this document.


| Paper finding | What it proves | 50 Years Phone design implication |
| --- | --- | --- |
| Software aging systematically causes a gradual loss of responsiveness perceived by the user, and an unjustified depletion of physical memory | The slowdown users report is real, measurable, and systematic — not perception or user error | Validates the entire premise · ADDS measures exactly these two signals: responsiveness and available RAM |
| Aging trends differ by workload factors, running application type, and vendor customisation | There is no single universal fix · the correct intervention is device-specific and usage-specific | Validates the per-device model approach · Hermes MEMORY.md and the Phone World Model learn this device's own aging profile |
| Bloated Java containers are a significant contributor to software aging | The root cause is identifiable at the container/process level, not diffuse | Validates ZeroClaw's cgroup-level and process-level governance as the correct intervention layer |
| It is feasible to mitigate aging through a micro-rejuvenation solution at the container level | Targeted restart of specific components works — full device reset or replacement is unnecessary | This is the single most important finding · it is peer-reviewed proof that the 50 Years Phone intervention model is sound |

The fourth finding deserves emphasis because it is the academic validation of the entire product. The paper demonstrates that software aging can be mitigated by cleaning up or restarting selected components rather than the whole Android device. 50 Years Phone is, in engineering terms, an automated, continuous, AI-scheduled micro-rejuvenation system. The academic literature established that targeted rejuvenation works. 50 Years Phone productises it, automates the decision of what to rejuvenate and when, and adds predictive scheduling via the Phone World Model. The novelty is not the mechanism — it is the autonomy, the per-device personalisation, and the prediction.


### The supporting evidence base

Four categories of source support the problem statement. Each is cited for what it actually establishes, not overstated.


| Source | Type | What it establishes | What it does NOT establish |
| --- | --- | --- | --- |
| Cotroneo et al. (2020), Empirical Software Engineering / arXiv:2005.11523 | Peer-reviewed academic | Android software aging is systematic, measurable, vendor-dependent, and mitigable via container-level micro-rejuvenation | That AI is required or superior for this · the paper's mechanism is deterministic |
| Wired — ‘Don’t Blame Apple For Your Slow iPhone. Blame Apps’ | Journalism | Apps continuously add features and consume more CPU, memory, and storage · slowdown attributable to apps not manufacturer throttling | Any claim about deliberate manufacturer intent |
| Wired — DeepMind / Android Adaptive Battery | Journalism | AI is already used in production to predict app usage and limit background activity · real precedent exists | That existing AI solves the problem · Adaptive Battery is rule-assisted and not predictive of device health |
| Industry app-size and API-level data | Observational | Apps grow in size and drop support for older API levels over time | That this is coordinated or intentional |


### The claim ledger: proven versus vision

This is the discipline that should govern every public statement, pitch deck, and README the project produces. Claims in the left column can be asserted as fact with citation. Claims in the right column must always be framed as the project’s belief, hypothesis, or goal.


| PROVEN — assert with citation | VISION — frame as belief or goal |
| --- | --- |
| Android software aging causes measurable responsiveness loss and memory depletion (Cotroneo et al. 2020) | AI can reverse software-driven obsolescence at scale across billions of devices |
| Targeted container-level rejuvenation mitigates aging without device replacement (Cotroneo et al. 2020) | An autonomous agent can decide what to rejuvenate and when, better than a fixed rule |
| Bloated Java containers are a significant aging contributor (Cotroneo et al. 2020) | A per-device world model can predict aging trajectories weeks in advance |
| Apps grow more resource-intensive over time (Wired, observational data) | AI can generate lightweight UI substitutes for heavy applications |
| AI is already used for mobile resource prediction in production (Adaptive Battery) | An AI compatibility layer can map new APIs onto older Android versions |
| Phone processors retain server-competitive compute after retirement (Google/UCSD 2026, The section "[Google phone cluster computing, Asahi Linux, and the reuse-vs-longevity thesis](part-2.md#google-phone-cluster-computing-asahi-linux-and-the-reuse-vs-longevity-thesis)") | Phones can remain useful for 50 years with continuous AI governance |

**The four concepts that must not be presented as shipped capability (maturity varies — see The section "[The four capabilities: maturity assessment and the assembly strategy](#the-four-capabilities-maturity-assessment-and-the-assembly-strategy)")**
- AI runtime optimisation — the underlying tooling is mature (R8, TFLite, ONNX Runtime Mobile) but an agent that analyses a third-party app at runtime and disables unused modules does not exist as a product
- AI compatibility layer — automatically translating newer Android APIs to run on older versions · no mature product exists · technically very hard · state it as a research goal only
- AI UI compression — the A2UI protocol and Flutter GenUI now provide real foundations, but compressing an existing third-party app’s UI without cooperation remains legally and technically fraught
- AI cloud proxy — the streaming pattern is proven at scale by cloud gaming, but replacing a specific app depends on third-party API access that providers may refuse

### The corrected core positioning statement

The problem statement and the solution statement should be separated by a clear epistemic boundary. The problem is evidenced. The solution is the project’s thesis. The recommended public framing, in three lengths:


#### Long form (for the whitepaper and investor materials)

As mobile applications become larger and more resource-intensive, millions of otherwise functional smartphones slow down — not because the hardware has failed, but because the software has outgrown it. Peer-reviewed research confirms that Android software aging systematically degrades responsiveness and depletes memory, and that this degradation can be mitigated through targeted component-level rejuvenation rather than device replacement. 50 Years Phone builds on that finding: we believe an on-device AI governor can continuously optimise resource use, predict degradation before users perceive it, and adapt software to existing hardware — instead of forcing users to buy new devices.


#### Short form (for the README and Show HN post)

Phones don’t wear out — software outgrows them. 50 Years Phone is an open-source AI governor that keeps your existing Android phone fast, cool, and healthy, so it stays useful for years longer.


#### Slogan

***Software should adapt to hardware — not force hardware replacement. AI can make that possible.***

**Why this framing discipline is a competitive advantage, not a limitation**
- It survives technical scrutiny · a reviewer who checks the citations finds them accurate, which builds trust in every other claim the project makes
- It is investor-credible · sophisticated investors discount founders who present vision as fact · they reward founders who cite evidence and label hypotheses clearly
- It is academically defensible · the Cotroneo et al. finding on micro-rejuvenation gives the project a peer-reviewed foundation almost no consumer product has
- It protects against the Nokia failure mode (The section "[Nokia AI feature phones: the low end and the lesson](part-3.md#nokia-ai-feature-phones-the-low-end-and-the-lesson)") · AI presented as a marketing claim gets dismissed · AI presented as a measured intervention gets adopted
- It defines the research agenda · everything in the vision column is a roadmap item with a clear success criterion: move it to the proven column with data

## The four capabilities: maturity assessment and the assembly strategy

The section "[Evidence base and precise problem framing: what is proven, what is vision](#evidence-base-and-precise-problem-framing-what-is-proven-what-is-vision)" correctly separated proven evidence from forward-looking vision, but treated the four future capabilities as uniformly unproven. That is too blunt. A more accurate assessment shows the four capabilities sit at very different maturity levels, and — critically — that the underlying component technologies for two of them are already mature and production-proven. The integrated product does not exist. The parts largely do. That distinction changes the 50 Years Phone build strategy from invention to assembly, which is a substantially lower-risk position.

***No fully mature commercial product delivers all four capabilities together. But the components for two of the four are production-grade today. 50 Years Phone’s real task is integration and orchestration — not inventing new science.***


### Maturity assessment across the four capabilities


| Capability | Maturity | Existing mature components | Value for legacy phones | What is genuinely missing |
| --- | --- | --- | --- | --- |
| AI runtime optimisation | High | Android R8 optimiser · TensorFlow Lite · ONNX Runtime Mobile · MediaPipe · Google ML Kit · Apple Core ML · edge AI runtimes | High | An agent that applies these to a third-party app it did not build · today these are developer-side build tools |
| AI compatibility layer | Low to medium | AndroidX · Support Library · API-level checks · Waydroid · Anbox · app virtualisation containers | Very high | AI-assisted automatic adaptation of new APIs onto old systems · essentially research-stage |
| AI UI compression | Medium | A2UI protocol v0.9 (Google, framework-agnostic, a2ui.org) · Flutter GenUI SDK · React/Lit/Angular renderers | High | Compressing an existing third-party app’s UI without that app’s cooperation |
| AI cloud proxy | Relatively high | Cloud gaming at scale: Amazon Luna · NVIDIA GeForce Now · Microsoft xCloud · PWA patterns · Firebase + Vertex AI | High | Per-app decisioning about what runs locally versus in the cloud, driven by device health |

The two capabilities with the highest maturity — runtime optimisation and cloud proxy — are the ones 50 Years Phone can build on immediately. The two with the lowest maturity — the compatibility layer and UI compression — have the highest potential value for legacy phones, which is precisely why they are unsolved. The compatibility layer in particular is rated very high value and low maturity: that combination defines the largest genuine research opportunity in this document.


### A2UI: the generative UI foundation that did not exist a year ago

The most significant change to the UI compression outlook is A2UI (Agent-to-UI), an open framework-agnostic specification developed by Google for declaring generative user interfaces across web, mobile, and desktop. Version 0.9 of the specification is published at a2ui.org with official React, Flutter, Lit, and Angular renderers, and an Agent SDK available for Python. The Flutter GenUI SDK builds on A2UI, and its package downloads rose approximately 500% in the first months of 2026. Google I/O 2026 featured a session titled ‘Flutter + A2UI = GenUI’, described as the most architecturally significant Flutter announcement of that release cycle.

The architectural detail that matters most for 50 Years Phone: in Google DeepMind’s Visual Layout experiment, the AI did not generate the interface from scratch. It was given a predefined widget catalog of higher-level templates that already contained human-authored business logic, and the AI’s job was to compose them. This is exactly the white-box execution model 50 Years Phone specified in The section "[White-box AI execution system: the architecture for verifiable agents](part-5.md#white-box-ai-execution-system-the-architecture-for-verifiable-agents)" — the AI proposes a composition from a pre-approved, human-authored vocabulary; it does not author arbitrary behaviour. Two independent teams arrived at the same safety architecture. That convergence is strong validation of the design.

The honest caveat, stated by the Flutter team itself: GenUI is experimental and in alpha, the API is expected to change, and A2UI at v0.9 is still evolving. The correct framing for late 2026 is that this is a technology to prototype and experiment with, not one on which to build a frozen production surface. For 50 Years Phone this means A2UI belongs in the Phase 2 research track, not the Phase 1 shipping product — but it is no longer speculative. There is a protocol, there are renderers, and there is a working reference architecture.


### The most viable path: what 50 Years Phone should actually build

Combining the maturity assessment with the 50 Years Phone architecture produces a concrete, staged build strategy. The pattern is: heavy applications execute in the cloud, a lightweight local interface is composed on-device, and a local AI agent decides which functions run where based on real device health telemetry from ADDS.


| Stage | Capability used | What 50 Years Phone builds | Risk |
| --- | --- | --- | --- |
| Phase 1 (now) | None of the four — pure governance | ADDS telemetry + ZeroClaw cgroup governance + Hermes control · the shipping product | Low · all components proven |
| Phase 2a | AI cloud proxy (high maturity) | Cloud offload decisioning: ADDS detects thermal or RAM pressure, agent routes heavy tasks to cloud execution, phone renders only the result | Low-medium · pattern proven by cloud gaming |
| Phase 2b | AI runtime optimisation (high maturity) | On-device model quantisation and dynamic precision selection for the Phone World Model itself · apply mature edge-AI runtimes to V50YP’s own inference | Low · uses tools as designed |
| Phase 3a | AI UI compression (medium maturity) | A2UI-based lightweight interfaces for the web app hub · agent composes from an approved widget catalog for elder-friendly, low-resource rendering | Medium · A2UI is alpha · expect churn |
| Phase 3b | AI compatibility layer (low maturity) | Research track only · container-based execution of older app versions with agent-assisted adaptation | High · genuine research · do not promise |

The critical sequencing insight: 50 Years Phone should build in descending order of component maturity, not in order of conceptual appeal. The compatibility layer is the most exciting idea and the least buildable. The cloud proxy is the least novel idea and the most immediately deliverable. Phase 1 requires none of the four capabilities at all — which is exactly why Phase 1 can ship now while the research tracks mature.


### Where 50 Years Phone actually differentiates

Since the component technologies are largely available to anyone, the defensible position cannot be the components themselves. It is the orchestration layer that decides, per device and per moment, which capability to apply. That decision requires exactly what 50 Years Phone has and no component vendor has: continuous per-device health telemetry and a learned model of this specific device’s degradation profile.


| Question the orchestrator answers | What it needs | Who else has this? |
| --- | --- | --- |
| Should this task run locally or in the cloud right now? | Live thermal, RAM, battery, and network state · ADDS | Cloud gaming services decide by network only, not device health |
| Which model precision should the on-device inference use? | Device compute profile and current thermal headroom | Edge AI runtimes expose the controls but nothing drives them adaptively |
| Is this app worth installing on this specific phone? | This device’s historical response to similar apps · Phone World Model | No product does this · app stores show ratings, not device fit |
| Should the UI be rendered full or compressed for this user? | Device capability plus user accessibility needs | A2UI enables the rendering · nothing decides when to invoke it |
| What should be rejuvenated tonight, and what left alone? | Container-level aging signals (per Cotroneo et al.) | Academic work proved feasibility · no product automates the decision |

***The four capabilities are increasingly commodity. The orchestration — deciding which to apply, to what, and when, based on this specific device’s measured health — is the product. That is what ADDS, ZeroClaw, and the Phone World Model exist to do.***

**The corrected strategic position**
- No integrated product delivers all four capabilities · the market gap is real
- But the components are not all missing · runtime optimisation and cloud proxy are production-grade today, and A2UI now gives UI compression a real foundation
- This reframes 50 Years Phone from invention to assembly plus orchestration — a substantially lower-risk engineering position
- Build in descending order of component maturity: governance first (Phase 1, needs none of the four), then cloud proxy, then runtime optimisation, then UI compression, and compatibility layer as research only
- The durable advantage is the per-device health model that decides which capability to apply and when — no component vendor has device-level telemetry, and no academic result has been productised into an autonomous decision layer

## Microsoft Mu as the blueprint: building a small settings model for old phones

Microsoft’s Mu model is the single most instructive existing system for the 50 Years Phone Device Doctor, because it is a shipping, documented proof that a tiny on-device language model can turn natural language into precise system actions. This section verifies what Mu actually is, answers the four questions it raises — can the task be done without AI, does it transfer to phones, does a phone equivalent exist, and how would one be trained — and establishes the critical point that a Mu-class model is not just possible but ideal for old phones.


### What Mu actually is (verified)

Mu is a 330-million-parameter transformer encoder-decoder small language model built by Microsoft to power the AI agent in Windows 11 Settings. It runs entirely on-device on the NPU, maps a natural-language request such as ‘make my mouse pointer bigger’ to a specific settings action, and applies it with permission. The verified performance figures from Microsoft and independent coverage:


| Mu property | Verified figure | Why it matters for 50 Years Phone |
| --- | --- | --- |
| Parameters | 330 million · encoder-decoder | Small enough to run on modest hardware — one-tenth the size of Phi-3.5-mini yet nearly comparable in this task |
| Architecture | Transformer encoder-decoder, ~2/3 encoder, 1/3 decoder (e.g. 32 encoder vs 12 decoder layers) | Encoder reads the input once; decoder emits only the short action code — the efficient shape for intent→action |
| Latency gain vs decoder-only | ~47% lower first-token latency, 4.7× higher decoding speed (on Qualcomm Hexagon NPU) | The efficiency comes from the architecture, not just the hardware |
| Throughput | Over 100 tokens/sec on NPU, up to 200 on some devices, sub-500ms response | Real-time interaction is achievable for a task-specific model |
| Training data | Fine-tuned on 3.6 million samples spanning hundreds of settings, scaled up from ~50 | Shows the data scale needed to go from a demo to production coverage |
| Efficiency techniques | Dual LayerNorm, RoPE, Grouped-Query Attention, weight sharing, 8/16-bit PTQ | A concrete, published recipe for building a small on-device action model |


### Can this be done without AI? Partly — and that is the design

The honest answer, which aligns with the proven-versus-vision discipline of The section "[Evidence base and precise problem framing: what is proven, what is vision](technical-reference-part-2.md#evidence-base-and-precise-problem-framing-what-is-proven-what-is-vision)", is that some of the work can be done without AI and some cannot. Simple threshold rules — if battery below 20% enable saver, if storage above 90% recommend cleanup — need no model at all, and Android and Windows already ship many of them. What rules cannot do is map an intent expressed in unpredictable natural language to the right action. Keyword search fails on ‘my eyes hurt at night’ when the setting is called Night Light. That semantic gap is the entire reason Mu exists: Microsoft tried a Phi LoRA model first and it was too slow, so they built a custom small model to hit the sub-500ms target while still understanding language diversity.

***The correct 50 Years Phone design is a hybrid: deterministic rules for the deterministic cases (they are free, fast, and safe), and a small language model only for the natural-language intent-to-action mapping that rules cannot do. This is the same cheapest-first principle used for skill learning in The section "[The skill-learning data strategy: where the agent actually learns from](part-4.md#the-skill-learning-data-strategy-where-the-agent-actually-learns-from)" — do not spend a model where a rule suffices.***


### Does the idea transfer to phones? Yes — phones are a better fit

The Mu pattern transfers directly to mobile, and Microsoft’s own results point to it: the encoder-decoder latency gains were measured on a Qualcomm Hexagon NPU, a mobile AI accelerator. Phones suffer worse settings fragmentation than desktops — options are scattered across OS menus, developer options, and each app’s own settings — so the value of a natural-language intent layer is higher. The three levels of control the Device Doctor should target:


| Level | Scope | Example | Mechanism |
| --- | --- | --- | --- |
| 1. System settings | OS-level toggles | ‘make the screen dimmer at night’ → Night Light on | settings put · via Shizuku/ADB |
| 2. App settings | Per-app configuration | ‘stop Slack alerts after 8pm’ → app quiet hours | App Intents (iOS) / App Actions (Android), or UI automation |
| 3. Cross-app reasoning | Multi-service root-cause diagnosis | ‘phone is hot’ → finds Instagram upload + Photos sync + camera indexing running together, reduces all | ADDS correlation + coordinated fix |
|  |  |  |  |

Level 3 is where 50 Years Phone goes beyond Mu. Mu maps one intent to one setting. It does not perform multi-service diagnosis — it does not reason that the phone is hot because three sync services and an indexer are running at once. That cross-service root-cause reasoning is the Device Doctor’s differentiator, and it is why the product is an AI operating engineer, not merely a settings navigator (The section "[Strategic rethink: the AI Device Doctor as the market-first Phase 1](#strategic-rethink-the-ai-device-doctor-as-the-market-first-phase-1)").


### Is there a Mu-like model on phones already?

Not as a single named, settings-dedicated model like Mu, but the pieces exist. Several on-device models on phones perform Mu-like intent-to-action work internally.


| Model / framework | Developer | Size | Role |
| --- | --- | --- | --- |
| Gemini Nano (in AICore) | Google | ~1.8B–3.25B | On-device intent parsing and system routing on Pixel and some Samsung |
| Apple on-device model | Apple | ~3B | Powers Apple Intelligence and Siri → App Intents for system and app actions |
| Phi-3.5-mini / Phi-4-mini | Microsoft | 3.8B / 3B | ONNX/ExecuTorch tool-calling and JSON generation on mobile |
| SmolLM2-360M | Hugging Face | 360M | Almost exact Mu size · Apache 2.0 · best base for a Mu clone |
| Qwen2-0.5B / Qwen2.5-0.5B | Alibaba | 500M | Strongest tiny model · good tool-calling · fine-tunable |

The gap remains what it has been throughout this document: none of these is packaged as a longevity-focused device-health agent for old phones. Apple and Google target new flagship hardware with NPUs. The 50 Years Phone opportunity is a Mu-class model, fine-tuned for device-health intents, running on the old phones the flagship models ignore.


### Can it run on an OLD phone? Yes — small models are ideal for legacy hardware

This is the decisive point. Mu itself targets Copilot+ NPUs with 40+ TOPS, which old phones lack. But the sub-500M model class Mu belongs to is precisely what runs well on old phones without any NPU, on the CPU alone. The reasoning:


| Constraint on old phones | Why a Mu-class model fits | Concrete figure |
| --- | --- | --- |
| No NPU, only CPU + old GPU | 300–360M models run on the ARM CPU via llama.cpp or LiteRT, no NPU required | 20–40 tok/s on Snapdragon 835/845-era chips (with realistic lower estimates of 3–8 tok/s on the weakest 3–4GB devices) |
| Limited RAM (2–4GB) | A 300M model at INT4 needs only ~150–250MB RAM and ~200MB storage | Fits comfortably with Android overhead on a 3–4GB phone |
| Short outputs anyway | The model emits only a tiny JSON action, e.g. {‘setting’:‘wifi’,‘state’:false} | ~10 output tokens ≈ sub-500ms even at modest speed |
| Battery and heat from inference | Keep the model dormant in RAM; wake only on user query or a scheduled window | No continuous inference · negligible idle cost |
| Low Memory Killer terminates it | Run as a foreground service or anchor via Shizuku | Standard Android patterns |

***The counter-intuitive truth: the small model class that powers Mu is not a compromise for old phones — it is the ideal fit. A 360M model quantised to INT4 runs on the CPU of a six-to-eight-year-old phone with no NPU, uses under 250MB of RAM, and answers a settings intent in under half a second. The flagship 3B models cannot run there; the Mu-class 360M model can.***


### How to build the Device Doctor model: the practical pipeline

The build recipe, following Microsoft’s documented Mu approach but adapted for an old-phone device-health agent, is concrete and achievable by a small team. Do not pretrain from scratch — distill and fine-tune an existing tiny base.

```
Step A - Choose a tiny open base (do NOT pretrain from zero):
  SmolLM2-360M-Instruct  (closest to Mu size, Apache-2.0)
  or Qwen2.5-0.5B-Instruct  (strong tool-calling)
```

```
Step B - Collect device-health intent data:
  Crawl the actual Android settings keys per OS version.
  Build pairs:  natural language  ->  JSON action
  {"query":"my eyes hurt at night",
   "action":"Settings.System.NightLight","value":true}
  Generate 20+ paraphrases per intent + typo/slang noise.
  Start with 30-50 device-health actions, not hundreds.
```

```
Step C - Fine-tune with LoRA (low-rank adaptation):
  Train only the adapters on the intent->action dataset.
  50k-100k samples gives good precision for 50 intents.
```

```
Step D - Quantise and deploy on the phone:
  Convert to GGUF, quantise Q4_K_M (mandatory).
  360M Q4 ~= 200MB RAM.
  Run via MNN Chat or llama.cpp (CPU NEON), or
  MLC Chat (OpenCL on Adreno) for Snapdragon 600-series.
  Target: sub-500ms for a settings intent.
```

Two engineering refinements matter for old phones specifically. First, use decoder-only bases like SmolLM2 rather than replicating Mu’s encoder-decoder, because the mobile tooling (llama.cpp, MNN) supports decoder-only far better — Mu’s encoder-decoder advantage is real but hard to exploit without NPU-specific kernels. Second, add a hybrid tier: run a tiny intent classifier (a few megabytes) for the 90% of common, unambiguous queries at under 50ms, and fall back to the small language model only for ambiguous phrasing like ‘my eyes hurt at night’. This keeps the average response instant and the battery cost minimal.


### Where the Mu blueprint fits the 50 Years Phone architecture

Mu validates and sharpens the Device Doctor design from The section "[Strategic rethink: the AI Device Doctor as the market-first Phase 1](#strategic-rethink-the-ai-device-doctor-as-the-market-first-phase-1)". The small settings model is the natural-language front end of the Device Doctor; ADDS provides the telemetry it reasons over; ZeroClaw plus Shizuku is the execution bridge; and the cross-service diagnosis is the layer Mu does not have. The generations framing captures the ambition precisely.


| Generation | Capability | Example | Who has it |
| --- | --- | --- | --- |
| Gen 1 — Search | Find the setting | ‘where is Bluetooth?’ | Android/Windows settings search |
| Gen 2 — Action | Change the setting from intent | ‘turn off Bluetooth’ | Microsoft Mu · Apple/Google on-device |
| Gen 3 — Diagnosis | Root-cause analysis across services | ‘battery draining because Photos synced 23,000 images over cellular’ | Nobody yet — V50YP Device Doctor |
| Gen 4 — Autonomous repair | Coordinated fix + predicted outcome | ‘paused sync, limited 2 apps, ~3 hours battery regained’ | V50YP vision (The section "[Strategic rethink: the AI Device Doctor as the market-first Phase 1](#strategic-rethink-the-ai-device-doctor-as-the-market-first-phase-1)" sequence) |

**What the Mu blueprint gives 50 Years Phone**
- Proof that a 330M on-device model can map natural language to precise system actions in under 500ms — the Device Doctor front end is feasible
- A published, verified training recipe: distill a tiny base, fine-tune with LoRA on intent→JSON pairs, quantise, deploy — achievable by a small team
- The decisive old-phone insight: sub-500M models run on CPU-only legacy phones (INT4, ~200MB RAM, 20–40 tok/s) — ideal for exactly the hardware flagships ignore
- A concrete base recommendation: SmolLM2-360M or Qwen2.5-0.5B, decoder-only for mobile tooling, with a tiny classifier hybrid tier for speed
- The differentiator restated: Mu is Gen 2 (one intent, one setting) · the Device Doctor is Gen 3–4 (cross-service diagnosis and coordinated repair) — an AI operating engineer, not a settings navigator

## Practical MVP decisions: cleaners, security, the model, and the name

*Also on security and the privilege model: [Browser sandbox, capability security, and the AI-managed privilege model](part-5.md#browser-sandbox-capability-security-and-the-ai-managed-privilege-model); [App Store security, runtime governance, and AI-managed capability](part-5.md#app-store-security-runtime-governance-and-ai-managed-capability); [Security architecture: OS plus apps, OS plus browser, and Agent plus OS compared](part-5.md#security-architecture-os-plus-apps-os-plus-browser-and-agent-plus-os-compared); [OS security paradigms: App sandbox, Browser runtime, and Agent OS compared](part-5.md#os-security-paradigms-app-sandbox-browser-runtime-and-agent-os-compared); [App Store security, runtime governance, and the complete OS security architecture](part-5.md#app-store-security-runtime-governance-and-the-complete-os-security-architecture).*

This section answers four concrete build questions: whether the product should download or bundle free cleaner apps, whether it should include antivirus code, how to start the MVP with respect to AI (a new model, a rules app, or an existing small model), and what to call it. Each has a clear, defensible answer that follows from the principles established across this document — privacy-first, transparent, lean, and honest about capability.


### Should the product download or bundle free cleaner apps? No.

It is tempting to have the product install or wrap existing free cleaner apps, but this would undermine the entire 50 Years Phone value proposition. As documented in The section "[The US AI phone cleaner market, the Storage Guardian Agent, and the web-to-chat toolchain](technical-reference-part-2.md#the-us-ai-phone-cleaner-market-the-storage-guardian-agent-and-the-web-to-chat-toolchain)" and 87, the free-cleaner market is dominated by apps riddled with ads, trackers, exaggerated claims, and in some cases data-selling. Bundling them would import exactly the privacy and trust problems the project exists to solve. The product’s whole differentiator is that it is the transparent, local-first, ad-free alternative to those apps. Wrapping them would destroy that position on day one.


| Option | Verdict | Why |
| --- | --- | --- |
| Bundle / auto-install third-party free cleaners | No | Imports ads, trackers, and fake-cleanup behaviour · contradicts the privacy-first thesis |
| Recommend a specific commercial cleaner | No | Ties the project’s reputation to a product it does not control |
| Write the cleanup logic natively (Termux/ZeroClaw skills) | Yes | Full transparency, no ads, auditable, matches the whole positioning |
| Reuse open-source cleanup logic (e.g. SD Maid SE patterns) | Yes, with attribution | Open, auditable, license-compatible · build on proven open code, not on ad-supported apps |


### Should it include antivirus code? Use blocking, not a scanner.

Writing a real antivirus engine — signature scanning, heuristic malware detection, real-time file monitoring — is an enormous, specialised undertaking that a small team cannot do well, and doing it badly is worse than not doing it. The right lightweight security layer, consistent with the lean philosophy, is DNS-based blocking of malicious and malware domains, which needs no scanning engine, no root, and protects every app at once by stopping the connection before it is made.


| Security approach | Effort | Verdict for V50YP |
| --- | --- | --- |
| Build a signature/heuristic antivirus engine | Very high · specialised · easy to do badly | No — out of scope for a small team |
| DNS-based domain blocking (RethinkDNS-style, open blocklists) | Low · uses Android VPN service API, no root | Yes — the right lean security layer |
| Private DNS (DNS-over-TLS) to a filtering resolver | Very low · no VPN slot used | Yes — coexists with everything |
| Rely on Google Play Protect + user awareness | Zero · already present | Yes — complement it, do not duplicate it |

The coexistence rule matters: Android allows only one active VPN slot, so a VPN-based blocker conflicts with other VPN apps. Using Private DNS (DNS-over-TLS) pointed at a filtering resolver avoids that entirely and coexists cleanly with antivirus apps (which scan files, a different layer), with cleaners (a different function), and with the cross-UI agent (which works at the UI layer). The Device Doctor can even manage the DNS setting for the user as one of its intents. Open blocklists such as consolidated hosts lists and threat-domain lists supply the data; the product supplies the transparent on/off control.

**What the product must never do in the name of security**
- Never write, bundle, or distribute anything that scans, modifies, or exfiltrates other apps’ private data — that is the behaviour the project condemns in ad-supported cleaners
- Never claim antivirus protection it does not provide — DNS blocking reduces exposure to known-bad domains, it is not a malware scanner, and the difference must be stated honestly
- Never route the user’s DNS or traffic through a server the project controls without explicit, revocable consent — self-hosted or user-chosen resolvers only

### How to start the MVP: rules first, model much later

The most important decision is what NOT to do first: do not start by training a new AI model. That is the hardest, slowest, most expensive path and it is unnecessary for a valuable MVP. The correct sequence moves from zero-AI rules, to an existing small model used as-is, to a fine-tuned small model — and only ever fine-tunes, never pretrains from scratch. Each stage ships value before the next begins.


| Stage | What it is | AI involved? | Effort | Ships value? |
| --- | --- | --- | --- | --- |
| MVP: Rules app | Deterministic threshold rules + transparent diagnosis: storage %, battery, RAM, thermal, background-app count, with one-tap fixes | None | Days | Yes — this alone is a useful Device Doctor |
| V2: Existing small model, as-is | Drop in SmolLM2-360M or Qwen2.5-0.5B (Q4) for natural-language intent → action, no training | Yes, off-the-shelf | Weeks | Yes — adds 'ask in plain language' |
| V3: Fine-tuned small model | LoRA fine-tune the small model on device-health intents (The section "[How to build the Device Doctor model: the practical pipeline](#how-to-build-the-device-doctor-model-the-practical-pipeline)") | Yes, fine-tuned | 1–3 months | Yes — better accuracy, more intents |
| Never | Pretrain a new model from scratch | — | — | No — unnecessary, do not do this |

***Start with the rules app. A transparent diagnostic that reads battery, storage, RAM, thermal, and background apps and offers confirmed one-tap fixes needs NO AI at all, ships in days, and is already more useful and honest than most cleaners in the market. Add a small open-source model only when the rules app has real users. Never train a model from scratch — fine-tune an existing tiny one when the time comes.***

This sequence is the same cheapest-first discipline used for skill learning (The section "[The skill-learning data strategy: where the agent actually learns from](part-4.md#the-skill-learning-data-strategy-where-the-agent-actually-learns-from)") and for the four capabilities (The section "[The four capabilities: maturity assessment and the assembly strategy](technical-reference-part-2.md#the-four-capabilities-maturity-assessment-and-the-assembly-strategy)"). The rules handle the deterministic majority. The small model handles only the natural-language intent mapping that rules cannot. The reason to reach for AI at all is not to look advanced — it is that keyword matching genuinely fails on phrasings like ‘my eyes hurt at night’ (The section "[Can this be done without AI? Partly — and that is the design](#can-this-be-done-without-ai-partly--and-that-is-the-design)"). Until the product has users who hit that limit, the rules app is the right MVP.


#### The concrete first build

```
MVP (rules only, no AI) - ships in days:
  1. Read: storage %, RAM, battery temp, background app count,
     battery health (via Termux:API / Shizuku / public APIs).
  2. Diagnose in plain English:
     'Storage 94% full. 18 apps auto-start. Google Photos
      syncing. Battery health 83%.'
  3. Offer confirmed one-tap fixes:
     clear cache, limit background, disable auto-start.
  4. Morning Device Health Report (the habit touchpoint).
```

```
V2 (add existing small model, no training):
  Drop in SmolLM2-360M-Instruct Q4 via MNN or llama.cpp.
  Map free-text questions -> the SAME rule actions above.
  'why is my phone hot?' -> run the thermal diagnosis.
```


### The name

Naming is the user’s decision, but a few principles help. It is worth separating two things: the project/movement name and the app/product name. The project can keep its mission-driven name; the app the user installs benefits from being short, benefit-led, and easy to say. ‘50 Years Phone Setting’ is a strong movement name but a long, slightly awkward app name (and ‘Setting’ reads better as ‘Settings’). ‘Setting For Me’ is warm and captures the ‘no more hunting through Settings’ idea, though it is a little generic. Three naming directions, each defensible:


| Direction | Example names | Conveys | Trade-off |
| --- | --- | --- | --- |
| Doctor / health metaphor | Device Doctor · Phone Doctor · PhoneHealth | Diagnosis-first, the strongest tested message (The section "[Strategic rethink: the AI Device Doctor as the market-first Phase 1](#strategic-rethink-the-ai-device-doctor-as-the-market-first-phase-1)") | ‘Doctor’ is used elsewhere · check app-store collisions |
| Settings-replacement | Setting For Me · Ask My Phone · Just Ask | The 'no more hunting through Settings' benefit | More generic · harder to trademark |
| Mission / longevity | 50 Years Phone · Longevity · KeepAlive | The anti-e-waste mission | Less obvious what it does day to day |

A common and effective pattern is to combine them: keep 50 Years Phone as the umbrella project and mission, and give the app a short benefit-led name under it. For example, ‘Device Doctor by 50 Years Phone’, or ‘Setting For Me — a 50 Years Phone app’. This keeps the mission narrative that resonates with the open-source and environmental communities (The section "[The execution path for a single founder](technical-reference-part-2.md#the-execution-path-for-a-single-founder)") while giving ordinary users a name that instantly says what the app does. The diagnosis-first ‘Doctor’ framing tested strongest in the reviews because it promises understanding, not just cleanup — but the final choice, including ‘Setting For Me’, is a reasonable one and belongs to the project owner.

**The four decisions, answered**
- Cleaner apps: do NOT bundle or download third-party free cleaners · write the cleanup logic natively or reuse open-source code · the transparency IS the product
- Antivirus: do NOT build a scanner · use lightweight DNS-based domain blocking (Private DNS or open blocklists), which coexists with antivirus, cleaners, and the agent · state honestly that it is blocking, not scanning
- AI model: start with a RULES app (no AI, ships in days) · add an existing small open-source model (SmolLM2-360M / Qwen2.5-0.5B) only when there are users · fine-tune later · never pretrain from scratch
- Name: keep 50 Years Phone as the mission umbrella · give the app a short benefit-led name · 'Device Doctor' tested strongest, 'Setting For Me' is a reasonable warm alternative · the choice is yours

## Correction to the section "[TuriX-CUA and the mobile computer-use agent gap](technical-reference-part-2.md#turix-cua-and-the-mobile-computer-use-agent-gap)" and 81: open-source mobile agents now exist

The section "[Building a mobile computer-use agent: the on-device VLM implementation path](technical-reference-part-2.md#building-a-mobile-computer-use-agent-the-on-device-vlm-implementation-path)" of this archive opens by citing the gap identified in the section "[TuriX-CUA and the mobile computer-use agent gap](technical-reference-part-2.md#turix-cua-and-the-mobile-computer-use-agent-gap)" - "no open-source mobile computer-use agent exists" - and states that a mobile CUA running fully on-device and privacy-first "does not exist anywhere in open source." The unqualified form of that claim is now false and must be corrected. The qualified form, which appears later in the same section, mostly survives. The difference between the two is the whole of this project's remaining position, so it is worth being exact.


### What the two claims actually say


| **Claim as written in the archive** | **Status now** |
| --- | --- |
| The section "[TuriX-CUA and the mobile computer-use agent gap](technical-reference-part-2.md#turix-cua-and-the-mobile-computer-use-agent-gap)", carried into 81: "no open-source mobile computer-use agent exists" | FALSE. Several exist, are published under permissive licences, and are usable today. |
| The section "[Building a mobile computer-use agent: the on-device VLM implementation path](technical-reference-part-2.md#building-a-mobile-computer-use-agent-the-on-device-vlm-implementation-path)": a mobile CUA that understands the screen, plans actions and executes them via touch, "running fully on-device and privacy-first, does not exist anywhere in open source" | MOSTLY FALSE as to existence, but the "fully on-device" part is still not demonstrated for the phone itself. See 102.3. |
| The section "[Building a mobile computer-use agent: the on-device VLM implementation path](technical-reference-part-2.md#building-a-mobile-computer-use-agent-the-on-device-vlm-implementation-path)": "No open-source mobile computer-use agent exists that is local-first, privacy-preserving, and governed by a deterministic safety layer" | STILL ACCURATE. No project found pairs a mobile agent with a deterministic, enumerable safety gate. This is the sentence to keep. |


> **Rewrite the unqualified sentences and keep the qualified one. The honest 2026 position is: open-source mobile agents exist; open-source mobile agents governed by a deterministic safety layer do not. The opportunity moved from "nobody has built an agent" to "everybody built the agent and nobody built the governor."**
>


### The projects, with what was verified


| **Project** | **What it is** | **Verified** | **Not verified** |
| --- | --- | --- | --- |
| GELab-Zero (stepfun-ai) | A 4B-parameter GUI agent model plus execution infrastructure. Detects and interacts with UI elements - click, type, slide, wait - from visual cues, across multi-step tasks. | Model size 4B, BF16; Apache-2.0; described as "a 4B GUI Agent model capable of running on local computers" and "optimized for consumer-grade hardware"; Android control runs through the separate GELab-Zero project over ADB; quick start via Ollama, with vLLM and SGLang server deployment also shown. | The 75.86 percent AndroidWorld success rate reported in secondary summaries is not on the model card, which points to a technical report instead. Memory requirements not stated. Running on a phone is NOT claimed. |
| MobiAgent (IPADS-SAI) | A family: MobiMind agent models, MobiInfer on-device inference, MobiFlow evaluation, and a proactive agent component. | A separate Mobiinfer-Android repository exists with a v0.1-alpha release, so on-device Android inference is a real effort. | Model sizes, HarmonyOS support, benchmark figures and licence were not confirmed. v0.1-alpha is an early stage, not a usable dependency. |
| DroidRun / mobilerun | A framework letting agents operate Android and iOS via screenshots, accessibility data, taps, swipes and text input. Also sells cloud-managed phone infrastructure. | Exists as a published framework with a commercial cloud offering. | Details not independently verified here. |
| Open-AutoGLM (zai-org) | Visual understanding plus planning to operate phone interfaces from natural-language commands. | Exists as a published repository. | Details not independently verified here. |

DroidCall, already recorded in section 30.1 of the second-edition reference, belongs in this list too, but as the opposite kind of project: it maps natural language to structured Android Intent calls over 24 predefined functions rather than driving the screen. That distinction is the subject of 102.4.


### Where the model actually runs, and why it matters

The secondary summaries of these projects describe them as local, on-device mobile agents operating without cloud dependency. Read against the primary material, that phrasing conflates two very different architectures. GELab-Zero's model card says the model runs on a local computer and is optimised for consumer-grade hardware; device control happens through a separate component that connects over ADB. In other words the inference runs on a PC and the phone is the thing being driven.

That is local in the sense that no cloud is involved. It is not on-device in the sense this archive uses the term. And it is precisely the architecture this project examined and rejected: a model generating taps, delivered over ADB. Sections earlier in this archive rank the execution channels and place model-generated taps and ADB at the bottom, for reasons that have not changed - a tap sequence is not enumerable, not verifiable before it runs, and not reversible after it does.


> **The corrected picture of the field**
>
> - Model-on-PC, phone-over-ADB: GELab-Zero, DroidRun. Mature enough to use, wrong channel for this project.
> - Model-on-phone: MobiAgent/MobiInfer, at v0.1-alpha. The right direction, too early to depend on.
> - Model-on-phone selecting from a fixed function list: DroidCall as a dataset, FunctionGemma as a model. This is this project's path, and it is the only one of the three where the output is checkable before execution.
> - Nobody in any of the three categories pairs the agent with a deterministic safety gate, an evidence ledger, or a reversibility guarantee.


### Three capabilities, and which one is unclaimed

The field has separated into three capabilities. Naming them makes the position clear.


| **Capability** | **What it does** | **Who is building it** |
| --- | --- | --- |
| Understanding | Work out what the user wants from what they said | Everyone. Mu, FunctionGemma, DroidCall, every mobile agent above, every OEM assistant |
| Execution | Operate the apps and the device to carry it out | GELab-Zero, DroidRun, Open-AutoGLM, AppFunctions, HarmonyOS agents, Qwen Intelligence |
| Governance | Decide what the agent is allowed to do, prove it before it runs, record it, and undo it | Effectively nobody |

Almost every project in this archive's competitive sections is building the first two. The governance layer - the action map, the permission tier, the confirm gate, the evidence ledger, the reversibility field, the measured before-and-after - is what this project has been building all along, and it is the part the rest of the field has skipped because it is unglamorous and because it makes the demo worse, not better. A governor says no.


> **Replacement text for the section "[TuriX-CUA and the mobile computer-use agent gap](technical-reference-part-2.md#turix-cua-and-the-mobile-computer-use-agent-gap)" and 81, to be used verbatim: "Open-source mobile computer-use agents now exist, including GUI agents using multimodal perception, natural-language planning and ADB execution, and early efforts at on-device inference. What does not exist in open source is a mobile agent governed by a deterministic safety layer: an enumerable action map, a permission tier per action, a preview-and-confirm gate, an evidence ledger and a reversibility guarantee. Agents exist; governors do not."**
>


### Google's own position, and the floor it carries

Google's 2026 developer material describes Android moving "from an operating system to an intelligence system", with AppFunctions letting an app act as an on-device Model Context Protocol server, sharing its tools, services and data with the system and with agents. It is in experimental preview as a platform API with a Jetpack library, with an Early Access Programme for production use, a skill that generates AppFunctions in a codebase, and a test agent for debugging them in a simulated agent environment. Alongside it: Gemini Nano 4 in AICore developer preview, "launching in flagship devices later this year"; ML Kit GenAI Prompt API as the production route, with Structured Output and Prefix Caching; Firebase AI Logic Hybrid Inference with PREFER_ON_DEVICE, PREFER_CLOUD, ONLY_ON_DEVICE and ONLY_CLOUD routing modes; an A2UI Compose renderer so agents can draw native UI; and an ADK for Android supporting multi-agent workflows.

Two things follow. First, the structural fact recorded in section 30.2 of the second-edition reference holds again: Gemini Nano 4 launches on flagship devices, and AppFunctions is an experimental preview requiring privileged agent access. Neither reaches the hardware this project exists for. Second, and more usefully, the same material names the escape route - LiteRT-LM supports bringing your own fine-tuned small language model. That is the officially supported path for a 270M FunctionGemma on an old handset, documented by the platform owner. The project does not need AppFunctions and does not need Nano; it needs LiteRT-LM and its own map.


> **The one architectural idea worth borrowing from AppFunctions**
>
> - An app exposing a typed, enumerable list of things it can do - rather than an agent guessing at its screen - is the correct shape, and it is the shape of this project's action map.
> - The difference is who writes the list. AppFunctions asks every app developer to publish one, which is why it needs a new OS version and will take years to populate.
> - This project writes the list itself, for the settings and system actions it covers, and therefore needs no cooperation from anybody and runs on Android 8.
> - If AppFunctions ever becomes widespread, it is an additional adapter behind the same action interface, not a replacement for it. Rule from section 30.2: it may be an adapter, never a requirement.

## CLI-Anything: manufacturing agent legibility, and why it stops at the phone

This archive has argued throughout that the property an agent needs from software is legibility: the ability to enumerate what the software can do, address each capability by name, and verify the result by program rather than by looking at a picture of a screen. It has also argued that Linux has this property and Android does not. CLI-Anything, from HKUDS, is the first project found that treats legibility as something that can be manufactured rather than waited for.


### What it is, verified


| **Property** | **What the repository states** |
| --- | --- |
| Thesis | "CLI-Anything: Making ALL Software Agent-Native" and "Bridging the Gap Between AI Agents and the World's Software." Framed by the line "Today's Software Serves Humans. Tomorrow's Users will be Agents." |
| Scope | Not only GUI applications - also codebases, internal tools and web APIs. |
| Generator | A plugin or skill for coding agents running a "fully automated 7-phase pipeline" that analyses source code, designs command groups, implements a Click-based CLI with a REPL and JSON output, writes tests, and generates a SKILL.md. |
| CLI-Hub | A package manager and registry - pip install cli-anything-hub - for browsing and installing community-built CLIs, including third-party ones. |
| Backends | The generated CLIs call the real software directly. Cited examples: LibreOffice for PDFs, Blender for rendering, Audacity via sox. |
| Claimed coverage | "Battle-tested across 18 major applications." Feature table cites 2,280+ tests; a badge shows 2,461 passing. These are test counts, not agent-performance benchmarks. |
| Design claim | "No screenshots, no clicking, no RPA fragility." |
| Licence | Apache-2.0. |
| Requirements | Python 3.10+; the upstream application must be installed separately (GIMP, Blender, LibreOffice and so on); Windows needs Git for Windows or WSL. Some agent platforms are marked Experimental or Community. |
| Reference | An arXiv technical report is cited (2606.03854). Its results were not read, so no accuracy or benchmark figure from it should be quoted. |

One caveat that matters for any privacy claim: some registry entries wrap cloud services, so an installed CLI is not automatically local. Local-only operation has to be checked per CLI, not assumed from the project.


### Why this is the right idea

Every mobile agent in the section "[Correction to sections 80.4 and 81: open-source mobile agents now exist]" solves the legibility problem by giving up on it: the software is illegible, so the agent looks at pixels and guesses. CLI-Anything goes the other way. If a program has no addressable interface, generate one from its source, wrap it in a typed command set that emits JSON, and write the tests that prove the wrapper works. The agent then calls a function whose name, arguments and output shape are known in advance.


> **That is the same architecture as this project's action map, arrived at independently and applied to desktop software at scale. An action map is a hand-written legibility layer for Android settings. CLI-Anything is a generated legibility layer for desktop applications. The underlying claim is identical: do not make the model improvise against an interface built for eyes - give it a list, and check the list.**
>

It also confirms, from a different direction, the finding in section 30.1 of the second-edition reference that a small model selecting from a fixed function list outperforms a large model improvising. CLI-Anything's whole value proposition is that a typed command beats an RPA script. The field keeps rediscovering that constraining the model is what makes it work.


### Where it applies to this project, and where it does not


| **Target** | **Does CLI-Anything help?** | **Why** |
| --- | --- | --- |
| Old Windows, macOS and Linux desktops - the branch in the section "[Competitive landscape: Android 16, Google AppFunctions, and the 50 Years Phone positioning](technical-reference-part-1.md#competitive-landscape-android-16-google-appfunctions-and-the-50-years-phone-positioning)" to 27 of the second-edition reference | YES, directly | Desktop software is where the generator works: real binaries, installable, scriptable, with source to analyse. This is a ready-made way to give the desktop agent a typed tool surface over the applications a user actually has. |
| Open-source Linux tooling on a Nura or Linux phone | YES, partially | The mechanism works wherever there is source and a shell. Scope is limited to what is packaged for the device. |
| Android settings and system actions - the main product | NO | The generator analyses source code to produce a CLI. Android system settings have no source available to the user, no CLI surface a third-party app may call, and no package manager that could install one. The permission tiers in this archive are not a missing interface; they are a deliberate boundary. |
| Android third-party apps | NO | Closed source, no shell access, and an app may not reach into another app. This is exactly the boundary AppFunctions exists to cross, and it requires the app developer to cooperate. |


> **The honest limit, stated plainly**
>
> - CLI-Anything is a desktop lever. It cannot be pointed at the Android half of this project, and claiming otherwise would be the same category error as the satellite-baseband proposals in section 30.3 of the second-edition reference.
> - The reason is not technical difficulty. It is that the generator needs source code and an installable binary, and Android gives a third-party app neither for the system it is trying to govern.
> - The project's answer on Android stays what it was: a hand-written action map. Forty-seven actions written by hand is small next to 18 generated application CLIs, but it is the only thing that works where there is no source to read.
> - Do not add CLI-Anything as a dependency of the phone product. If it is used, it belongs in the desktop branch and nowhere else.


### The three concrete uses

Taken as a desktop component rather than a universal answer, there are three specific things it is good for.


> **1. A typed tool surface for the desktop agent**
>
> - The desktop branch needs to act on the applications a user already has, not just on OS settings. A generated CLI per application gives it named, testable commands instead of screen automation.
> - It fits behind the existing stable action interface: a generated command becomes a method on an action, exactly as a native Android intent does. The action IDs stay stable, which the archive requires forever.
> - The confirm gate, the ledger and the reversibility field still apply, and must. A typed command is easier to preview than a tap sequence, which makes the gate stronger, not optional.


> **2. A model for the project's own tooling**
>
> - The 7-phase generator - analyse, design command groups, implement with JSON output, test, document as a SKILL.md - is a reusable method for turning this project's own capabilities into an agent-callable surface.
> - The SKILL.md output is notable: the project is generating documentation for a model to read, not for a person. That is the same discipline as writing the action map as a readable file.


> **3. A precedent for the advocacy half of the project**
>
> - The archive's long-term thesis is that devices get thrown away because software becomes illegible to its owner and to any tool acting for the owner.
> - CLI-Anything is a concrete demonstration that legibility can be added to software after the fact, by a third party, without the vendor's cooperation - on desktop.
> - The argument this supports: the reason the same thing cannot be done on a phone is a policy decision, not a law of physics. That belongs in the advocacy sections, and it is a much stronger form of the argument than complaining about permissions.


> **Adopt it for the desktop branch; refuse it for the phone. And note what its existence proves about the shape of the whole field: three independent efforts - Microsoft's settings model, Google's AppFunctions, and HKUDS's generated CLIs - have all concluded that the way to make software usable by a model is to give the model an enumerable list of named operations. That is the action map. The disagreement in the field is only about who writes the list.**
>


### Undo/redo and persistent sessions: the part worth more than the CLI

A second reading of the repository turned up a feature that was missed the first time and that matters more to this project than anything else in the project description. The generated CLIs are documented as providing "Persistent project state with undo/redo capabilities, plus unified REPL interface (ReplSkin)". The repository presents this as a property of the generated CLIs rather than a guarantee for every wrapped application, which is the right way to read it.


> **Reversibility is the one property this entire archive treats as non-negotiable, and it is the property every competing agent project in the section "[Correction to sections 80.4 and 81: open-source mobile agents now exist]" omits. CLI-Anything is the only project found that generates it as a default rather than leaving it to the operator. That is a stronger endorsement of the architecture than the CLI generation itself.**
>

The second pass also corrected the scale. The repository claims to be "battle-tested across 18 major applications", but the integrations named run well past that figure. Confirmed present: GIMP, Blender, LibreOffice, OBS Studio, Ollama, QGIS, Audacity, Inkscape, Shotcut, Kdenlive, n8n, Zotero, ComfyUI and Joplin, plus Krita, FreeCAD, Godot, Calibre, Obsidian, Draw.io, Mermaid, MuseScore, Darktable, LMMS, Ardour, ImageJ, ParaView, KiCad, Stable Diffusion WebUI, InvokeAI, Open WebUI, Jupyter Lab and others. The agent platforms listed include Claude Code, Cursor, Codex, OpenClaw, Hermes, OpenCode, Goose and GitHub Copilot CLI, with others marked coming soon or community. MCP appears only incidentally - a Safari MCP package, an optional codegraph tool, a registry link - and is not how CLI-Anything integrates with applications. It is not an MCP project.


> **What this changes in how the desktop branch should be built**
>
> - Where a generated CLI already provides undo, the desktop branch inherits reversibility instead of implementing it. That is a large saving on the most expensive requirement in the design.
> - But the undo belongs to the application, not to the system. Undoing a Blender operation is not the same class of guarantee as undoing a registry or service change, and the desktop branch's own reversibility proof (the section "[Competitive landscape: Android 16, Google AppFunctions, and the 50 Years Phone positioning](technical-reference-part-1.md#competitive-landscape-android-16-google-appfunctions-and-the-50-years-phone-positioning)" to 27 of the second-edition reference) still has to cover everything the OS touches.
> - So: use the generated undo for application-level actions, keep the project's own rollback for system-level ones, and never let a generated CLI's undo stand in for the system guarantee.
> - The REPL is a convenience for a human operator and should not become the execution path. The execution path stays a single typed command with a recorded result, because that is what the ledger can hold.


### The proposal to refuse: wrapping ADB and Termux in a generated CLI

An external analysis recommends, as its first opportunity, generating structured CLI interfaces for ADB, Termux, battery monitoring, storage inspection and diagnostic utilities, on the reasoning that this would reduce the work of connecting existing tools to the agent layer. This should be declined, and the reason is the central reversal of the whole project.


> **Why this is the pre-reversal architecture in new clothing**
>
> - Section 0 of the second-edition reference records that the Termux and ADB-first design was abandoned because it led with plumbing, excluded the target user, and bet the product on one fragile channel. Generating a nicer front end for that channel does not address any of the three.
> - ADB still requires a second computer or a developer-options sequence the target user will not complete. A typed command does not remove that; it only makes the unreachable thing tidier.
> - A Hacker News critique already established that non-root Termux cannot clear OS-wide caches. The limit is the permission boundary, not the interface quality.
> - The execution-channel ranking in this archive places ADB and Termux at the bottom deliberately. A generated CLI over the bottom channel is still the bottom channel.
> - The honest counter-example: 31 of the 47 actions in the current map are native-tier and need no shell at all. Those actions exist because the project stopped trying to improve the shell path.

The same analysis's second proposal - a unified command vocabulary such as phone status, phone battery inspect, phone storage analyze, phone maintenance preview, phone maintenance execute - is sound in substance and mislabelled in form. That vocabulary is the action map with a shell syntax. The value in it is the stable, enumerable interface, which the project already has and already requires to be permanent, since action IDs appear in trained models, ledgers and exported profiles. Adding a shell to reach it buys nothing on Android, where there is no shell to reach it from. On the desktop branch, where there is, the same vocabulary is exactly the right surface and should be adopted there.

One further note on that analysis: it reasons from this archive's earlier design - ZeroClaw as orchestrator, OpenShell as the permission layer, cFS as messaging, ADDS as diagnostics. That stack is the pre-reversal architecture described in the earlier sections here, and the second-edition reference supersedes most of it with a rules engine, an action map and a safety gate. Its worked diagnostic example is still a good illustration of the intended behaviour; its component names should be read as historical.


### The proposal worth taking: publishing this project as a tool other agents can call

The strongest idea in the external analysis is its third, and it is genuinely new to this archive: the generated SKILL.md files suggest a standard way for any agent to discover and use this project's capabilities. That inverts the relationship the project has assumed throughout.

Every section of this archive to date treats the project as the thing that consumes a model: a rules engine with an optional small model on top, deciding what to do. The inversion is to also publish the action map as a tool surface, so that any agent - a desktop coding agent, a household assistant, a future OS-level agent, something not yet built - can ask this project what it can do, call one action, and get a verified result back. The project becomes the governed execution layer that other people's agents call when they need to change something on a device safely.


> **Why this fits the architecture unusually well**
>
> - The action map is already an enumerable, typed, documented list with a permission tier and a reversibility field per entry. That is precisely the shape a tool surface needs, and it exists today as a readable file.
> - The governance gap identified in the section "[Three capabilities, and which one is unclaimed](#three-capabilities-and-which-one-is-unclaimed)" becomes a product rather than a differentiator in a document. Agents exist and governors do not - so sell the governor to the agents.
> - It costs almost nothing to try: a generated description of the existing 47 actions, with no change to the engine.
> - It is the one route by which this project could matter to the platforms that excluded it. A Copilot+ PC or an Android 17 agent cannot run this project, but either could call it.


> **The conditions, which are not negotiable**
>
> - An external agent may select an action by ID. It may never supply a command, a path or a shell string - the same rule the local model operates under.
> - The confirm gate belongs to the device and the person at it, never to the calling agent. An agent cannot consent on the user's behalf, and an agent asking it to is the exact scenario the gate exists for.
> - Every externally originated action is recorded in the evidence ledger with its origin marked, so a user can see that something outside the phone asked for it.
> - The device map and the life map stay separated (the section "[ALSO, 50 Years Phone, telemetry stack, and competitive positioning](technical-reference-part-1.md#also-50-years-phone-telemetry-stack-and-competitive-positioning)" of the second-edition reference). An external agent reaches device actions only. A wrong night_light_on is annoying; a wrong payment is a disaster, and no tool surface should make that mistake reachable.
> - And it stays strictly optional and off by default. The section "[Murena and /e/OS: the cloud experiment and the retreat](#murena-and-eos-the-cloud-experiment-and-the-retreat)" is the warning: a privacy-first product that quietly opened a port to outside agents would deserve everything the Murena thread said about audio leaving the phone.


> **Sequence matters here. This is a phase 3 idea and it must not displace phase 0. A tool surface over 47 actions that have not yet been tested against real misses would publish the project's gaps to every agent that queries it. Finish the miss log, wire the first Gen-3 diagnostic, then publish the surface.**
>

## The alternative mobile OS industry's response to AI, 2025-2026

Every company named earlier in this archive as a post-Android or privacy-first mobile project has now had to answer the same question: what is AI for, on a device we claim to control? They answered it in four incompatible ways. This section records what each actually did, with the verification status of each claim marked, because several widely repeated versions of these stories are wrong in ways that matter to this project's design.


### Jolla and Venho.ai: the dedicated local-AI appliance

Jolla is the most important company missing from the earlier sections of this archive. Sailfish OS appears nowhere in the first hundred sections, and Jolla has since made the single most relevant hardware decision in the field.


| **Jolla Mind2 (Community Edition)** | **Published specification** |
| --- | --- |
| Processor | Rockchip RK3588 |
| AI accelerator | 6 TOPS NPU |
| Memory | 16 GB RAM |
| Storage | 128 GB eMMC plus a 1 TB SSD, with a MicroSD slot |
| Operating system | Sailfish Core |
| Price | EUR 489 Community Edition, 30 percent off the EUR 699 consumer price |
| Subscription | Six months of Venho.ai included, valued at EUR 59.94, i.e. EUR 9.99 per month |
| Form factor | A separate box, about the size of a thick paperback; its footprint grew largely for heat management |
| Local models | At launch coverage: small models such as a 1.5B DeepSeek and a 1B-class Llama. Current marketing is reported to claim a quantized Llama 3.1 8B - NOT VERIFIED on the shop page and should not be repeated as fact |
| Cloud | Heavier tasks, such as large context windows, go to cloud LLMs, where the launch coverage states the privacy promise "must fall away" |

An earlier reading of this, recorded and now corrected, was that Jolla had proved a phone cannot run useful local AI. That overstates it. What Jolla demonstrated is a product choice: a dedicated appliance with desktop-class memory, active thermal headroom, a terabyte of storage for personal data, and an NPU, because those make an always-available private assistant practical in a way a handset does not. It is evidence about where the runtime goes, not proof about what a handset can never do.


> **The conclusion that survives: a team with more mobile-Linux experience than almost anyone alive, trying to build private AI, put the runtime in a 16 GB box with a fan rather than on the phone - and still needed a monthly subscription to fund it. The section "[What 50 Years Phone OpenShell implements](technical-reference-part-1.md#what-50-years-phone-openshell-implements)" of the second-edition reference argued that the runtime goes wherever there is headroom. Jolla is that argument, shipped.**
>


> **The question Jolla poses to this project**
>
> - Does every function need to run on the phone, or should some run on an optional personal hub the user already owns - a desktop, a mini PC, an old laptop?
> - This project has an advantage Jolla does not: its phase 0 has no model at all, so it does not need a hub, a subscription or an NPU to be useful. The hub becomes an optional accelerator rather than the product.
> - If a hub tier is ever added, it must follow the same rule as the cloud: it may propose, the local map decides what exists, the local gate decides what runs.
> - It also warns about the economics. Jolla could not give this away. A project that intends to remain free must keep its cost of goods at zero, which means no bundled hardware and no inference the project pays for.


### postmarketOS is now Nura, and it forbids generative AI in development

Two changes, both confirmed, both affecting this archive directly.

The rename was announced on 27 September 2026 at the project conference, ending a naming process of roughly a year and a half. "Nura" is short for "Nuraghe", the ancient stone structures found across Sardinia; the developers chose them as fitting a project whose goal is keeping devices useful as long as possible. The project now lives at nura.eco - nura.org was already owned and not available at a reasonable price - and a trademark application has been filed, which the old descriptive name made impossible. The logo is kept with minor refinements. The stated reasons for changing were that the old name was long, hard to pronounce in some languages, constantly miscapitalised, and no longer described the project's scope. References to postmarketOS will remain in documentation and packages during the transition, and nothing changes for end users.


> **Terminology instruction for this archive - do NOT mass-replace**
>
> - This archive contains 63 occurrences of "postmarketOS". They must not be replaced mechanically.
> - Use Nura for anything describing the project as it stands now, including the Path B architecture base and the recommended OS for the enthusiast tier.
> - Keep postmarketOS in historical narrative, in repository and package identifiers, in the r/postmarketOS community reference under the publication channels, and anywhere the old name is the accurate one for the period being described.
> - First use in each major part should read "Nura (formerly postmarketOS)" so a reader of the older sections is not confused.

The second change is the AI policy. Coverage confirms the project updated its AI policy to forbid using or promoting generative AI, and project discussion records that the previous document "does not state that we forbid the use of generative AI in postmarketOS" with maintainers planning a merge request so that it clearly rejects it. A stricter reading has been reported - that AI-created and partially AI-created contributions are prohibited, as is recommending generative AI tools to other members for work in the community - which is consistent with the confirmed direction but should be checked against the live policy text before being quoted in any public document, since the policy was in active revision.


> **What the Nura policy does and does not mean for this project**
>
> - It governs contributions to Nura. It is not a statement that users may not run AI software on a device running Nura.
> - It does not prohibit an independently developed AI layer from running on top of the OS.
> - It does mean that AI-assisted code from this project cannot be assumed acceptable upstream. The integration boundary must be discussed with maintainers before any upstream work is planned, not after it is written.
> - Practical consequence: keep the Nura-facing components - packaging, device trees, kernel work - clean of generative AI involvement and separately authored, or do not attempt upstreaming at all and ship the AI layer as an independent package.


### Murena and /e/OS: the cloud experiment and the retreat

This is the most instructive case in the set, and the version circulating in community threads is less precise than what happened.

What is confirmed: a Fairphone forum thread exists titled "/e/OS betrays users privacy: OpenAI being integrated directly into core OS", in which the author writes that Murena "made the utterly inexplicable decision to integrate OpenAI into /e/ directly" and asks Fairphone for a statement. A separate privacy-community thread makes the sharper technical complaint - that the Murena voice-to-text service sends the user's audio to OpenAI, disclosed only in terms of service. A Murena 2026 roadmap post exists, dated 27 May 2026, in which the founder states "We're close to 100,000 Murena and /e/OS regular users" and refers to "even reaching break-even in 2025". Those user and revenue figures are self-reported, not audited.

What is reported but NOT verified here, and should be checked before quoting: that the feature was a premium voice-to-text path in /e/OS 3.0 using OpenAI transcription through an anonymising proxy, user-initiated rather than always listening; that local speech models had tested too slow, inaccurate or resource-intensive; and that on 27 May 2026 Murena announced replacing it with on-device-only recognition with an explanation to the effect that user trust matters more than the elegance of a privacy-preserving design. The roadmap post's date matches, which is suggestive, but the statement itself could not be read directly.


> **If the retreat is confirmed, it is the most valuable single data point in this archive for the section "[The honest scope of what this validates — and what it does not](technical-reference-part-1.md#the-honest-scope-of-what-this-validates--and-what-it-does-not)" of the second-edition reference: a privacy-first phone company built a technically defensible privacy-preserving design - proxied, anonymised, user-initiated - and still had to withdraw it, because users did not accept audio leaving the phone at all. Technical privacy and perceived privacy are different products, and the second one is the one that gets you uninstalled.**
>


> **Design rules this hardens, now non-negotiable**
>
> - On-device processing by default, for everything on the core path.
> - Cloud strictly optional, off by default, and never on the execution path of an action.
> - Explicit disclosure at the moment data would leave the device - not in a privacy policy, not in terms of service. A disclosure a user has to go and find is the thing Murena was attacked for.
> - The product must remain fully usable with every external service disabled. Phase 0 already satisfies this; it must stay true after the model is added.
> - Say what the thing does in the words a sceptical user would use. "Your voice is sent to OpenAI" is the sentence that mattered, and no amount of proxying made it untrue.


### HMD: the closest shipping competitor

HMD, which sells under the Nokia brand, set out a smart-feature-phone plan at MWC 2026 covering a digital wallet launching in India first, video calling through its own Xpress Chat app, and AI features. The AI features are the relevant part: basic assistant tasks such as placing calls and setting alarms, plus chatbot-style voice control of device settings. HMD is also piloting a partnership with inTouch, an AI call service for older adults, giving quick access to an AI companion call. Reported elaborations - a dedicated AI button on Nokia 200/210/215/235-series 4G feature phones, an assistant branded Sikey AI, a free trial then a paid subscription requiring a smartphone to manage it, and a companion named Mary on senior flip phones - are plausible and consistent but were not verified here.


> **Why this is the most direct competitive threat found anywhere in this archive**
>
> - Chatbot-style voice control of device settings is this project's core function, described in a competitor's press material.
> - It targets the same user: older people, people who find menus hard, people on constrained hardware.
> - It arrives under the Nokia brand, which carries more trust with that user than any open-source project will for years.
> - The gaps to exploit, all confirmed by absence in the coverage: no model named, no statement of local versus cloud, a subscription, a second smartphone required to manage it, and no diagnosis - it controls settings, it does not tell the user what is wrong with the device.
> - The gap not to exploit: do not claim HMD is spying or cloud-dependent. Nothing published says either way, and guessing wrong in public is how a small project loses its credibility.


### Mozilla: choice as the product

Mozilla published "Rewiring Mozilla" on 20 November 2025, framing AI through its web-era playbook. Three focus areas: open-source AI for developers, including a Choice First Stack and llamafile described as being for local AI; public-interest AI, with the Mozilla Data Collective and Common Voice supporting models in over 300 languages, accents and dialects; and trusted AI experiences, with Firefox AI experiments becoming an opt-in AI Window in early 2026 where the user can choose models. A double bottom line accompanies it: non-search revenue growing 20 percent a year, with at least three companies reaching USD 25M, measured across the portfolio over three years. The commitment that matters most here is the smallest one - Classic Firefox and Thunderbird remain Mozilla's largest investments and neither will require AI use. Reported additions, that the 2026 Firefox window offers a choice of three models or bring-your-own, and that a global AI kill switch is planned, are consistent with the published strategy but were not separately verified.

For this project the relevant precedent is not the coalition-building. It is that the most successful consumer software organisation in open source concluded that the defensible position is opt-in, model-agnostic, and removable. That is the same conclusion the section "[What Headless 360 confirms for the broader paradigm shift](technical-reference-part-1.md#what-headless-360-confirms-for-the-broader-paradigm-shift)" reached from user backlash and the section "[Cloud vs local: navigation, location, and real-time guidance](technical-reference-part-1.md#cloud-vs-local-navigation-location-and-real-time-guidance)" reached from architecture.


### Huawei: the agentic OS, taken furthest

The section "[HarmonyOS NEXT — the closest shipping example](technical-reference-part-1.md#harmonyos-next--the-closest-shipping-example)" already treats HarmonyOS NEXT as the closest shipping parallel to the ScOSA and ReOrbit distributed principles, with its meta-service scheduling engine, five-dimensional perception model, and 20 ms task instruction latency. Huawei has since described HarmonyOS's evolution toward an explicitly agent-based architecture spanning phones, computers, vehicles and homes, with an upgraded agent framework and on-device AI. That makes it an even stronger technical reference for the distributed architecture in the section "[Reconfigurable OS: real-world smartphone examples](technical-reference-part-1.md#reconfigurable-os-real-world-smartphone-examples)" and 33, and it remains unusable as a foundation for the same reason already recorded: proprietary, closed-source, and regionally limited.


### Asahi Linux, and the open-source split over AI itself

Asahi Linux has 17 mentions in this archive as the precedent for hardware reverse engineering. It has also, reportedly, prohibited material contributions generated using generative AI tools, citing software freedom, privacy, copyright, and the legal requirements of clean-room reverse engineering. That last reason is the interesting one and is specific to its situation: clean-room work depends on being able to prove what a contributor did and did not see, and a model trained on unknown material destroys that proof. The policy itself was not verified directly here.

Placed beside Nura, this looked at first like a trend. It is not a trend; it is a split, and the split is the actual finding. Searching for how open-source projects have responded produces policies pointing in both directions at once:


| **Direction** | **Projects reported to have moved this way** |
| --- | --- |
| Restrict or forbid generative AI in contributions | Nura (formerly postmarketOS), Asahi Linux, Flathub (reported to be moving to ban nearly all apps and submissions made with generative AI), Solus (formal AI/LLM contribution policy) |
| Permit, with conditions and disclosure | Fedora (AI-assisted contributions allowed under policy), Debian (reported to allow generative AI tools in development), QEMU (shifting to allow some AI/LLM-generated contributions), Rust (official policy adopted) |

These are reported positions gathered from coverage rather than read from each project's policy text, and several were in active revision; the pattern is reliable even where an individual entry needs checking. The pattern is what matters.


> **What the split means for this project specifically, and it is not comfortable**
>
> - This project's code is AI-assisted and says so. That is a disclosed fact, not a liability, in roughly half of open source and a hard barrier in the other half.
> - The half that bars it includes the mobile-Linux projects this archive's Path B depends on. That is not a coincidence - the projects closest to hardware have the strongest clean-room and provenance reasons to refuse.
> - Therefore: do not plan on upstreaming. Design the AI layer to sit above an unmodified OS, which this project already does, and treat every upstream contribution as a separate, human-authored effort with its own provenance.
> - And keep the disclosure. A project that hid it and was found out would lose the one thing it is actually selling, which is that you can read what it does.


### Four philosophies, and which parts this project takes


| **Company** | **Its answer to "what is AI for?"** | **What this project takes** | **What it refuses** |
| --- | --- | --- | --- |
| Jolla | Own your AI infrastructure - dedicated local hardware, optional cloud | Local-first computing; the runtime goes where the headroom is | Required hardware purchase; a subscription |
| Murena | Privacy must be trusted, not merely engineered | Disclosure at the moment of transmission; on-device by default | Any cloud call on a core path, however well proxied |
| Mozilla | Give users the choice and the off switch | Opt-in, model-agnostic, removable | Nothing - this is adopted wholesale |
| Huawei | Make the OS itself agentic across devices | System-level orchestration as a long-term reference | A closed stack; replacing the OS |


> **The differentiator is still none of these. All four are answers to "how should AI behave on a phone?" This project answers a different question: what keeps a working phone from being thrown away? That is diagnosis, predictable maintenance, transparent resource governance and reversibility on hardware the industry has already written off - and on the evidence of this section, nobody else is building it.**
>

## Hard Constraints and Honest Limitations

This introduction would be incomplete without a precise statement of what this architecture cannot solve through software alone. These are not temporary problems — they are structural constraints that any honest assessment must acknowledge.


### Latency ceiling on cloud compute

Cloud offloading improves perceived performance on constrained hardware, but it introduces a hard latency dependency. Interactive app use requires round-trip latency below approximately 80 milliseconds and sustained bandwidth above 25 Mbps. Below these thresholds, cloud-offloaded workloads feel worse than local execution on even a slow device. The mitigations — app class classification (cloud-only / hybrid / local), predictive session pre-warming, and input prediction — raise the practical ceiling but do not eliminate it. Connectivity quality is and will remain the primary constraint on cloud-first mobile computing.


### Offline capability requires a parallel local stack

A cloud-first OS that loses connectivity becomes unusable without a parallel offline bundle. The minimum required set for practical daily use: messaging-lite, notes, camera, maps with cached tiles, authenticator, and basic wallet functionality. These must be implemented as offline-first web apps using service worker caching or as lightweight native skills. This is not an edge case — it is a design requirement for any phone intended for real-world deployment.


### The app ecosystem is not replaceable on day one

Android has approximately 3.5 million apps built against its API surface. This architecture does not replace that ecosystem immediately. The phased strategy — web and cloud apps first, microG compatibility second, targeted native ports of high-usage apps third — is the realistic path. Full Android compatibility via Waydroid is available on Scenario 1 devices, providing a practical bridge while the native ecosystem matures.


### Driver coverage limits hardware support

The postmarketOS mainline kernel path (Scenario 1) requires upstream Linux driver support for the target device’s GPU, modem, camera, and power management hardware. This support exists today for a limited set of devices: Pixel 3a, Pixel 4a, Fairphone 4, and PinePhone Pro are the well-supported targets. New devices require driver upstreaming work — typically months of effort — before they can run a full alternative OS reliably. This is the make-or-break constraint for hardware support breadth, and it is the primary reason most open-source mobile OS efforts struggle to scale across the Android hardware ecosystem.


### Banking apps and device attestation

Banking applications that depend on Google Play Integrity or device attestation typically do not work out of the box on alternative operating systems, even through Waydroid. This varies significantly by bank and country, but it is one of the most honest limitations of postmarketOS as a daily driver in 2026.

KaiOS — sometimes cited as a solution here — does not solve this problem. It sidesteps it entirely by never attempting to run Android banking apps. KaiOS users access banking through the mobile web browser, which is not subject to Play Integrity checks. That approach works on 50 Years Phone too, but it does not help users who need their bank’s native Android app.

The actual path forward has two parts. First, the technical path: GrapheneOS has demonstrated that apps using Play Integrity can support alternative operating systems by using Android’s standard hardware attestation API instead of Google’s proprietary one, provided the OS uses verified boot and its official release signing keys. This provides stronger security guarantees than Play Integrity without the GMS dependency. Second, the legal path: the EU Digital Markets Act may make it illegal to exclusively permit devices licensing Google Mobile Services — secure operating systems providing hardware attestation must be permitted under EU competition law. Both paths require direct engagement with the Android ecosystem, not a workaround around it.


> **Banking app compatibility: honest options**
>
> Mobile web browser: works today on any OS · no attestation required · most banks support it
> GrapheneOS hardware attestation model: strongest long-term path · requires bank cooperation
> Waydroid (Android container): works on Scenario 1 devices · compatibility varies by bank
> EU DMA legal route: may compel Google certification for alternative OS hardware attestation
> microG partial compat: covers some apps · fails apps using strict Play Integrity checks


### Camera hardware on mainline Linux

Camera hardware is a particular problem on full OS replacement (Scenario 1). Mainline Linux kernels have different camera drivers than vendor-provided Android kernels. In many cases there is simply no mainline kernel driver at all for a device’s camera hardware, even if everything else works correctly.

KaiOS does not solve this either. KaiOS ships pre-installed on new feature phone hardware where the manufacturer supplies proprietary drivers. It does not run on existing Android devices. Even on KaiOS’s own hardware, camera support has been unreliable — a KaiOS Smart Touch prototype shipped with both cameras non-functional due to driver failures. KaiOS targets 2MP sensors on low-cost feature phones; it is not a reference point for smartphone camera quality or driver architecture.

The honest options for camera on this architecture are: Waydroid on Scenario 1 devices handles camera via the Android container using vendor drivers and works on supported hardware. Staying on an AOSP base rather than full mainline Linux preserves vendor camera HAL compatibility but sacrifices the clean architecture. Contributing camera drivers upstream to mainline Linux is the correct long-term path but takes months per device. Targeting hardware with open drivers such as PinePhone Pro eliminates the problem but limits hardware choice. For Scenario 2 and 3, the camera problem does not exist at all — Android’s own drivers handle it and the OS layer does not touch them.


| **Approach** | **What it means in practice** |
| --- | --- |
| **Waydroid (Scenario 1)** | Android container uses vendor camera drivers · works on supported devices |
| **AOSP base** | Keep vendor camera HAL · sacrifices clean Linux architecture |
| **Mainline driver upstream** | Correct long-term path · months of work per device |
| **Open-driver hardware** | PinePhone Pro · eliminates problem · limits hardware choice |
| **Scenario 2 and 3** | No camera problem · Android's own drivers handle it entirely |

## Conclusion

50 Years Phone is not a faster Android. It is a different answer to the question of what a mobile operating system should be — one derived from first principles rather than from analogy, and from engineering disciplines that have operated reliably in conditions far more demanding than a consumer phone.


### What first-principles thinking revealed

The standard industry question — ‘how do we improve Android?’ — locks every answer inside Android’s existing constraint set. The right question is: what does a phone OS actually need to do? When that question is asked honestly, most of what makes Android slow turns out to be assumed constraint rather than real constraint. Google Mobile Services is not a law of physics. Fifty always-on background services are not a user requirement. The Java runtime is not a fundamental necessity. The app-centric home screen is not the only possible interface. Every one of these assumptions has been identified, challenged, and replaced with something leaner, faster, and more auditable.


### What the five-step method produced

Applying Musk’s five-step improvement loop to Android’s performance problem produced a specific sequence of decisions. Requirements were made less dumb: background services are denied by default rather than permitted by default. The unnecessary was deleted: GMS, OEM bloat, ART overhead, always-on services, and manual OTA flashing are all absent from the architecture. The surviving core was simplified to five components: ZeroClaw governor, cFS skill bus, MCUboot OTA pipeline, Zephyr co-processor, and the devicetree hardware abstraction. Cycle time was accelerated: micropatches ship in hours rather than months, and Path A on real Android hardware provides daily learning rather than annual planning. Automation comes last: the ScOSA task reassignment loop is automated only after Path A and B validate that the governor’s decisions are correct.


### What the seven paths represent

The seven strategic paths described in this document are not seven competing products. They are one skill runtime — one set of ZeroClaw skills, one cFS software bus, one OTA pipeline — expressing itself across different hardware layers, different user segments, and different timescales. A skill written today for a slow Android phone in Path A runs without modification on a distributed device mesh in Path E and on an ambient AR interface in Path G. The software-first principle from ReOrbit, the platform independence from NASA cFS, the fault-tolerant reconfiguration from ScOSA, and the safe OTA discipline from Voyager all converge on the same conclusion: design the software architecture once, correctly, from first principles, and the hardware will follow.


### What is left to build

The architecture is sound. The open-source components exist. The first-principles analysis is complete. What remains is six coding projects — the ScOSA Master daemon, the cFS software bus port, the OTA micropatch pipeline, the cgroups governor skill, the scenario router, and the ZeroClaw session memory fix — plus the community effort to build device profiles, curate the PWA store, upstream camera drivers, and grow the skill library. None of this requires permission from Google, Apple, Qualcomm, or any incumbent. It requires only developers who are willing to ask the right question, delete the right things, and build the right core.

Every spacecraft currently operating in the solar system runs on a variant of these principles. They work at fifteen billion miles from Earth with no opportunity for a technician to intervene. They will work on a phone in your pocket. The question is not whether the architecture is sound. The question is whether the community will build it.


> **The one-sentence formula for 50 Years Phone**
>
> Truth first: a phone needs to complete tasks quickly, safely, and reliably — nothing more.
> Subtraction second: remove GMS, OEM bloat, ART runtime, always-on services, manual flashing.
> Optimization third: one Rust governor, one skill bus, one OTA pipeline, one hardware layer.
> Speed fourth: micropatches in hours · Path A validates assumptions in days not months.
> Automation last: ScOSA task reassignment automated only after the logic is proven correct.
