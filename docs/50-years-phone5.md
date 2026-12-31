---
title: "50-years-phone?"
date: 2026-12-30
---
# Desktop and cross-device

[Contents](index.md) · [← part-3.md](part-3.md) · [part-5.md →](part-5.md)

> The computer branch. Restored to the plan as a gated second phase after the Android work passes its exits.

## Extending 50 Years Phone to computers: the desktop agent landscape

The 50 Years Phone thesis — an AI governor that keeps hardware healthy and useful for far longer — applies as directly to laptops and desktops as to phones. Old computers slow down for the same reasons old phones do: software bloat, storage fragmentation, runaway background processes, registry cruft, driver drift, and thermal degradation. And in 2026, AI agents that change computer settings and perform maintenance autonomously are already shipping, both from Microsoft and from the open-source ecosystem including OpenClaw and Hermes Agent. This section maps that landscape and defines 50 Years Phone Desktop.

***The answer to ‘do AI agents already clean and optimise computers by changing settings themselves?’ is yes — as of 2026 this exists in production. Windows ships an on-device Settings agent, and open-source agents (OpenClaw, opencode, Hermes) already execute PowerShell maintenance from natural-language prompts. The 50 Years Phone opportunity on desktop is the same as on mobile: not the automation, but the longevity governance and the trust model around it.***


### Microsoft’s built-in AI agents: the settings agent and Predictive Health

Microsoft has moved fastest on the built-in side. Two 2026 features are directly analogous to 50 Years Phone components. First, the agent in Windows Settings: starting in Windows 11 version 24H2 with update KB5062660, an on-device AI agent uses a lightweight local model called Settings MU to find and change settings, and — with user permission — automate the process of changing them. A user can state an intent in natural language (‘my mouse pointer is too small’) and the agent recommends and, on approval, applies the change. This is currently limited to Copilot+ PCs. Second, at Build 2026, Microsoft demonstrated a fleet of autonomous AI agents that personalise Windows end-to-end from a single sentence — installing tools, switching themes, arranging layouts, updating drivers, and tuning the power plan, without manual clicks.

Third, and most directly aligned with the 50 Years Phone thesis, Windows 2026 introduced Predictive Health: a machine-learning model that continuously monitors storage SMART data, system temperatures, battery charge cycles, and fan-speed anomalies to forecast hardware failures. If an SSD’s wear-levelling count rises faster than the fleet average, the user is notified weeks before failure with step-by-step backup and replacement instructions. This is precisely the ADDS predictive-maintenance model (The section "[Auto-Detection and Adaptive Installation](technical-reference-part-1.md#auto-detection-and-adaptive-installation)") implemented by Microsoft for the desktop — strong validation that the approach is correct, and a clear signal about where 50 Years Phone Desktop must differentiate.


| Windows 2026 feature | What it does | 50 Years Phone equivalent | Where V50YP differs |
| --- | --- | --- | --- |
| Agent in Windows Settings (Settings MU) | On-device model finds and changes settings from natural language, with permission | Hermes + ZeroClaw natural-language settings control | Open source, cross-platform, not locked to Copilot+ hardware |
| Build 2026 personalisation agents | Fleet of agents configures a PC end-to-end from one sentence | Two-layer Agent OS applied to desktop setup | White-box execution: every change confirmed and logged, not silent |
| Predictive Health | ML forecasts SSD, RAM, thermal, battery failures from telemetry | ADDS temporal causality + Phone World Model | User-owned evidence ledger · works on old non-Copilot hardware |

The critical limitation of all three Microsoft features: they require new hardware. The Settings agent and personalisation agents are restricted to Copilot+ PCs with an NPU capable of 40 or more TOPS and at least 16GB of RAM, leaving older machines behind. This is the identical gap 50 Years Phone exploits on mobile — the AI maintenance layer is reserved for new premium hardware, while the old machines that need it most are excluded. 50 Years Phone Desktop targets exactly those excluded machines.


### The open-source desktop agents: OpenClaw, opencode, Hermes

On the open-source side, the capability the user asked about — an AI agent that cleans and optimises a computer by executing settings changes itself — already exists and is verifiable. Several projects run natural-language maintenance on Windows, macOS, and Linux today.


| Project | What it does on a computer | Verified detail | License / status |
| --- | --- | --- | --- |
| opencode | Free open-source AI agent in the terminal that executes PowerShell from natural-language prompts · Event Viewer crash analysis, disk cleanup, bloatware removal, fix audio devices, optimise startup services | Documented run: Event Viewer analysis in 36s, disk cleanup freed 1.38GB, removed 26 bloatware apps · works with a free model, no subscription | Open source · npm i -g opencode-ai |
| OpenClaw Desktop (agentkernel/openclaw-desktop) | One-click Windows .exe installer and native desktop app for the OpenClaw agent framework · run, update, manage OpenClaw locally | v0.7.0 bundling OpenClaw 2026.4.2 · provider/channel/gateway wizard · Firecrawl web-fetch plugin | Open source · native installer |
| OpenClaw (core) | Cross-platform autonomous agent · executes tasks via LLMs · PowerShell one-liner install on Windows · requires Node.js 22+ and Git | 2026.7.2 beta · native automation, remote coding sessions · requires local file access (security prompt on install) | MIT · openclaw.ai |
| OpenAgents (openagents-org) | Launcher/daemon that installs and runs OpenClaw, Hermes, and other runtimes as background agents on macOS/Windows/Linux | agn CLI: install runtime, create instance, run as daemon, connect to workspaces | Open source |
| CCSwitch / Cowork desktop apps | Cross-platform desktop all-in-one assistants for Claude Code, Codex, OpenCode, OpenClaw, Grok, and Hermes Agent · Tauri, Rust, WSL support | Local, open-source, 24/7 cowork app supporting Hermes Agent and OpenClaw and 20+ CLIs | Open source |

The most relevant verified data point for the user’s question: a documented June 2026 test of opencode on Windows had the agent check Event Viewer for crashes, clean up disk space, remove bloatware, fix a broken audio device, and optimise startup services — all from plain-English prompts, completing an Event Viewer crash analysis in 36 seconds, a disk cleanup that freed 1.38GB, and removal of 26 bloatware apps. This is exactly the ‘AI does the settings itself’ capability, running on ordinary Windows 10 and 11 without new hardware, using a free model. The building blocks for 50 Years Phone Desktop already exist as open-source components.


### Why old computers slow down: the desktop cause map

The desktop causes of slowdown parallel the mobile causes (The section "[Why Android phones slow down: the complete cause map](part-2.md#why-android-phones-slow-down-the-complete-cause-map)") but with important desktop-specific additions.


| Cause | Desktop-specific mechanism | 50 Years Phone Desktop remedy |
| --- | --- | --- |
| Storage fragmentation and fill | HDD fragmentation · SSD slowdown near capacity · Windows temp and update cache bloat | Agent-scheduled cleanup of temp, cache, old restore points, with transparent preview |
| Registry cruft (Windows) | Orphaned registry entries after uninstalls · hard for non-technical users to clean safely | Agent identifies and backs up before removing (Win11Debloat backup discipline, The section "[Win11Debloat: the desktop precedent for 50 Years Phone’s Android debloat](part-3.md#win11debloat-the-desktop-precedent-for-50-years-phones-android-debloat)") |
| Startup and background bloat | Dozens of auto-start programs and background services accumulate | Agent analyses startup impact, recommends disabling, applies on confirmation |
| Bloatware and telemetry | OEM preinstalled apps, telemetry services, unwanted Store apps | Win11Debloat-style removal with per-item risk rating and rollback |
| Driver drift | Outdated or conflicting drivers degrade performance and stability | Agent detects, recommends updates, stages with restore point before applying |
| Thermal degradation | Dust in fans · dried thermal paste · throttling on aging laptops | Predictive thermal monitoring (SMART, fan speed) alerts before failure |
| Storage/RAM hardware aging | SSD wear, failing RAM modules, battery cycle exhaustion on laptops | SMART + crash-dump correlation predicts failure weeks ahead (Predictive Health model) |


