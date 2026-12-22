# 🔌 Wiring a real backend (Firebase)

The app currently runs against an **in-memory `ThreadStore`** (`Services/ThreadStore.swift`) so
every feature works without a network. It was written as a small, service-like API precisely so a
real backend can be dropped in with minimal view changes.

A `GoogleService-Info.plist` is already in the repo, so the Firebase side is half-configured.

## Steps to move to Firebase

1. **Add the Firebase SDK** (Swift Package Manager): `https://github.com/firebase/firebase-ios-sdk`
   — add `FirebaseAuth`, `FirebaseFirestore`, and `FirebaseStorage`.
2. **Initialize Firebase** in `ThreadsApp`:
   ```swift
   import FirebaseCore
   init() { FirebaseApp.configure() }
   ```
3. **Back `AuthService`** (`Core/Authentication/Service/AuthService.swift`) with `FirebaseAuth`
   (its `login`/`register`/`signOut` are already stubbed with the right signatures), and gate the
   app on auth state in `ContentView`.
4. **Replace the store** with a Firestore-backed type that implements the same surface:
   - `feed` → a Firestore query on a `threads` collection ordered by `timestamp`.
   - `toggleLike` → a transaction updating `likes` + a `thread-likes/{uid}` membership doc.
   - `addReply` → write to `threads/{id}/replies` and increment `replyCount`.
   - `repost` → write a repost doc referencing the original.
   - `post` → upload any image to **Firebase Storage**, then write the thread with the URL.
5. Swap `Thread.imageData: Data?` for `imageUrl: String?` and load with `AsyncImage`.

## Suggested Firestore shape

```
users/{uid}                     # username, fullname, bio, avatarUrl
threads/{threadId}              # ownerUid, caption, timestamp, imageUrl, likes, replyCount, repostCount
  replies/{replyId}            # ownerUid, text, timestamp, likes
thread-likes/{uid}/{threadId}   # membership for didLike
reposts/{repostId}              # ownerUid, originalThreadId, timestamp
```

Because the views talk to the store through a small set of methods, this is mostly a data-layer
change — the SwiftUI remains the same.
