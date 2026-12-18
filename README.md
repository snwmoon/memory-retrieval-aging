# Physical and psychological distance in everyday memory

*First-author research · CogSci 2025 · Hanyang University*

What makes a place memorable: its distance from other places or how different it feels? [Moon et al. (2025)](#reference) examined both questions in younger and older adults using five weeks of GPS tracking, memory tests, and location ratings.

## Code guide

- [GPS processing](src/preprocessing/gps) identifies repeated visits and measures geographic extent, distance, visit frequency, and dwell time.
- [Memory and surveys](src/preprocessing/memory) aligns recall prompts with ratings of familiar places.
- [Cognitive tasks](src/preprocessing/attention) scores attention and recognition tasks, computes sensitivity, and extracts principal components.
- [Data integration](src/preprocessing/integration) assembles participant-level and trial-level tables.
- [Analysis](src/analysis) includes [mixed-effects models](src/analysis/mixed_effects.R), linear regression, exploratory mediation, and clustering.

These selected research scripts retain the original analysis logic. Private inputs, individual exclusions, and notebook outputs are omitted.

## Reference

**Moon, S.**, Cha, J.-H., & Yim, H. (2025). [The effect of physical and psychological distances in everyday memory retrieval across older and young adults](https://escholarship.org/uc/item/5d24m4dz). *Proceedings of the 47th Annual Conference of the Cognitive Science Society*, 3201–3207.