### 50 Years Phone Desktop: the architecture

50 Years Phone Desktop applies the same five-layer governor stack (The section "[Three Deployment Scenarios](technical-reference-part-1.md#three-deployment-scenarios)") to computers, with desktop-appropriate components. The key advantage over mobile: desktops have no equivalent of Android’s locked-down sandbox, so the governance layer has far deeper legitimate access without root exploits — PowerShell, systemd, launchd, and full filesystem access are available to a user-authorised agent by design.


| Layer | Mobile (Android) | Desktop (Windows / macOS / Linux) |
| --- | --- | --- |
| UI / control | Grafana + Hermes via Telegram | Native Tauri app or terminal + Hermes conversational control |
| Brain | Hermes Agent (Termux) | Hermes Agent / OpenClaw / opencode (native) |
| Perception (ADDS) | Termux:API, /proc, /sys | SMART data, WMI/perfmon (Windows), sysfs (Linux), IOKit (macOS), crash dumps |
| Governance (ZeroClaw) | cgroups, thermal, OTA | PowerShell / systemd / launchd policy · restore points · registry backup |
| Foundation | Android + MCUboot A/B | Windows / macOS / Linux + system restore / snapshots (ZFS, APFS, Timeshift) |

The desktop white-box execution model is identical to mobile: the agent proposes a maintenance action, a deterministic rule layer verifies it, the user confirms consequential changes, the system executes within a bounded scope, and every action is recorded in an evidence ledger with a restore point created before any irreversible change. On desktop, the rollback substrate is even stronger than mobile — Windows System Restore, macOS APFS snapshots, and Linux Timeshift or ZFS snapshots provide native, mature, whole-system rollback that MCUboot approximates on mobile.


### The differentiation on desktop: same as mobile, plus fleet longevity

50 Years Phone Desktop differentiates on the same axes as the mobile product — open source, local-first, works on old hardware Microsoft excludes, transparent and reversible, longevity-oriented rather than one-time cleanup. It adds one desktop-specific opportunity: institutional fleet longevity. Schools, libraries, non-profits, and developing-world organisations run large fleets of aging PCs. A 50 Years Phone Desktop agent that keeps a 7-year-old computer lab running for another 5 years, with per-device health governance and predictive failure warnings, has clear institutional value and aligns with the FDE go-to-market from The section "[Palantir FDE: the model 50 Years Phone Phase 2 should copy](part-3.md#palantir-fde-the-model-50-years-phone-phase-2-should-copy)".


| Product | Requires new hardware? | Open source? | Old-machine focus? | Longevity vs one-time? |
| --- | --- | --- | --- | --- |
| Windows Settings agent / Predictive Health | Yes · Copilot+ (40 TOPS NPU, 16GB) | No | No · excludes old PCs | Mixed |
| Advanced SystemCare / IObit / CCleaner | No | No | Partial | One-time cleanup, subscription |
| opencode / OpenClaw (raw) | No | Yes | Yes | Neither · general agent, no health model |
| 50 Years Phone Desktop | No | Yes | Yes · targets excluded machines | Longevity governance + prediction |

**Answering the question directly: AI agents that clean and optimise computers by changing settings themselves**
- Yes, this exists in 2026 · Windows ships an on-device Settings agent that changes settings with permission, plus Predictive Health for failure forecasting
- Open source too · opencode runs PowerShell maintenance from plain English (verified: 36s crash analysis, 1.38GB freed, 26 bloatware apps removed) · OpenClaw Desktop and Hermes run natively on Windows/macOS/Linux
- The gap 50 Years Phone Desktop fills is identical to mobile: Microsoft’s AI maintenance requires new Copilot+ hardware · the old machines that need it most are excluded
- Desktop has an advantage over mobile: no locked sandbox · PowerShell, systemd, and native snapshot rollback (System Restore, APFS, Timeshift) give deeper legitimate access and stronger rollback
- Added desktop opportunity: institutional fleet longevity · keep school, library, and non-profit PC fleets alive for years longer · aligns with the FDE enterprise motion

## Cross-device agents, skill learning, and cloud phone technology

Three connected questions define how 50 Years Phone scales across devices and how it handles the hardware it cannot fix locally. Can the opencode approach (an AI agent executing maintenance from natural language) work on old phones and old computers alike? How does the agent learn skills across different device types, operating systems, and app settings? And what is the 2026 state of cloud phone and cloud gaming technology — the compression, latency, and cloud-compute progress that lets an old device run heavy software it could never run locally?


### Can the opencode approach work on old phones and old computers?

Yes, on both — but through different execution channels, because the two platforms expose system control differently. The opencode pattern is: a natural-language prompt becomes a shell command that the agent runs, observes the result, and iterates. That loop is platform-independent. What changes per platform is the shell and the permission model beneath it.


| Device | Execution channel | What the agent can do | Constraint |
| --- | --- | --- | --- |
| Old computer (Windows) | PowerShell via opencode / OpenClaw | Full maintenance: Event Viewer analysis, disk cleanup, bloatware removal, driver fixes, startup optimisation | Needs user authorisation · no new hardware required |
| Old computer (macOS/Linux) | bash/zsh + launchd/systemd | Cleanup, service management, snapshot-protected changes | Standard user permissions suffice for most tasks |
| Old phone (Android) | Termux + ADB-over-WiFi (The section "[The 50 Years Phone Phase 1 automation: complete implementation](technical-reference-part-2.md#the-50-years-phone-phase-1-automation-complete-implementation)") | Cache clear, settings changes, background limits, thermal and battery monitoring | No root · requires one-time ADB pairing · cannot touch other apps’ private data |
| Old phone (iOS) | Control-plane only (The section "[Can 50 Years Phone run on iPhone? The honest feasibility analysis](technical-reference-part-2.md#can-50-years-phone-run-on-iphone-the-honest-feasibility-analysis)") | Advise on own battery/storage · command a remote agent · run on-device model | Cannot execute system maintenance · iOS forbids it |

The unifying insight: opencode on a computer and the 50 Years Phone cleanup skill on a phone are the same architecture — natural language in, verified shell action out, result observed, evidence logged. The agent brain (Hermes or OpenClaw) is identical across devices. Only the bottom execution layer differs: PowerShell on Windows, bash on Linux/macOS, ADB and Termux on Android. This is why 50 Years Phone can present one consistent conversational interface across a user’s whole fleet — phone, laptop, and desktop — while the governance layer speaks each platform’s native control language underneath.


### How the agent learns skills across devices, OSes, and app settings

This is the hardest and most valuable question. A single hardcoded script cannot cover the diversity of Android vendors, Windows versions, Linux distributions, and the thousands of apps each with its own settings layout. The Cotroneo et al. finding (The section "[Evidence base and precise problem framing: what is proven, what is vision](technical-reference-part-2.md#evidence-base-and-precise-problem-framing-what-is-proven-what-is-vision)") proved aging is device-and-vendor-specific; the corollary is that the fix must be too. 50 Years Phone learns skills through a five-mechanism layered approach rather than a single model.


