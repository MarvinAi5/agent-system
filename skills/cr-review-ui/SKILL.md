---
name: cr-review-ui
description: UI review for owner-facing changes: check the real surface the owner uses against the owner's design rules.
---

# UI review

Follow the [shared rules](../references/work-rules.md). For technical questions, follow [cr-consult-expert](../cr-consult-expert/SKILL.md#asking).

Follow [storage habits](../references/storage.md).

Follow [evidence check-ins](../references/proof-of-life.md).

For changes the owner sees, opens, taps, scans or types into. Use the real surface: a real browser (and a phone-width view) for web
pages; a terminal for command-line text; the device for native output. If you cannot use the surface the change needs, that is a
required check NOT RUN: end `Verdict: NEEDS-FIX` with a finding naming the missing tool, never CLEAN.

1. **Walk the changed journey** on the real candidate as the owner would; capture what you see (screenshots for screens).
   Never show secrets, codes or tokens in screenshots or the report.
2. **Owner's design rules** (`profiles/<project>.md` "Owner's devices and design"): attention first, status before detail, details
   collapsed, plain words, standard layouts, light and dark both readable.
3. **States touched by the change:** empty, loading, error, one item, many, very long text; nothing overlaps, is cut off or needs
   explaining.
4. **Widths and browsers** the change affects: phone and desktop; Safari, Chrome, Brave.
5. **Keyboard and access:** the changed flow works with the keyboard alone, focus order makes sense, buttons and links are real
   buttons and links, and a screen reader gets the labels it needs.
6. **Text:** remove labels or explanations the UI does not need; keep every "why" the owner must see (for example why an option is
   greyed out).
7. **Owner journey branches** (only if the change has them): signed in or out, a link or code moved by QR / copy / AirDrop, expiry,
   network off, a second attempt.

End with the shared findings and verdict lines ([README.md](../README.md#shared-contract-for-every-job)), or the one-line blocked report.
