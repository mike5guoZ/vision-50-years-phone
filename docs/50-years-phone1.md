---
title: "50-years-phone?"
date: 2026-12-30
---
# 50 Years Phone? — Technical Reference

A research log kept while designing a free, open-source diagnostic layer for phones their makers have stopped supporting. One hundred sections, about 128,000 words, written between 2026 and the end of that year.

**Read this first.** The document was built by appending, and partway through, the project's architecture was reversed. It is therefore grouped by subject rather than by date, and the parts are ordered so that what is currently true comes first. The final part records designs that were abandoned; it is labelled as such.

| Part | What is in it |
| --- | --- |
| [part-1.md](part-1.md) | Where the project stands |
| [part-2.md](part-2.md) | The problem, and the evidence for it |
| [part-3.md](part-3.md) | Market, competitors and ecosystem |
| [part-4.md](part-4.md) | Desktop and cross-device |
| [part-5.md](part-5.md) | Superseded architecture (kept as a record) |

## Where the project stands

> The current position. Everything here reflects the design after the architecture was reversed, and supersedes anything that contradicts it elsewhere in this document.

- [Strategic rethink: the AI Device Doctor as the market-first Phase 1](part-1.md#strategic-rethink-the-ai-device-doctor-as-the-market-first-phase-1)
- [Evidence base and precise problem framing: what is proven, what is vision](part-1.md#evidence-base-and-precise-problem-framing-what-is-proven-what-is-vision)
- [The four capabilities: maturity assessment and the assembly strategy](part-1.md#the-four-capabilities-maturity-assessment-and-the-assembly-strategy)
- [Microsoft Mu as the blueprint: building a small settings model for old phones](part-1.md#microsoft-mu-as-the-blueprint-building-a-small-settings-model-for-old-phones)
- [Practical MVP decisions: cleaners, security, the model, and the name](part-1.md#practical-mvp-decisions-cleaners-security-the-model-and-the-name)
- [Correction to the section "[TuriX-CUA and the mobile computer-use agent gap](technical-reference-part-2.md#turix-cua-and-the-mobile-computer-use-agent-gap)" and 81: open-source mobile agents now exist](part-1.md#correction-to-the-section-turix-cua-and-the-mobile-computer-use-agent-gaptechnical-reference-part-2mdturix-cua-and-the-mobile-computer-use-agent-gap-and-81-open-source-mobile-agents-now-exist)
- [CLI-Anything: manufacturing agent legibility, and why it stops at the phone](part-1.md#cli-anything-manufacturing-agent-legibility-and-why-it-stops-at-the-phone)
- [The alternative mobile OS industry's response to AI, 2025-2026](part-1.md#the-alternative-mobile-os-industrys-response-to-ai-2025-2026)
- [Hard Constraints and Honest Limitations](part-1.md#hard-constraints-and-honest-limitations)
- [Conclusion](part-1.md#conclusion)

## The problem, and the evidence for it

> Why phones are discarded while still working, what is actually measured, and the outside assessments that tested the claim.

- [For the everyday user](part-2.md#for-the-everyday-user)
- [Executive Summary](part-2.md#executive-summary)
- [The Problem: Why Android Gets Slow](part-2.md#the-problem-why-android-gets-slow)
- [Why Android phones slow down: the complete cause map](part-2.md#why-android-phones-slow-down-the-complete-cause-map)
- [GMS, microG, and the lightweight Android baseline](part-2.md#gms-microg-and-the-lightweight-android-baseline)
- [First principles applied to smartphone longevity](part-2.md#first-principles-applied-to-smartphone-longevity)
- [AI in phone cleaners today: the content-understanding shift and the second academic anchor](part-2.md#ai-in-phone-cleaners-today-the-content-understanding-shift-and-the-second-academic-anchor)
- [Sourced references for AI cleaners, and Agentic Resource Discovery (ARD)](part-2.md#sourced-references-for-ai-cleaners-and-agentic-resource-discovery-ard)
- [Google phone cluster computing, Asahi Linux, and the reuse-vs-longevity thesis](part-2.md#google-phone-cluster-computing-asahi-linux-and-the-reuse-vs-longevity-thesis)
- [Odysseus, Isa Usmanov, and independent validation of the 50 Years Phone thesis](part-2.md#odysseus-isa-usmanov-and-independent-validation-of-the-50-years-phone-thesis)
- [External feasibility review: independent technical and market assessment](part-2.md#external-feasibility-review-independent-technical-and-market-assessment)
- [External review: strengths, real risks, and the three-version strategy](part-2.md#external-review-strengths-real-risks-and-the-three-version-strategy)
- [Consumer feedback: two approaches compared](part-2.md#consumer-feedback-two-approaches-compared)

## Market, competitors and ecosystem

> Research notes on the companies, products and open-source projects in this space. Dated where it matters; treat specifics as of their time of writing.

- [Where to start: market strategy](part-3.md#where-to-start-market-strategy)
- [Marketing strategy: launch, community, and automation](part-3.md#marketing-strategy-launch-community-and-automation)
- [Tesla-style diagnostics, community state, and startup execution](part-3.md#tesla-style-diagnostics-community-state-and-startup-execution)
- [AI-accelerated development, modular architectures, and the cloud-local balance](part-3.md#ai-accelerated-development-modular-architectures-and-the-cloud-local-balance)
- [ALSO, 50 Years Phone, telemetry stack, and competitive positioning](part-3.md#also-50-years-phone-telemetry-stack-and-competitive-positioning)
- [Agent ecosystem: Hermes, mobile GUI agents, and the 50 Years Phone stack](part-3.md#agent-ecosystem-hermes-mobile-gui-agents-and-the-50-years-phone-stack)
- [Competitive landscape: Android 16, Google AppFunctions, and the 50 Years Phone positioning](part-3.md#competitive-landscape-android-16-google-appfunctions-and-the-50-years-phone-positioning)
- [Musk’s five-step framework applied to 50 Years Phone](part-3.md#musks-five-step-framework-applied-to-50-years-phone)
- [Agentic OS: the emerging field, ClawMobile, Doubao, and 50 Years Phone positioning](part-3.md#agentic-os-the-emerging-field-clawmobile-doubao-and-50-years-phone-positioning)
- [ALSO, 50 Years Phone, and the global AIOS landscape: EVA OS, Rabbit R1, and the hardware-software convergence](part-3.md#also-50-years-phone-and-the-global-aios-landscape-eva-os-rabbit-r1-and-the-hardware-software-convergence)
- [Salesforce Headless 360, Agent Script, and what the enterprise shift means for 50 Years Phone](part-3.md#salesforce-headless-360-agent-script-and-what-the-enterprise-shift-means-for-50-years-phone)
- [Natural OS, open-source equivalents, and the AI phone landscape](part-3.md#natural-os-open-source-equivalents-and-the-ai-phone-landscape)
- [AIOS, OpenFang, LibreFang, and DroidRun: verified ecosystem status](part-3.md#aios-openfang-librefang-and-droidrun-verified-ecosystem-status)
- [LineageOS as the foundation for 50 Years Phone Path B](part-3.md#lineageos-as-the-foundation-for-50-years-phone-path-b)
- [The complete agent ecosystem: hardware control vs service layer classification](part-3.md#the-complete-agent-ecosystem-hardware-control-vs-service-layer-classification)
- [Project ecosystem summary and the three-tier integration architecture](part-3.md#project-ecosystem-summary-and-the-three-tier-integration-architecture)
- [OpenAI enters the phone market: the 2028 signal and the open-source window](part-3.md#openai-enters-the-phone-market-the-2028-signal-and-the-open-source-window)
- [Three-tier business roadmap: mobile, enterprise, satellite](part-3.md#three-tier-business-roadmap-mobile-enterprise-satellite)
- [Hardware openness, the closed-component ceiling, and the three viable strategies](part-3.md#hardware-openness-the-closed-component-ceiling-and-the-three-viable-strategies)
- [Hardware feasibility analysis: four fatal flaws and their solutions](part-3.md#hardware-feasibility-analysis-four-fatal-flaws-and-their-solutions)
- [Humane AI Pin, OpenAI phone, mainstream Agent OS trends, and 50 Years Phone’s distinct position](part-3.md#humane-ai-pin-openai-phone-mainstream-agent-os-trends-and-50-years-phones-distinct-position)
- [OpenAI Codex reverse-engineering firmware: implications for smartphone hardware repair](part-3.md#openai-codex-reverse-engineering-firmware-implications-for-smartphone-hardware-repair)
- [Rabbit R1, Palantir FDE, sandbox architecture, and the on-device vs cloud question](part-3.md#rabbit-r1-palantir-fde-sandbox-architecture-and-the-on-device-vs-cloud-question)
- [The US AI phone cleaner market, the Storage Guardian Agent, and the web-to-chat toolchain](part-3.md#the-us-ai-phone-cleaner-market-the-storage-guardian-agent-and-the-web-to-chat-toolchain)
- [Building a mobile computer-use agent: the on-device VLM implementation path](part-3.md#building-a-mobile-computer-use-agent-the-on-device-vlm-implementation-path)
- [Hermex, Win11Debloat, StepX Neo, Nokia AI, and the 2026 agentic device landscape](part-3.md#hermex-win11debloat-stepx-neo-nokia-ai-and-the-2026-agentic-device-landscape)
- [Can 50 Years Phone run on iPhone? The honest feasibility analysis](part-3.md#can-50-years-phone-run-on-iphone-the-honest-feasibility-analysis)
- [OpenMinis and Operit AI: the closest existing implementations to the vision](part-3.md#openminis-and-operit-ai-the-closest-existing-implementations-to-the-vision)
- [Six 2026 technologies: can each run on a phone, and does it need coding?](part-3.md#six-2026-technologies-can-each-run-on-a-phone-and-does-it-need-coding)
- [Omarchy on a phone: the definitive answer, and the idea worth taking instead](part-3.md#omarchy-on-a-phone-the-definitive-answer-and-the-idea-worth-taking-instead)

## Desktop and cross-device

> The computer branch. Restored to the plan as a gated second phase after the Android work passes its exits.

- [Extending 50 Years Phone to computers: the desktop agent landscape](part-4.md#extending-50-years-phone-to-computers-the-desktop-agent-landscape)
- [Cross-device agents, skill learning, and cloud phone technology](part-4.md#cross-device-agents-skill-learning-and-cloud-phone-technology)
- [The skill-learning data strategy: where the agent actually learns from](part-4.md#the-skill-learning-data-strategy-where-the-agent-actually-learns-from)
- [The computer and laptop market: a step-by-step go-to-market branch](part-4.md#the-computer-and-laptop-market-a-step-by-step-go-to-market-branch)
- [Usable technology stack, separated by device type](part-4.md#usable-technology-stack-separated-by-device-type)
- [Verified desktop voice-control references, and factory-reset model persistence](part-4.md#verified-desktop-voice-control-references-and-factory-reset-model-persistence)

## Superseded architecture (kept as a record)

> **These sections describe designs the project no longer follows.** They are kept because the reasoning is worth having and because the reversal only makes sense against them. The aerospace stack, the browser-as-OS runtime, the multi-layer agent operating system, the ANDEX protocol and the Termux-first execution path were all abandoned in favour of an ordinary app above an unmodified OS, with a readable action map and a safety gate. Read for history, not for instruction.

- [The Architecture: Aerospace Principles Applied to Mobile](part-5.md#the-architecture-aerospace-principles-applied-to-mobile)
- [The Seven-Layer Stack](part-5.md#the-seven-layer-stack)
- [Three Deployment Scenarios](part-5.md#three-deployment-scenarios)
- [Auto-Detection and Adaptive Installation](part-5.md#auto-detection-and-adaptive-installation)
- [Open-Source Stack](part-5.md#open-source-stack)
- [Reconfigurable OS: real-world smartphone examples](part-5.md#reconfigurable-os-real-world-smartphone-examples)
- [Browser as OS: the parallel evolution](part-5.md#browser-as-os-the-parallel-evolution)
- [Gaps solvable by coding](part-5.md#gaps-solvable-by-coding)
- [Seven paths: the full strategic landscape](part-5.md#seven-paths-the-full-strategic-landscape)
- [Path A, B, and C in detail](part-5.md#path-a-b-and-c-in-detail)
- [First-principles analysis: why 50 Years Phone is not another Android fork](part-5.md#first-principles-analysis-why-50-years-phone-is-not-another-android-fork)
- [Years Phone as cognitive OS: Jensen Huang’s vision mapped](part-5.md#years-phone-as-cognitive-os-jensen-huangs-vision-mapped)
- [Browser-as-OS: historical lessons and the hybrid architecture](part-5.md#browser-as-os-historical-lessons-and-the-hybrid-architecture)
- [NVIDIA perception pipeline applied: the Advanced Device Diagnostic System](part-5.md#nvidia-perception-pipeline-applied-the-advanced-device-diagnostic-system)
- [The integrated stack: CEF + lightweight Linux + ADDS + web-first runtime](part-5.md#the-integrated-stack-cef--lightweight-linux--adds--web-first-runtime)
- [Browser sandbox, capability security, and the AI-managed privilege model](part-5.md#browser-sandbox-capability-security-and-the-ai-managed-privilege-model)
- [Browser Harness: the thinnest agent-browser integration layer](part-5.md#browser-harness-the-thinnest-agent-browser-integration-layer)
- [MBSE, Dassault 3DEXPERIENCE, and open-source equivalents](part-5.md#mbse-dassault-3dexperience-and-open-source-equivalents)
- [Vibe Skill: the mobile equivalent of EVA OS Vibe Hardware](part-5.md#vibe-skill-the-mobile-equivalent-of-eva-os-vibe-hardware)
- [App Store security, runtime governance, and AI-managed capability](part-5.md#app-store-security-runtime-governance-and-ai-managed-capability)
- [White-box AI execution system: the architecture for verifiable agents](part-5.md#white-box-ai-execution-system-the-architecture-for-verifiable-agents)
- [Flight booking agent: the state machine implementation](part-5.md#flight-booking-agent-the-state-machine-implementation)
- [Satellite software architecture and the phone-satellite parallel](part-5.md#satellite-software-architecture-and-the-phone-satellite-parallel)
- [CrewAI, agent orchestration, and the execution layer architecture](part-5.md#crewai-agent-orchestration-and-the-execution-layer-architecture)
- [The three-layer AI architecture and 50 Years Phone positioning](part-5.md#the-three-layer-ai-architecture-and-50-years-phone-positioning)
- [KaiOS, lightweight OS migration, and the satellite-inspired distributed architecture](part-5.md#kaios-lightweight-os-migration-and-the-satellite-inspired-distributed-architecture)
- [50-Year Agent OS: the complete distributed architecture](part-5.md#50-year-agent-os-the-complete-distributed-architecture)
- [The no-flash Agent OS MVP: the single app that feels like a new OS](part-5.md#the-no-flash-agent-os-mvp-the-single-app-that-feels-like-a-new-os)
- [The two-layer Agent OS architecture: Device Agent OS and Service Agent Layer](part-5.md#the-two-layer-agent-os-architecture-device-agent-os-and-service-agent-layer)
- [Agent communication architecture: MBSE, MCP, guardrails, and the complete protocol stack](part-5.md#agent-communication-architecture-mbse-mcp-guardrails-and-the-complete-protocol-stack)
- [ANDEX protocol: AI-attestable document operations and the hardware-protocol integration](part-5.md#andex-protocol-ai-attestable-document-operations-and-the-hardware-protocol-integration)
- [Security architecture: OS plus apps, OS plus browser, and Agent plus OS compared](part-5.md#security-architecture-os-plus-apps-os-plus-browser-and-agent-plus-os-compared)
- [Satellite fault-tolerance techniques applied to 50 Years Phone](part-5.md#satellite-fault-tolerance-techniques-applied-to-50-years-phone)
- [Robotics AI, world models, and the Phone Digital Twin](part-5.md#robotics-ai-world-models-and-the-phone-digital-twin)
- [LeWM, the Phone World Model, and the next evolution of ADDS](part-5.md#lewm-the-phone-world-model-and-the-next-evolution-of-adds)
- [AI robotics technologies applicable to 50 Years Phone](part-5.md#ai-robotics-technologies-applicable-to-50-years-phone)
- [Satellite fault tolerance techniques applied to Android devices](part-5.md#satellite-fault-tolerance-techniques-applied-to-android-devices)
- [The 50 Years Phone Phase 1 automation: complete implementation](part-5.md#the-50-years-phone-phase-1-automation-complete-implementation)
- [The two-layer Agent OS architecture: Device Agent OS and Service Agent Network](part-5.md#the-two-layer-agent-os-architecture-device-agent-os-and-service-agent-network)
- [OS security paradigms: App sandbox, Browser runtime, and Agent OS compared](part-5.md#os-security-paradigms-app-sandbox-browser-runtime-and-agent-os-compared)
- [App Store security, runtime governance, and the complete OS security architecture](part-5.md#app-store-security-runtime-governance-and-the-complete-os-security-architecture)