| Mechanism | How it works | What it handles | Where it lives |
| --- | --- | --- | --- |
| 1. Deterministic skill library | Human-authored, reviewed skills for known tasks (clear cache, limit background) with per-platform variants | The common 80% of maintenance tasks that are stable across devices | ZeroClaw skill catalog · versioned, signed |
| 2. Capability probing | On first run, the agent detects OS version, vendor, available APIs, and permission level, then selects the matching skill variant | Device and OS diversity · picks the right variant automatically | ADDS device-profile detection |
| 3. Vision-language screen understanding | For unknown app settings screens, the on-device VLM reads the UI the way a human would (The section "[Building a mobile computer-use agent: the on-device VLM implementation path](technical-reference-part-2.md#building-a-mobile-computer-use-agent-the-on-device-vlm-implementation-path)") and navigates by what it sees | The long tail of app-specific settings with no API | Mobile CUA · DroidRun + Qwen2-VL fallback |
| 4. Per-device memory | Hermes MEMORY.md records what worked on this specific device and what did not, refining future decisions | This device’s unique aging profile and user preferences | On-device MEMORY.md · user-owned |
| 5. Community skill sharing | Users contribute device profiles and skills to a shared catalog; ARD-style discovery finds the right one at runtime | New devices and new apps the core team never saw | GitHub / ClawHub catalog + ARD discovery (The section "[Sourced references for AI cleaners, and Agentic Resource Discovery (ARD)](technical-reference-part-2.md#sourced-references-for-ai-cleaners-and-agentic-resource-discovery-ard)") |

The learning hierarchy runs cheapest-first: try the deterministic skill (fast, safe, proven), fall back to capability-matched variant selection, fall back to VLM screen navigation only when no skill exists, and record the outcome in per-device memory so the expensive path runs less often over time. The community layer means a skill authored once for a specific Samsung settings layout or a specific WeChat version becomes available to every user with that device or app. This is the same crowdsourced-knowledge model that made SD Maid’s device coverage broad — no central team can enumerate every device and app, so the catalog must be collaborative.

***The agent does not learn one universal model of all devices. It learns a per-device profile, backed by a shared, community-contributed skill catalog, with a vision-language fallback for anything unseen. Deterministic skills handle the common case cheaply; the VLM handles the long tail; per-device memory makes the expensive path rarer over time.***


#### The app-settings problem specifically

App settings are the hardest surface because every app lays them out differently and most expose no API. Three tiers handle this. Tier 1: apps with a public API or documented deep-link (the agent calls it directly). Tier 2: apps with a stable settings UI (a community skill records the navigation path once, e.g. ‘Settings > Storage > Clear Cache’, and it is replayed). Tier 3: apps with unknown or changing UI (the VLM reads the current screen live and navigates by visual understanding, the way the mobile CUA clears WeChat cache while preserving chat history in The section "[The worked example: 'Clear WeChat cache but keep chat history'](technical-reference-part-2.md#the-worked-example-clear-wechat-cache-but-keep-chat-history)"). The tiers degrade gracefully: fast and cheap when a skill exists, capable and general when it does not.


### Cloud phone and cloud gaming technology: 2026 progress

The final question concerns the technology that lets an old, weak device run heavy software by executing it in the cloud — compression, latency, and cloud compute. This matters for 50 Years Phone because it is the mechanism behind Cloud Offload Mode (The section "[Open-Source Stack](technical-reference-part-1.md#open-source-stack)"): when a task is too heavy for the aging local hardware, the phone becomes a thin client and the work happens on a server. 2026 saw substantial, verifiable progress on both cloud gaming and cloud phones.


#### Cloud gaming: the compression and latency numbers


| Metric | 2026 verified state | Source / detail |
| --- | --- | --- |
| End-to-end latency | GeForce Now Ultimate ~81.7ms, Xbox Cloud Gaming ~85ms (PC, 2026 TechTimes analysis) | Under the threshold where lag distracts most players in casual use |
| Codec | AV1 encoding now standard on GeForce Now Ultimate · sharper images at lower bitrate | AV1 + DLSS 4 frame generation + Reflex reduces both bandwidth and input lag |
| AI-driven compression | Roughly 40% lower bandwidth vs earlier solutions | AI-enhanced compression is one of three main 2026 adoption drivers |
| Server hardware | RTX 5080/5090-class Blackwell servers · ~30% more performance · up to 5K 120fps | NVIDIA late-2025 rollout |
| Bandwidth needed | ~30 Mbps stable for 1080p60, ~50 Mbps for 4K60, ~70 Mbps for 4K120 | Stability matters more than peak bandwidth |
| Edge compute | Carriers placing GPU nodes within 20km of population centres · 5G mmWave cutting Wi-Fi latency | Could turn the 80ms rural problem into a 30ms problem |
| Near-future direction | Hybrid compute: server renders, local NPU runs super-resolution upscaling · 30–40% further bandwidth cut projected 2027–2028 | Directly relevant to old phones with weak GPUs but a modern-enough NPU |

The single most important trend for 50 Years Phone is the last row: the emerging hybrid model where the server renders the scene, transmits a compressed stream, and the local device’s NPU runs a super-resolution model to upscale the output. This is the exact architecture an old phone needs — it does not need a powerful GPU if the cloud renders and a modest on-device model upscales. AI-driven compression has already cut bandwidth roughly 40%, and a further 30–40% reduction is projected for 2027–2028, which matters most for exactly the users 50 Years Phone targets: those on older devices and bandwidth-capped connections.


#### Cloud phones: full Android in the cloud

Distinct from cloud gaming, a cloud phone is a complete virtual Android instance running on a cloud server, accessed from any device through a browser or thin client. The 2026 state: the virtual Android cloud phone market was estimated at roughly USD 2.5 billion in 2025 with a projected 25% compound annual growth rate, driven by mobile gaming, app testing, and multi-account management. Providers including Redfinger, VMOS Cloud, GeeLark, and others host full Android systems remotely, letting a user run the latest Android apps on an old or cheap smartphone, because the app actually executes on the server.


| Cloud phone property | Detail | Relevance to 50 Years Phone |
| --- | --- | --- |
| Runs on weak local hardware | Latest Android apps run on old/cheap devices · the app executes on the server, the phone shows the stream | The ultimate Cloud Offload: even the OS runs remotely when local hardware cannot cope |
| 24/7 persistent operation | Runs without draining local battery · good for automation and long tasks | An aging phone with a weak battery can offload always-on tasks to a cloud instance |
| Cross-platform access | Same instance from Windows, macOS, iOS, Android, or a browser | Fits the control-plane model · an iPhone or old laptop can drive it |
| Isolation and privacy | Each instance isolated · no personal data stays on the local device | Aligns with V50YP privacy model when self-hosted · but commercial cloud phones are not local-first |
| The trade-off | Requires constant connectivity · data lives on someone else’s server unless self-hosted | Conflicts with V50YP local-first principle · use only as opt-in offload, never the default |


### How this fits the 50 Years Phone architecture

Cloud phone and cloud gaming technology validate and enable 50 Years Phone’s Cloud Offload Mode, but the project’s principles constrain how they are used. Cloud offload is an opt-in capability upgrade for heavy tasks, never the default and never a dependency. The governance spine stays on-device always (The section "[The central architectural question: on-device vs cloud for Layer 1](technical-reference-part-2.md#the-central-architectural-question-on-device-vs-cloud-for-layer-1)"). The correct use of these technologies for 50 Years Phone is precise.


