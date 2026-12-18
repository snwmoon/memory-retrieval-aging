# Physical and psychological distance in everyday memory

*First-author research · CogSci 2025 · Hanyang University*

Does a place stand out in memory because it is geographically remote or because it feels different from other places? [Moon et al. (2025)](#reference) examined both possibilities in younger and older adults.

## Analysis

- [Location distinctiveness](distances.py) measures the average distance from each place to the other places a person visited. GPS coordinates capture physical separation. Differences in adjective ratings capture psychological separation.
- [Memory accuracy](accuracy.R) estimates how the two distances interact within each age group using logistic mixed-effects models with participant-specific intercepts.

**Data** · Five weeks of smartphone GPS records paired with memory tests and location ratings. Only analysis code is included.

## Reference

**Moon, S.**, Cha, J.-H., & Yim, H. (2025). [The effect of physical and psychological distances in everyday memory retrieval across older and young adults](https://escholarship.org/uc/item/5d24m4dz). *Proceedings of the 47th Annual Conference of the Cognitive Science Society*, 3201–3207.
