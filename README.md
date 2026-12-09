# Ashesh Patel
## iOS Developer, Toronto

**Swift · SwiftUI · Foundation Models · ARKit · Swift Package Manager**

Enterprise iOS work in healthcare and agriculture, used by hundreds of professionals every day. The newer work runs its intelligence locally: Apple's Foundation Models, guided generation, sensor data that never leaves the phone.

Live site: [asheshp23.github.io](https://asheshp23.github.io/)

## Building the site

The page is static HTML styled with Tailwind CSS 4. GitHub Pages serves `index.html` and the built stylesheet at `css/site.css`, both of which are committed, so there is no build step on the server.

After changing any class in `index.html`, rebuild the stylesheet and commit it:

```
npm install
npm run build
```

`npm run dev` rebuilds on every save, and `npm run serve` puts the site on http://localhost:4321. The Tailwind theme, the vine styles and the print rules live in `src/input.css`.

`npm run fonts` rebuilds `fonts/` from Google Fonts: the latin subset only, with the variable axes clamped to the values the stylesheet uses. Run it only to take a new version or to widen an axis, and keep the clamps in `scripts/fetch-fonts.sh` in step with `src/input.css`, because a weight or optical size outside them is silently clamped rather than reported. `npm run resume` prints the home page to `ashesh-patel-resume.pdf` through the print stylesheet.

`npm run og` re-renders the link preview cards in `share/` from `src/og-card.html`, using headless Chrome so they get the real fonts. Run it after changing a card's words and commit the PNGs; nothing rebuilds them automatically.

The `ashesh-patel.github.io/` folder holds one small page that forwards the repository's old project-page address to the root. Leave it in place while links to that address are still in circulation.

## Where this is going

The industry is pointing at agents, on-device models and spatial computing. I take one up when it makes an app quieter, more private, or less work to use, and leave it alone when it only makes the app newer.

- **Shipping.** Foundation Models with typed output through `@Generable`, an availability check before every call, and a written fallback for every generated line.
- **Adopting.** App Intents and entities, so what an app can do is addressable by Siri, by Spotlight, and by whatever assistant layer lands next.
- **Prototyping.** ARKit and RealityKit for holding a model against the real world, and camera signal processing that reads a heartbeat without a watch.

## Projects

**Mindful Prism** · [App Store](https://apps.apple.com/us/app/mindful-prism/id6772832020)
- Write down what is on your mind and read it back differently.
- Built on the FoundationModels framework, with no server behind it.
- Entries and the model both stay on the device.

**Respire** · in progress · [GitHub](https://github.com/Asheshp23/Respire)
- Breathwork where the spoken opening of each session is written on the phone, from the time of day, the weather, and the pulse it just measured.
- Guided generation with `@Generable` types, so each line of the opening has one job.
- Pulse read from the camera with a PPG pipeline, processed on the device.
- Falls back to written openings when the model is unavailable, so a session never fails to start.

**Deveron Field Ops** · [App Store](https://apps.apple.com/us/app/deveron-field-ops/id1589186774)
- Field management for agriculture, used across 500+ farms.
- MapKit integration and custom Swift packages for the field tools.
- Cut build times by 30% by reworking the dependency graph.

**Deveron Lab Ops** · [App Store](https://apps.apple.com/us/app/deveron-lab-ops/id1600213314)
- Lab workflow management for agricultural testing facilities.
- REST API integration and live data sync between lab and field.
- Automated test pipeline run before each release.

**Routefy** · in progress
- Route planner for care workers, built around the hours a client can actually be visited.
- MapKit routing bounded by each client's working-hour windows.

**PickleRef AR** · prototype
- Line calling for pickleball through the camera.
- ARKit world tracking with RealityKit for the court overlay.

**WiDonate** · [App Store](https://apps.apple.com/us/app/widonate/id6752963961)
- Round-up giving, where each purchase rounds up and the difference goes to a nonprofit or an athletic program.

**JournalAI** · [GitHub](https://github.com/Asheshp23/JournalAI) and **JournalAnalyzer** · [GitHub](https://github.com/Asheshp23/JournalAnalyzer)
- Journaling with the analysis running locally. Entries are never uploaded.

**HearingTestApp** · [GitHub](https://github.com/Asheshp23/Hearing-Test-App)
- Audiometry for healthcare professionals, with tones generated and measured through AVAudioEngine.

## AI prompt tools

- [SwiftPromptKit](https://gudprompt.com/c/swiftassist-ios-developer-s-ai-12009140), prompts for generating Swift
- [Guided Meditation](https://gudprompt.com/c/prompts-for-meditation-92835967)
- [Breath Work Essentials](https://gudprompt.com/c/breath-work-exercises-44565957)

## Enterprise Swift packages

- OAuth 2.0 Salesforce wrapper, with authentication and token refresh
- REST networking layer, with structured error handling and retry logic
- MapKit utilities, with location helpers and annotation management

## Technical skills

**Language and UI:** Swift, SwiftUI, UIKit, Swift Concurrency, Combine
**On-device intelligence:** Foundation Models, guided generation, tool calling, availability fallbacks
**Architecture:** MVVM, Clean Architecture, Swift Package Manager, dependency injection
**Sensors and spatial:** ARKit, RealityKit, SceneKit, MapKit, HealthKit, AVFoundation
**Backend and data:** SwiftData, Core Data, REST, GraphQL, Socket.IO, Firebase
**Testing and performance:** unit and UI testing, CI/CD pipelines, memory and build time

## Contact

asheshp23@gmail.com · [LinkedIn](https://linkedin.com/in/asheshp23) · [GitHub](https://github.com/Asheshp23)
