# Accessibility

This file covers the Echidna Android companion app and its docs. It also covers feedback during audio preview. It does not claim that every screen, widget, or supported device has passed an accessibility audit.

## Visual comfort

- The companion app has **System**, **Light**, and **Dark** appearance modes, with optional wallpaper-based dynamic colors on supported Android versions. Try a fixed theme if a wallpaper palette is uncomfortable to read. Echidna does not change screen brightness or control display flicker.
- Keep text, sliders, focus indicators, meter labels, and disabled states readable in both themes and with dynamic color where available. Don't use color or changing brightness as the only signal for a warning, clipping, engine status, or a selected preset.
- Avoid unnecessary flashing or rapid changes in luminance. For level meters and other live displays, keep status and warning text readable without having to track the animation. Check larger Android font and display settings for clipping, particularly in the installer, settings, and preset editor.

## Controls and audio feedback

- Keep meaningful labels and state descriptions on controls such as enable switches, preset actions, and installer buttons. Check focus order and announcements with TalkBack when touching those screens; a visual screenshot isn't a substitute for that check.
- Don't require users to hear a sample to know whether a preset is selected, audio processing is active, or an error occurred. Keep preview controls easy to find and start listening at a comfortable volume when testing changes that affect gain or clipping.
- Keep the root and recovery warnings in readable text, not just icons. You can report an app or docs barrier without flashing a root module or supplying a recording.

## Report a barrier

Use [Issues](https://github.com/supermarsx/echidna/issues/new/choose) or the [general thread](https://github.com/supermarsx/echidna/discussions/23). If comfortable, include the affected screen, Echidna and Android versions, theme, font/display size, and aid used (for example, TalkBack). Describe the barrier and what would make it easier. A screenshot is optional; redact personal information and don't post recordings of private calls.