| Technology | Correct V50YP use | What V50YP must NOT do |
| --- | --- | --- |
| Cloud gaming / hybrid render + local upscale | Offer heavy games and apps as opt-in cloud streams so old GPUs stay useful | Require cloud for basic device function |
| AI compression + edge GPU nodes | Lower the bandwidth bar so users on weak connections can offload when they choose | Assume every user has fibre · always degrade gracefully to local |
| Cloud phone (full remote Android) | Optional: run a too-heavy app in a self-hosted or user-chosen cloud instance, phone as thin client | Move the user’s whole phone to a third-party server by default · that breaks local-first and privacy |
| On-device NPU super-resolution | Use the aging phone’s NPU to upscale cloud-rendered output — the ideal old-phone role | Nothing to avoid · this is the best-fit future direction |

**Answers to the three questions, summarised**
- opencode-style agents work on old phones (Termux + ADB) and old computers (PowerShell/bash) alike · same brain, different execution channel per platform · no new hardware
- Skill learning is five-layered: deterministic skills for the common case, capability probing for OS/vendor diversity, VLM screen-reading for unknown app settings, per-device memory, and a community-shared catalog with ARD discovery
- App settings specifically use three tiers: API/deep-link, recorded UI navigation skill, or live VLM navigation — degrading gracefully from cheap to general
- Cloud gaming in 2026: ~80ms latency, AV1 codec, ~40% AI bandwidth cut, RTX 5080/5090 servers · the hybrid render-plus-local-NPU-upscale model is the ideal fit for old phones
- Cloud phones (USD 2.5B market, 25% CAGR) run full Android remotely so old devices run new apps · V50YP uses this only as opt-in offload, never as a default that breaks local-first

## The skill-learning data strategy: where the agent actually learns from

The most important design question for a cross-device, cross-app agent is not the model architecture — it is the training-data strategy. Where does the agent learn how to operate TikTok, Facebook, a maps app, a bank app, or a settings screen it has never seen? The user’s specific question lists the candidate sources: the phone owner’s own demonstrations, websites, phone-company documentation, pre-training, distillation from other LLMs, world models, and video such as YouTube. The verified research answer is that no single source is sufficient, and in particular learning only from the phone owner is not enough. The correct approach layers multiple sources, each covering a different failure mode of the others.

***The single most important verified finding: an agent trained only on static human demonstrations underperforms badly on real, changing UIs. In the DigiRL study, adding autonomous reinforcement learning from live interaction raised success from 17.7% to 67.2% — a 49.5-point absolute jump — over supervised learning from human demonstrations alone. Learning only from the phone owner is demonstrably not enough.***


### The verified research foundation

Mobile GUI agent learning is a mature research field with concrete, measured findings that directly answer the user’s question. Three results matter most for 50 Years Phone.


| Research finding | Detail | Implication for the data strategy |
| --- | --- | --- |
| Android in the Wild (Rawles et al. 2023) | 715,142 human-collected demonstration episodes across Android versions and device types · instructions from humans, language models, AND technical documents | Large-scale demonstration data is the foundation · and it already mixes human, LLM, and documentation sources |
| DigiRL (Bai et al. 2024) | Autonomous RL from live interaction beat supervised demonstration learning by 49.5 points (17.7% to 67.2%) · no extra human labels needed | Static demonstrations fail on real UI stochasticity · the agent must also learn by trying and observing outcomes |
| UI-TARS, GUI-R1, UI-Venus (2025–2026) | Native VLM agents trained with reinforcement learning on GUI action prediction · R1-style reasoning | The 2026 state of the art combines VLM pre-training, demonstration data, and RL — not any one alone |

The through-line across all three: demonstrations teach the agent what a task looks like, but only interaction with a live, changing UI teaches it to succeed when the screen does not match the demonstration — a new app version, a popup, a slow load, an A/B-tested layout. This is why learning only from one phone owner’s recorded taps is insufficient: it captures a snapshot, not the ability to recover when reality diverges from the snapshot.


### Evaluating each source the user proposed

Each candidate learning source has a specific strength and a specific blind spot. The correct strategy uses each for what it is good at and covers its blind spot with another.


| Source | What it teaches well | Blind spot | Role in 50 Years Phone |
| --- | --- | --- | --- |
| Phone owner’s own use | This user’s preferences, their specific apps, their device’s quirks | Only a snapshot · no recovery from change · tiny data · privacy-sensitive | Personalisation layer only · never the sole source · stays on-device |
| Websites / official app help pages | Documented steps, menu structures, official settings paths | Often outdated · marketing not mechanics · no pixel-level UI | Skill seeding · Firecrawl-crawled (The section "[Firecrawl and the website-to-chat toolchain for offline knowledge access](technical-reference-part-2.md#firecrawl-and-the-website-to-chat-toolchain-for-offline-knowledge-access)") into step templates |
| Phone-company / OEM documentation | Vendor-specific settings layouts, ADB commands, device APIs | Incomplete · vendor-specific · rarely covers third-party apps | Capability probing (The section "[How the agent learns skills across devices, OSes, and app settings](#how-the-agent-learns-skills-across-devices-oses-and-app-settings)") · authoritative for system settings |
| Pre-training (base VLM) | General vision, language, UI conventions, common-sense navigation | No decision-centric skill · sub-optimal off-the-shelf (DigiRL finding) | The foundation model · Qwen2-VL / Bonsai · must be fine-tuned on top |
| Distillation from a larger LLM | Cheap transfer of a big model’s reasoning into a small on-device model | Inherits the teacher’s errors · needs a good teacher · static | Trains the small on-device model · the practical path to a 1.7B agent |
| World model | Predicting what a screen will do before acting · planning ahead (The section "[Satellite fault-tolerance techniques applied to 50 Years Phone](technical-reference-part-2.md#satellite-fault-tolerance-techniques-applied-to-50-years-phone)") | Hard to build for arbitrary apps · research-stage for GUIs | Phase 2–3 · simulate a skill’s effect before running it |
| Video (YouTube tutorials, screen recordings) | Huge free supply of real task demonstrations across apps and versions | Noisy · needs alignment of narration to actions · no ground-truth action labels | Scalable demonstration mining · a promising research track, not Phase 1 |


### Why learning only from the phone owner fails

The user’s direct question — is learning from the phone owner enough? — has a clear answer: no, for four concrete reasons. First, data volume: one person generates a tiny amount of interaction data, far too little to cover the space of apps and screens. Second, the snapshot problem: recorded taps capture what worked once, not how to recover when TikTok ships a new layout next week. Third, the cold-start problem: a brand-new user has given the agent zero demonstrations, yet the agent must work on day one. Fourth, privacy: harvesting a user’s every tap to train a model is exactly the surveillance 50 Years Phone exists to avoid. The phone owner’s data is essential for personalisation but disqualified as the primary skill source on all four counts.

***The phone owner’s own behaviour is the personalisation signal, not the skill-acquisition source. The agent must arrive already knowing how to operate TikTok, Facebook, and a maps app — learned from shared data before it ever meets this user — then adapt to this user’s preferences on top. Skill first, personalisation second.***


### The 50 Years Phone layered learning strategy

Combining the research findings and the source evaluation produces a concrete five-layer learning strategy, ordered from how the agent knows things on day one to how it improves over time.


| Layer | Source | What it provides | When it runs |
| --- | --- | --- | --- |
| 1. Foundation | Pre-trained VLM (Qwen2-VL / Bonsai) + public GUI datasets (Android in the Wild) | General UI understanding · how apps and settings screens work in general | Baked in before shipping |
| 2. Skill catalog | Community-contributed skills + docs crawled from official help pages (Firecrawl) | Known task paths for popular apps: TikTok cache, Facebook data, maps offline | Downloaded and updated over time |
| 3. Live interaction (RL) | Autonomous trial-and-observe on the actual device, DigiRL-style | Recovery from real UI change · the 49.5-point improvement over demos alone | Continuously, safely, with confirmation gates |
| 4. Distillation | A larger cloud LLM teaches the small on-device model new skills | Keeps the 1.7B on-device agent current without cloud dependency at run time | Periodic model updates |
| 5. Personalisation | This phone owner’s preferences and corrections (MEMORY.md) | Adapts known skills to this user · never the primary skill source | On-device, continuously, private |

