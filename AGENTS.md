# Able
Android app for disabled and elderly people. Phase 1: physical and sensory disabilities.

## Stack
Kotlin, Jetpack Compose, Material 3, Room, Gradle Kotlin DSL with a version catalog.

## Accessibility rules
- Every control has a TalkBack label.
- Touch targets are at least 56dp.
- Text uses sp and survives 200% font scale.
- High contrast; never rely on color or sound alone.
- No swipe-only or long-press-only actions without an alternative.
  (SOS press-and-hold needs a TalkBack and Switch Access path.)

## Workflow
- Make small changes.
- After each change run: ./gradlew assembleDebug testDebugUnitTest lintDebug
- Sign debug builds with a committed app/debug.keystore so updates install over old ones.
