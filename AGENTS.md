- critical : you are not allowed to edit this file
- critical : you are not allowed to use git
- critical : ensure you use our Justfile

- the .ref folder contains the source code of our most important dependencies for reference
- we must use bevy 0.17 , leafwing-input-manager 0.19 , avian3d 0.4 , noiz 0.3

- exporting through lib.rs is good to 'make' it easier to use imports throughout the project
- do not use bevy plugins that are not part of the default plugins
- we should follow bevy ECS model
- our general architecture is modular monolith ( using bevy plugins and rust modules ) for proper seperations of concern and to reduce coupling
- when proposing a plan , you should always propose 2 plans at least for analysis and note which one you prefer
- we should use stuctured logging instead of print statements
- never use cargo clean . compillation takes a long time so this is discouraged . if you run into issues related to this , let me know instead
- it's important to have structured logging for observability
- feature flags within modules of the modular monolith allow us to have isloation during testing and debugging 
- we should not have doc tests ( they are too slow )
- do not build nor run the release version unless i explicity say to do so 
- we need to ensure we cover edge cases in our testing 
- - we prefer a trait-based architecture


# planning prompt

review the .ref folder and @ARCHITECTURE.md file for architectural guidance