The ordering is the strategy. The agent ships already competent from layers 1 and 2 (foundation plus community skills), so it works on day one for a brand-new user with zero personal data — solving the cold-start problem. It improves on the specific device through layer 3 (safe live interaction), stays current through layer 4 (distillation from a larger model), and personalises through layer 5 (the owner’s corrections). The phone owner’s data appears only in layer 5, as the thin personalisation layer on top of a stack that already knows how to operate the apps.


#### Worked example: learning to manage TikTok, Facebook, and a maps app


| App / task | How the agent learns it | Fallback if the UI is unknown |
| --- | --- | --- |
| TikTok — clear cache, keep data | Community skill records the path Settings > Free up space > Clear cache · seeded from TikTok help docs | VLM reads the current screen live and navigates visually (The section "[The worked example: 'Clear WeChat cache but keep chat history'](technical-reference-part-2.md#the-worked-example-clear-wechat-cache-but-keep-chat-history)") |
| Facebook — limit background, clear media | Community skill + OEM battery-restriction path · known settings navigation | VLM identifies the media/cache entries on screen and confirms with user |
| Maps app — download offline area, cut data use | Skill seeded from official maps help · offline-map download steps | VLM recognises the download control and dispatches the tap |
| Any new app the agent has never seen | No skill exists yet · agent uses foundation UI understanding + live VLM | Records what worked as a new community skill for the next user |

Critically, once one user’s agent successfully works out how to manage a new TikTok version through live VLM navigation, that successful path can be contributed back as a community skill (The section "[How the agent learns skills across devices, OSes, and app settings](#how-the-agent-learns-skills-across-devices-oses-and-app-settings)"), so the next user’s agent uses the cheap, fast, proven skill rather than re-deriving it. The system gets collectively smarter over time without any individual user’s private data being shared — only the anonymised, generalised skill path is contributed, never the user’s content or behaviour.

**The answer to the learning-sources question**
- Learning only from the phone owner is NOT enough — too little data, only a snapshot, fails on UI change, cold-start on day one, and privacy-violating as a primary source
- Verified: autonomous RL from live interaction beat human-demonstration learning by 49.5 points (DigiRL) — the agent must learn by trying, not just by watching
- Use every source for its strength: pre-training for general UI sense, public datasets and crawled docs for known skills, live RL for recovery from change, distillation to keep the small model current, world model to simulate before acting, and video as a future scalable demonstration source
- The phone owner’s data is the personalisation layer only — layer 5 on top of a stack that already knows the apps
- Community skill sharing makes the system collectively smarter: one agent solves a new app, the generalised path (never the private data) becomes a skill for everyone

## The computer and laptop market: a step-by-step go-to-market branch

The section "[Extending 50 Years Phone to computers: the desktop agent landscape](technical-reference-part-2.md#extending-50-years-phone-to-computers-the-desktop-agent-landscape)" established that 50 Years Phone Desktop is technically feasible and that the agent components already exist. This section defines the go-to-market for the desktop branch specifically, step by step, anchored to a market event that makes the timing exceptional: the end of Windows 10 support in October 2025, which stranded hundreds of millions of functional computers. The desktop branch is not a dilution of the phone project; it is a parallel market with an even sharper, time-bound catalyst.


### The catalyst: the Windows 10 end-of-life e-waste event

Microsoft ended mainstream support for Windows 10 on October 14, 2025. Because Windows 11 requires TPM 2.0 and other hardware many older machines lack, a very large installed base of functional computers cannot upgrade. The verified scale of this event is the single strongest market driver for the desktop branch.


| Verified figure | Detail | Source context |
| --- | --- | --- |
| ~240 million PCs | Canalys estimate of Windows 10 machines that cannot meet Windows 11 requirements — about one fifth of all computers | Widely cited across Canalys, Tom’s Hardware, TechRadar |
| Up to 400 million | US PIRG’s higher estimate of Windows 10 PCs at risk of the scrapheap | PIRG forecast |
| 130–155 million devices | One academic estimate of functional devices facing premature disposal | ‘The End of Windows 10 and the Rise of Digital Waste’ (2025) |
| ~1.06 billion pounds of e-waste | Potential e-waste from the transition — equivalent to 320,000 cars | IT asset disposition industry analysis |
| 320–350 million laptops | Entering refresh cycles between late 2026 and 2028 | IT asset disposition sector tracking |
| 43% still on Windows 10 | Even after Windows 11 passed it in share, a large proportion of PCs remained on Windows 10 into the deadline | StatCounter / market trackers |

***Microsoft stranded an estimated 240 million functional computers by ending Windows 10 support in October 2025. These machines still work. Their owners do not want to buy new hardware or throw them away. 50 Years Phone Desktop keeps them fast, secure, and useful — exactly the mobile thesis, applied to a market with a hard, already-triggered deadline.***

The parallel to the mobile thesis is exact. On phones, software bloat and abandoned ecosystems strand functional devices. On computers, a single OS-support decision stranded a fifth of all PCs on one day. The victims are identical to the mobile target segment: individuals and institutions with working hardware, limited budgets, and no desire to generate e-waste. The desktop branch inherits the entire 50 Years Phone value proposition and adds a concrete, dated, widely-reported catalyst.


### The step-by-step go-to-market for the desktop branch

The desktop branch follows the same staged, evidence-first discipline as the mobile launch (The section "[The execution path for a single founder](technical-reference-part-2.md#the-execution-path-for-a-single-founder)" and the launch guide), adapted for the computer market. Each step has a clear entry and exit condition.


#### Step 1 — Ship the Windows 10 rescue tool (weeks 1–4)

Build the narrowest useful product first: a single tool that makes a stranded Windows 10 machine fast and clean again. It wraps the verified opencode-style capability (The section "[The open-source desktop agents: OpenClaw, opencode, Hermes](technical-reference-part-2.md#the-open-source-desktop-agents-openclaw-opencode-hermes)") into a friendly interface: analyse the machine, remove bloatware, clean disk, optimise startup, and report health. No account, no subscription, direct download. The entry condition is the existing agent components; the exit condition is a working tool that visibly speeds up a real old laptop, with before-and-after numbers.


#### Step 2 — Launch to the Windows 10 refugee community (weeks 4–8)

The audience already exists and is actively searching for options. Communities of users seeking to keep Windows 10 machines alive — on Reddit (r/Windows10, r/pcmasterrace, r/linux4noobs), on repair-focused forums, and around Right-to-Repair groups — are the launch target. Post a Show HN and community threads with the before-and-after benchmark from Step 1. Position explicitly against the two default options users hate: pay Microsoft for extended updates, or buy a new PC. The exit condition is the first cohort of real users and their feedback.


#### Step 3 — Add the Linux migration path (months 2–4)

For machines where staying on Windows 10 is untenable, offer an AI-guided migration to a lightweight Linux distribution — the agent assesses the hardware, recommends a suitable distro, backs up data, and walks the user through installation conversationally. This directly answers the ‘my PC can’t run Windows 11’ problem for users willing to switch OS, and it aligns with the open-source ethos. The exit condition is a repeatable, low-failure migration flow for the most common device models.


#### Step 4 — The institutional fleet offering (months 4–12)

