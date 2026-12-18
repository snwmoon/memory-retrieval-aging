# Physical and psychological distance in everyday memory

*First-author research · CogSci 2025 · Hanyang University*

What makes a place memorable: its geographic distance from other places or how different it feels? [Moon et al. (2025)](#reference) compared younger and older adults using five weeks of visit records collected through the [Flask experience sampling system](https://github.com/snwmoon/context-dependent-memory), alongside memory tests and location ratings.

## Analysis

- [Spatial measures](src/preprocessing/spatial_measures) align places across weeks and quantify geographic extent, visit frequency, dwell time, and distances between places.
- [Memory tasks and surveys](src/preprocessing/memory) connect recall trials with location ratings. [Cognitive tasks](src/preprocessing/attention) cover attention, recognition, and principal components.
- [Data integration](src/preprocessing/integration) assembles participant-level and trial-level tables.
- [Mixed-effects models](src/analysis/mixed_effects.R) estimate how physical and psychological distance interact in predicting recall accuracy. [Additional analyses](src/analysis) include linear regression, mediation, and clustering.

Participant records and notebook outputs are excluded.

## Reference

**Moon, S.**, Cha, J.-H., & Yim, H. (2025). [The effect of physical and psychological distances in everyday memory retrieval across older and young adults](https://escholarship.org/uc/item/5d24m4dz). *Proceedings of the 47th Annual Conference of the Cognitive Science Society*, 3201–3207.
