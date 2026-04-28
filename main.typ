// Calmly-Touying Presentation Template
// A calm, modern presentation theme with Moloch-inspired design
//
// Documentation: https://github.com/YHan228/calmly-touying

#import "@preview/calmly-touying:0.2.0": *

// Configure your presentation
#show: calmly.with(
  config-info(
    title: [FGA in Edgehog],
    subtitle: [adding FGA providers and capabilities],
    author: [Mason Damiano, Zaninotto Luca],
    date: datetime.today(),
    institution: [SECO Mind],
  ),
  // Theme options (all optional):
  variant: "dark",        // "light" | "dark"
  colortheme: "dracula",  // "tomorrow" | "warm-amber" | "paper" | "dracula"
  progressbar: "none",     // "foot" | "head" | "frametitle" | "none"
  header-style: "moloch",  // "moloch" | "minimal"
  title-layout: "center",  // "moloch" | "centered" | "split"
)

#title-slide()

#outline(
  title: "Program",
  indent: 1pt + 3%
)

= Introduction

== The project

#highlight-box(title: "Details")[
  How do we integrate the `SECOID` in Edgehog?
]

- Portal already has a notion of users $arrow.l$ integrating users in Edgehog would duplicate information
- Nonetheless we need to know if a user is authorized to perform some action
- We can expect tokens issued by keycloak to follow the Open Id Connect standard
- We want this feature to be drop-in: in local/test environments we still want to use our old auth flow for quick test and retro-compatibility

= Architecture

== Adding a new `FGA` service

```
 ┌──────────┐                                                           
 │          │────check{subj, rel, obj}───▶┌─────────────┐    ┌─────────┐
 │ Edgehog  │                             │ FGAService  │◀──▶│Postgres │
 │          │◀────────────y/n─────────────│             │    │         │
 └──────────┘                             └─────────────┘    └─────────┘
```

== This can happen for astarte too

= Modeling

== OpenFGA patterns

- whitelist di default
- abbiamo pensato di permettere il blacklisting

== Edgehog's API
Abbiamo delle api interne che ci servono per querare openfga

== Roles
Abbiamo provato a modellare dei semplici ruoli sopra questa cosa

== Example: Devices
tenant -tiene-> realm -tiene-> device

`can_view` su tutto il tenant? => `can_view` su tutti i realm => `can_view` su tutti i device => edgehog non filtrerà (di fatto) nessun device

utente ha ruolo `device_viewer` => ha `can_view` sul tenant => tutta la catena di prima è soddisfatta

== Interoperability with astarte
`devices` e `realm` sono i concetti di astarte, già modellati, vi serve solo aggiungere i vostri

= Feedback
== Open questions
- if a user can see a device, should he be able to see all deployments active on that device? Or only the deployments of those applications that he can see?
- makes sense to allow a user to perform separate operations on a deployment? e.g.: only sart only stop, only upgrade, only delete? (our idea: start + stop, upgrade, delete)