Schools, libraries, non-profits, and small businesses hold large fleets of the stranded machines and face ESG and cost pressure to neither buy new nor create e-waste. Offer 50 Years Phone Desktop as a fleet-management tool: central health dashboard, per-device predictive failure warnings, and documented life-extension for compliance reporting. This is the FDE motion from The section "[Palantir FDE: the model 50 Years Phone Phase 2 should copy](technical-reference-part-2.md#palantir-fde-the-model-50-years-phone-phase-2-should-copy)" applied to desktop — embed with the first institutions, build fleet profiles, and let the compliance value (CSRD, e-waste reduction reporting) drive adoption. The exit condition is the first paying institutional pilots.


#### Step 5 — The cross-device unified offering (months 12+)

Once the desktop branch has traction, unify it with the mobile product: one 50 Years Phone account governing a household or institution’s phones, laptops, and desktops through one conversational interface, with the agent brain shared across all devices (The section "[Can the opencode approach work on old phones and old computers?](#can-the-opencode-approach-work-on-old-phones-and-old-computers)"). This is the durable end state — a single longevity governor for a user’s entire fleet of aging hardware. The exit condition is retention and word-of-mouth across device types.


| Step | Timeframe | Deliverable | Exit condition |
| --- | --- | --- | --- |
| 1. Windows 10 rescue tool | Weeks 1–4 | Direct-download tool: debloat, clean, optimise, health report | Visible speedup on a real old laptop, with numbers |
| 2. Community launch | Weeks 4–8 | Show HN + Windows 10 community posts with before/after | First user cohort and feedback |
| 3. Linux migration path | Months 2–4 | AI-guided assessment, backup, and install to lightweight Linux | Repeatable low-failure migration for common models |
| 4. Institutional fleet | Months 4–12 | Fleet dashboard, predictive warnings, compliance-ready life-extension records | First paying institutional pilots |
| 5. Cross-device unified | Months 12+ | One account governing phones + laptops + desktops | Retention and word-of-mouth across device types |


### The desktop competitive position at launch

The desktop branch launches into a market where the alternatives are well-known and each has a clear weakness 50 Years Phone Desktop addresses.


| User’s current option | Cost / downside | 50 Years Phone Desktop advantage |
| --- | --- | --- |
| Buy a new Windows 11 PC | Hundreds of dollars · discards a working machine · e-waste | Keeps the existing machine · free core · no e-waste |
| Pay Microsoft for Extended Security Updates | Annual fee · no new features · time-limited (ends 2026 for consumers) | Ongoing optimisation, not just security patches · open source |
| Third-party micropatch service (0patch) | Annual per-machine fee · security only · no optimisation | Full health governance, not only patching |
| Advanced SystemCare / CCleaner | Subscription · ads · privacy concerns · one-time cleanup | Local-first · transparent · predictive · longevity-oriented |
| Switch to Linux unaided | Technical barrier · data-loss risk · app compatibility fear | AI-guided migration · conversational · backup-protected |
| Do nothing (run unsupported) | Escalating security and compliance risk | Keeps the machine secure-enough and optimised, or guides a safe migration |


### Why the desktop branch strengthens rather than dilutes the project

A reasonable concern is that adding a desktop branch splits focus. Three factors make it additive rather than dilutive. First, the agent brain is shared: Hermes, OpenClaw, and the white-box execution model are the same across phone and computer — only the bottom execution layer differs, so most engineering is reused. Second, the desktop market has a sharper catalyst: the Windows 10 deadline is dated, quantified, and widely reported, giving the desktop branch a clearer near-term wedge than the diffuse mobile slowdown problem. Third, the two branches reinforce the same narrative and the same institutional buyers — a school that adopts 50 Years Phone Desktop for its PC lab is a natural adopter for its aging phone and tablet fleet too.

**The desktop branch, in one view**
- Catalyst: ~240 million functional PCs stranded by Windows 10 end-of-life (Oct 2025) · a dated, quantified, widely-reported market event
- Step 1: a Windows 10 rescue tool (debloat + clean + optimise) · weeks, not months · direct download
- Step 2: launch to the Windows 10 refugee community with before/after numbers
- Step 3: AI-guided Linux migration for machines that must leave Windows
- Step 4: institutional fleet offering · FDE motion · ESG and e-waste compliance value
- Step 5: unify phone + laptop + desktop under one longevity governor
- Additive, not dilutive: shared agent brain, sharper catalyst, same institutional buyers as the mobile product

## Usable technology stack, separated by device type

This section reorganises the verified, usable technologies from across this document by the device they run on: Android phones, iPhones, and computers/laptops. The purpose is practical — when building for a specific device, this is the shopping list of proven components to adopt rather than reinvent. Every item here has been verified elsewhere in this document; this is the device-indexed summary. A final shared layer lists what is common across all devices.

***The consistent finding across two independent July 2026 technology reviews: the hard substrate is solved and open source on every device type. On-device agents, non-root permissions, local models, and safe-rollback update systems all exist as mature components. 50 Years Phone’s original work is the longevity-governance layer on top — the same conclusion on every platform.***


### Android phones — the primary platform

Android is Phase 1 because it is where the governance thesis is fully provable and where the three billion aging devices are. The stack is the most complete here.


#### Agent substrate


| Technology | What it provides | How V50YP uses it |
| --- | --- | --- |
| OpenMinis | Native Alpine Linux sandbox (PRoot), Shizuku, skills, memory, multi-model, cross-platform | Best cross-platform foundation · fork or add longevity skills on top |
| Operit AI | Full Ubuntu 24 environment, MNN + llama.cpp local models, GUI automation (AutoGLM + virtual screen), 40+ tools, MCP | Strongest Android-only base · ship Device Doctor as an Operit SKILL package |
| Termux + proot-distro | The Phase 0/1 Linux environment for scripts | Stage 0 telemetry and cleanup scripts (The section "[The 50 Years Phone Phase 1 automation: complete implementation](technical-reference-part-2.md#the-50-years-phone-phase-1-automation-complete-implementation)") |
| DroidRun / PokeClaw / CellClaw / OpenDroid | Local-first accessibility + ADB UI automation agents | Reference implementations and UI-execution layer (The section "[TuriX-CUA and the mobile computer-use agent gap](technical-reference-part-2.md#turix-cua-and-the-mobile-computer-use-agent-gap)") |
| Google ADK + Gemini Nano / AppFunctions | Official on-device agent framework + MCP-like function calling | Lower-risk official-path option for future compatibility |


#### Non-root permission layer


| Technology | Status | Notes |
| --- | --- | --- |
| Shizuku | The standard · ADB-level system APIs without root | Best current path · Wireless Debugging (Android 11+) or USB · preserves Play Integrity |
| ADB-over-WiFi (manual) | Works, no root | Stage 1 scripts · re-pair after reboot (The section "[The 50 Years Phone Phase 1 automation: complete implementation](technical-reference-part-2.md#the-50-years-phone-phase-1-automation-complete-implementation)") |
| Dhizuku (Device Owner sharing) | Alternative | Fallback or complementary permission channel |
| Accessibility services | Alternative | For UI automation where system APIs are unavailable |
| RISK: Google local-ADB restriction | Under evaluation, July 2026 | Could affect Shizuku AND Termux · keep the permission channel modular (The section "[Resolving the hard question: how a non-root app gains permission to act](part-1.md#resolving-the-hard-question-how-a-non-root-app-gains-permission-to-act)") |


#### Device health, resource control, and safe updates (the differentiator)


