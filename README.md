# 🧵 Threads — a SwiftUI clone

A clone of Meta's **Threads** app, built with **SwiftUI**. It started as an empty scaffold and now
has a working feed, likes, comments, reposts, media posts, search, an activity feed, and profiles —
all driven by a small, swappable data store (a real **Firebase** backend is a drop-in away).

<p align="center">
  <img src="docs/screenshots/01-feed.png" width="30%" />
  <img src="docs/screenshots/02-comments.png" width="30%" />
  <img src="docs/screenshots/03-composer.png" width="30%" />
</p>

## ✨ Features

- **Feed** — threads newest-first, with avatars, timestamps, text and image posts.
- **❤️ Likes** — tap to like/unlike; counts update instantly (replies are likeable too).
- **💬 Comments** — open any thread into its replies and post your own from an inline composer.
- **🔁 Reposts** — reposting surfaces the thread to the feed with a "you reposted" banner.
- **🖼️ Media posts** — compose a new thread with text + a photo from the library.
- **🔍 Search / Explore** — a searchable user list.
- **🔔 Activity** — replies on your threads.
- **👤 Profile** — your header and your own threads.

## 🏗 Architecture

The app was mostly empty stubs; this build added the whole data + feature layer.

```
Threads/
├── Model/            User, Thread, ThreadReply
├── Services/
│   └── ThreadStore   ← in-memory, service-like store (feed/like/reply/repost/post) + seed data
├── Core/
│   ├── Feed/         FeedView, ThreadDetailView (comments + composer)
│   ├── Components/    ThreadCell (likes/comments/reposts/media), CircularProfileImageView, UserCell
│   ├── ThreadCreation/ ThreadCreationView (text + PhotosPicker media)
│   ├── Explore/      ExploreView (searchable users)
│   ├── Activiy/      ActivityView
│   ├── Profile/      CurrentUserProfileView
│   ├── TabBar/       ThreadsTabView (+ opens the composer as a sheet)
│   └── Root/         ContentView
└── App/              ThreadsApp (injects ThreadStore)
```

`ThreadStore` is an `ObservableObject` injected via `@EnvironmentObject`, so every view reacts to
likes/replies/reposts automatically. Its small API mirrors what a backend would expose — see
**[docs/BACKEND.md](docs/BACKEND.md)** for the Firebase swap-in.

## 🛠 Build & run

Open `Threads.xcodeproj` and run on an iOS 18+ simulator.

```bash
xcodebuild -project Threads.xcodeproj -scheme Threads \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' build
```

The app opens straight to the feed (auth is stubbed for the in-memory demo).

## 🎬 Demo

A ready-to-record walkthrough script is in **[docs/DEMO_SCRIPT.md](docs/DEMO_SCRIPT.md)**.

## 🎤 Interview notes

- **State flow:** a single `ThreadStore` (`@EnvironmentObject`) holds `@Published` threads/replies;
  mutating it (like/reply/repost/post) re-renders every dependent view. One source of truth.
- **Why a store, not Firebase first:** building against a protocol-like in-memory store made every
  feature demoable immediately and keeps the Firebase migration a data-layer change (BACKEND.md).
- **`Thread` naming:** the model is named `Thread`; inside this module it shadows
  `Foundation.Thread` (never used here), matching the app's domain language.
- **Toolchain note:** the newer Swift toolchain needs an explicit `import Combine` for
  `@Published`/`ObservableObject` — one of the fixes made to get this compiling.