| Technology | Capability | V50YP layer |
| --- | --- | --- |
| cgroups v1/v2 + Task Profiles | Android-native CPU, memory, I/O resource control | ZeroClaw governor · background quotas, app freezing |
| Android Thermal HAL + Service | Official temperature monitoring and throttling signals | ADDS thermal telemetry |
| TensorFlow Lite / LiteRT battery + thermal models | On-device predictive failure models | Phone World Model · 'battery will fail in X months' |
| Process Memory Guardian Daemon (pmgd) | Android-native memory-limit enforcement | ZeroClaw memory governance |
| Adaptive Battery / App Standby Buckets | System app-usage prediction, monitorable via Shizuku/ADB | ADDS input signal |
| Android A/B (seamless) updates | Native dual-slot updates with automatic rollback | Maps to the MCUboot/Voyager safe-update pattern |
| Universal Android Debloater (UAD-ng) | Safe bloat removal via Shizuku/ADB | Debloat skill (The section "[Win11Debloat: the desktop precedent for 50 Years Phone’s Android debloat](technical-reference-part-2.md#win11debloat-the-desktop-precedent-for-50-years-phones-android-debloat)" discipline) |


### iPhones — control plane plus on-device inference only

As established in The section "[Can 50 Years Phone run on iPhone? The honest feasibility analysis](technical-reference-part-2.md#can-50-years-phone-run-on-iphone-the-honest-feasibility-analysis)", the full governance layer cannot run on iOS — Apple forbids the background daemons, cgroups, ADB, and cross-app access it requires. What can run is a control-plane companion plus on-device inference. The usable stack is therefore narrower but real.


| Technology | What it provides | How V50YP uses it |
| --- | --- | --- |
| Hermex (uzairansaruzi/hermex) | Native SwiftUI app controlling a self-hosted Hermes server · no relay | The proven control-plane pattern · iPhone commands a V50YP agent on other hardware |
| OpenMinis (iOS build) | iSH-based Linux sandbox, deep iOS integration (Health, Calendar, HomeKit, etc.), skills, memory | The most capable on-device iOS agent substrate available |
| PrismML Bonsai (iOS XCFramework) | 1-bit and 1.58-bit ternary local models · ships an iOS XCFramework | On-device private inference on iPhone (The section "[What CAN run on iPhone: the control-plane + inference subset](technical-reference-part-2.md#what-can-run-on-iphone-the-control-plane--inference-subset)") |
| iOS public APIs (BatteryState, storage) | Read own-device battery and storage · advisory only | Own-device health advice (cannot act on the system) |
| OpenDisplay (peetzweg/opendisplay) | iPhone as a second monitor for a Mac · self-hosted, no relay | Reference for phone-as-repurposable-hardware |

The honest boundary repeats here: on iPhone, 50 Years Phone Companion advises about the device’s own battery and storage, runs a genuinely private on-device model, and acts as the native cockpit for a 50 Years Phone agent governing Android or home-node hardware — but it cannot clear another app’s cache, freeze a process, or set a thermal policy. It is a companion, not a governor. iPhone is a Phase 2+ addition, not Phase 1.


### Computers and laptops — Windows, macOS, Linux

The desktop branch (The section "[Extending 50 Years Phone to computers: the desktop agent landscape](technical-reference-part-2.md#extending-50-years-phone-to-computers-the-desktop-agent-landscape)", 92) has an advantage over mobile: no locked sandbox. PowerShell, systemd, and launchd give a user-authorised agent deep legitimate access by design, and native whole-system rollback is more mature than on mobile.


#### Agent substrate


| Technology | Platform | How V50YP uses it |
| --- | --- | --- |
| opencode | Windows/macOS/Linux | Verified: PowerShell maintenance from plain English · 36s crash analysis, 1.38GB freed, 26 bloatware removed (The section "[The open-source desktop agents: OpenClaw, opencode, Hermes](technical-reference-part-2.md#the-open-source-desktop-agents-openclaw-opencode-hermes)") |
| OpenClaw Desktop / OpenClaw core | Windows/macOS/Linux | Native agent framework · one-click Windows installer |
| OpenAgents | macOS/Windows/Linux | Launcher/daemon running OpenClaw, Hermes as background agents |
| Hermes Agent (native) | Cross-platform | The brain layer · same as mobile, native on desktop |


#### Health, control, and safe rollback


| Technology | Platform | Capability |
| --- | --- | --- |
| PowerShell / systemd / launchd | Win / Linux / macOS | Native system control · the ZeroClaw execution layer on desktop |
| SMART data + WMI/perfmon/sysfs/IOKit | All | ADDS telemetry source: disk health, temps, fan speed, crash dumps |
| Windows System Restore | Windows | Native whole-system rollback before any change |
| APFS snapshots | macOS | Native filesystem rollback |
| Timeshift / ZFS / Btrfs snapshots | Linux | Native whole-system rollback |
| Win11Debloat (Raphire) | Windows | Reference for backup-before-change debloat (The section "[Win11Debloat: the desktop precedent for 50 Years Phone’s Android debloat](technical-reference-part-2.md#win11debloat-the-desktop-precedent-for-50-years-phones-android-debloat)") |
| Windows Predictive Health (reference) | Windows (Copilot+) | Microsoft’s own ML failure forecasting · the model V50YP brings to excluded old hardware |

The desktop catalyst remains the Windows 10 end-of-support event: roughly 240 million functional PCs stranded, the sharpest, most time-bound market wedge in the whole project (The section "[The computer and laptop market: a step-by-step go-to-market branch](#the-computer-and-laptop-market-a-step-by-step-go-to-market-branch)").


### Shared across all devices

Some layers are identical regardless of device — they are what makes 50 Years Phone one product across a whole fleet rather than three separate tools.


| Technology | Role | Applies to |
| --- | --- | --- |
| Hermes Agent / OpenClaw | The shared agent brain · natural-language intent, memory | Phone + iPhone (remote) + computer |
| Local inference: llama.cpp, MNN, ONNX Runtime Mobile, PrismML Bonsai | On-device models · no cloud dependency | All · model choice varies by RAM |
| MCP + A2A + ARD | Protocol stack: discover, invoke, hand off (The section "[Agent communication architecture: MBSE, MCP, guardrails, and the complete protocol stack](technical-reference-part-2.md#agent-communication-architecture-mbse-mcp-guardrails-and-the-complete-protocol-stack)", 88) | All · Layer 2 service agents |
| MEMORY.md + skill catalog | Per-device memory + community-shared skills (The section "[Cross-device agents, skill learning, and cloud phone technology](#cross-device-agents-skill-learning-and-cloud-phone-technology)"–91) | All |
| White-box execution + evidence ledger | AI proposes, rules verify, user confirms, ledger records (The section "[White-box AI execution system: the architecture for verifiable agents](technical-reference-part-2.md#white-box-ai-execution-system-the-architecture-for-verifiable-agents)") | All · the trust model |
| MCUboot A/B pattern / native rollback | Safe update with automatic revert | All · native substrate differs per platform |
| NASA cFS-style modularity | Architectural north star: modular, hot-swappable, platform-independent | All · the design philosophy |

postmarketOS and its new immutable variant Duranium (announced March 2026) are worth tracking as the Phase 2/3 reference for a full-OS-replacement path. Duranium keeps the core OS read-only and applies updates as complete verified images that either work or roll back automatically — built on systemd-sysupdate, systemd-repart, and verity, with Flatpak for apps. It is the exact immutable, auto-rollback reliability model 50 Years Phone aims for, proven on real mobile Linux hardware, though it has higher hardware requirements and does not run on every postmarketOS device.

**The device-separated stack, summarised**
- Android (Phase 1): OpenMinis or Operit substrate + Shizuku permissions + cgroups/Thermal HAL + TFLite prediction + A/B rollback — the most complete stack
- iPhone (Phase 2+): Hermex control-plane + OpenMinis iOS + Bonsai on-device model — companion only, cannot govern the system
- Computer (parallel branch): opencode/OpenClaw + PowerShell/systemd + native snapshots (System Restore, APFS, Timeshift) — deeper access, stronger rollback than mobile
- Shared: Hermes brain, local models, MCP/A2A/ARD, MEMORY.md, white-box execution, cFS modularity — what makes it one product across the fleet
- On every device the hard substrate is solved and open source · the longevity governor on top is the original work

## Verified desktop voice-control references, and factory-reset model persistence

Two short but practical additions: first, two verified open-source desktop projects (WinVoice and talk2windows) that implement the exact intent-to-command-with-confirmation loop the 50 Years Phone desktop branch needs; second, the design answer to a sharp question raised in community feedback — if a factory reset wipes everything, does it delete the on-device AI model, and what should be designed so that a reset is a recoverable event rather than a loss.


### WinVoice and talk2windows: verified desktop intent-to-action references

Two open-source projects confirm that the natural-language-to-system-command pattern already works on the desktop with the confirmation gate 50 Years Phone requires. They are references to learn from, not competitors — neither is a longevity or device-health governor.


| Project | What it does | Verified detail | Relevance to V50YP Desktop |
| --- | --- | --- | --- |
| WinVoice (github.com/Clebson-Torres/WinVoice) | Offline Windows voice assistant · turns natural language into PowerShell and executes it | Uses local Ollama + Gemma (gemma3:4b) · confirms by voice before executing · CPU fallback if no GPU · prompt-driven command mapping in prompts.py | The clearest existing implementation of intent → PowerShell → confirm → execute · exactly the Device Doctor loop on desktop (The section "[Microsoft Mu as the blueprint: building a small settings model for old phones](part-1.md#microsoft-mu-as-the-blueprint-building-a-small-settings-model-for-old-phones)") |
| talk2windows (github.com/fleschutz/talk2windows) | Controls the Windows desktop by voice · maps spoken commands to PowerShell scripts | Wake-word + verb-subject command scheme · large library of ready PowerShell scripts · uses Serenade for speech | A catalogue of proven desktop maintenance/control scripts to adapt as ZeroClaw desktop skills |

The key lesson from WinVoice is that it validates the whole architecture on the desktop with a small local model: it takes a spoken request, has a local Ollama model translate it to a PowerShell command guided by a strict prompt, confirms by voice, and only then executes. That is the same pipeline as the 50 Years Phone Device Doctor — intent in, a small model maps to an action, the user confirms, the system executes — running fully offline. It is a working desktop proof of the The section "[Microsoft Mu as the blueprint: building a small settings model for old phones](part-1.md#microsoft-mu-as-the-blueprint-building-a-small-settings-model-for-old-phones)" Mu-style pattern using open components. talk2windows contributes a large, ready-made library of PowerShell control scripts that can be adapted into the desktop skill catalogue rather than written from scratch. Note that a specific project named ‘EVA’ raised in the same discussion could not be verified against a clear repository and is therefore not asserted here.

***WinVoice proves the Device Doctor loop already works on the desktop with a small offline model: natural language in, local model maps to a PowerShell command, confirm, execute — fully offline. 50 Years Phone Desktop adds what WinVoice does not have: device-health telemetry, predictive maintenance, and the longevity focus.***


### Factory reset and the on-device model: designing for recoverability

A pointed and fair community question: a factory reset is one of the most effective things a user can do to an old phone — but a factory reset erases the entire user-data partition, which would include the 50 Years Phone app, its on-device model, and its accumulated data. Does that not destroy the product’s value? The answer is that a reset should be designed as a recoverable event, and doing so turns the concern into a feature that reinforces the local-first, user-owned-data principle.

The design separates three kinds of state by how they are restored after a reset. The model and app are re-downloadable and therefore disposable; the user’s own health history and preferences are precious and must be backed up under the user’s control; and nothing important may live only in app-private storage where a reset is the single point of failure.


| State | Survives factory reset? | Recovery method | Design rule |
| --- | --- | --- | --- |
| The app itself | No | Reinstall from store / APK | Disposable · always re-installable |
| The on-device model (~200MB GGUF) | No | Re-download or re-bundle in the APK on first run | Disposable · treat as a cache, never as unique data |
| User health history + MEMORY.md + evidence ledger | No, unless exported | Restore from the user’s own backup (their cloud or a file they hold) | Precious · one-tap export/import · user owns it |
| Community skills the device used | No | Re-fetch from the catalogue | Disposable · catalogue is the source of truth |


#### The model is a cache, not a treasure

The on-device model is roughly a 200MB quantised file bundled in the app or fetched on first run (The section "[Can it run on an OLD phone? Yes — small models are ideal for legacy hardware](part-1.md#can-it-run-on-an-old-phone-yes--small-models-are-ideal-for-legacy-hardware)"). If a factory reset removes it, the user reinstalls the app and the model returns unchanged — there is nothing unique in the model that a reset can destroy. The model should therefore be treated architecturally as a cache: reproducible, re-downloadable, and never the sole home of anything the user would miss.


#### The user profile is the treasure, and it must be portable

What is genuinely valuable and irreplaceable is the per-device learning: the MEMORY.md of what worked on this phone, the user’s preferences, and the evidence ledger of past actions (The section "[Cross-device agents, skill learning, and cloud phone technology](#cross-device-agents-skill-learning-and-cloud-phone-technology)"–91). This is exactly the data that must never live only in app-private storage. The design requirement is a one-tap ‘export my profile’ that writes an encrypted file to a location the user controls — their own cloud account or a file they keep — and a matching ‘restore my profile’ after reinstall. This honours the local-first, no-relay principle: the backup is the user’s, not the project’s, and the project never holds a copy.

```
After a factory reset, recovery is:
  1. Reinstall Setting For Me  (app returns)
  2. First run re-fetches the model  (~200MB, returns unchanged)
  3. Tap 'Restore my profile' -> load the user's own backup
     (MEMORY.md + preferences + ledger return)
  Result: the reset cleaned the phone AND the Doctor came back
          with its memory intact - a recoverable event, not a loss.
```

This design also answers the deeper point behind the community critique that a factory reset often does not make an old phone dramatically faster (discussed with the evidence base in The section "[Evidence base and precise problem framing: what is proven, what is vision](technical-reference-part-2.md#evidence-base-and-precise-problem-framing-what-is-proven-what-is-vision)"). A reset wipes the software layer — including the model — but it cannot touch physical battery wear or thermal degradation, and it does not prevent software aging from recurring as apps are reinstalled and used. 50 Years Phone is precisely the layer that keeps the phone healthy after the reset, continuously, and that predicts the physical degradation a reset can never address. The correct framing is that a factory reset and 50 Years Phone are complementary: the reset is a one-time clean slate, and the Device Doctor is the ongoing maintenance that keeps the slate clean and forecasts the hardware problems a reset ignores.

**The two additions, summarised**
- WinVoice (Clebson-Torres/WinVoice) and talk2windows (fleschutz/talk2windows) are verified open-source desktop references · WinVoice proves the offline intent → PowerShell → confirm → execute loop with a small local model · talk2windows offers a ready library of control scripts
- ‘EVA’ from the same discussion is not verified and is not asserted as a reference
- Factory reset erases the app, the model, and app-private data — by design · the model is a ~200MB re-downloadable cache, not unique data, so its loss is trivial
- The precious state is the user’s MEMORY.md, preferences, and evidence ledger · provide one-tap encrypted export/import to a user-owned location so a reset is recoverable and honours local-first
- A reset and 50 Years Phone are complementary: the reset is a one-time clean slate, the Device Doctor is ongoing maintenance and predicts the physical battery/thermal aging a reset cannot fix
