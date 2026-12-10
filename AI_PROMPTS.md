# AI usage log:

All prompts I sent to Antigravity while building Notice 101, in the order I sent them. The prompt text is unedited. I reviewed and tested the output and made the final decisions.

---

## Prompt: Folder Structure

**Prompt:**
> I am working on a project named Notice 101. The project uses a feature-first Clean Architecture folder structure.
> I will use Riverpod, Freezed, and the Repository pattern.

**Why I asked:** To visualize the project structure and make sure it is the best approach before starting the code.

**Result:**

**What I accepted:** Everything was right, and it was what I wanted.

---

## Prompt: Starter Code

**Prompt:**
> Here is the project structure from the previous prompt. Based on it, generate the starter code.

**Why I asked:** Starter code is basic, tedious to write by hand, and it is the same boilerplate every time.

**Result:**
It generated the `main` function and the app setup (router, theme, and feature files).

---

## Prompt: Generate Notice Screen

**Prompt:**
> Implement the Notice screen.
> `noticeProvider` has success, empty, error, and loading states.
> Make a widget for each state.

**Why I asked:** These are basic UI pieces, so I asked the AI to implement them for me.

**Result:** The result was quite good and close to what I wanted, but the AI initially put everything in one file instead of separating the widget for each section.

---

## Prompt: Audit Against Assignment Brief

**Prompt:**
> You are a strict reviewer for a Flutter take-home called "Notice 101". Audit this project against the brief below. Do NOT change any code yet. First produce a report, then wait for my approval before fixing anything.
>
> BRIEF SUMMARY
> A single-screen notice board. Students see notices, unread ones stand out, tapping a notice expands it in place and marks it read instantly (optimistic). A failed save rolls back kindly: the item becomes unread again and a snackbar offers Retry. No raw error text is ever shown.
>
> STACK RULES
> - Latest stable Flutter, Dart 3
> - flutter_riverpod with riverpod_annotation codegen, go_router, dio, freezed
> - Folders per feature: features/<name>/{data,domain,presentation}
> - Screens must never import the data layer
> - Bangla and English with easy_localization, no hard-coded user text
> - Colours and spacing come from the theme, light and dark mode both work
> - Mock data only, no real API keys
> - Palette suggestion: #0891B2 #E6F6FA #0F2530 #E5484D
>
> MUST HAVE
> 1. Notices are fetched through a repository from a mock API (local JSON, 5-second delay for load; a plain fake class is allowed instead of a Dio mock adapter).
> 2. List with All / Unread filter chips and an unread count badge. Pull to refresh.
> 3. Optimistic mark-as-read on open and "Mark all read", both with rollback if the mock save fails. Double taps are protected (in-flight guard).
> 4. Tapping a notice expands it in place. There is no separate detail screen.
> 5. Read state survives an app restart (local storage).
> 6. Unread is obvious without colour alone (not just a colour change), and read items visually fade back.
> 7. Unread filter with nothing unread shows a friendly "You're all caught up" view.
> 8. Loading state: skeleton placeholders visible during the 5-second delay.
> 9. Empty state: icon, "No notices yet" style message.
> 10. Error state: friendly message with a Retry button that works.
> 11. A small debug switch (debug builds only) makes the next load or save fail once, and can return an empty list, so a reviewer can trigger the error, rollback and empty states.
> 12. Mock JSON has 12 notices in English and Bangla with category, time and read flag.
>
> BONUS: category filter chips, swipe to mark read/unread with undo, attachment chip when a notice has a link.
>
> DELIVERABLES
> - Git repo with at least 3 meaningful commits
> - flutter analyze clean, code formatted
> - README with: how to run, key decisions, what I cut, what I would do with more time, and an AI usage log
> - All AI prompts in a file, one by one
> - Screenshots of every screen/state on one phone, plus a 30-second screen recording
>
> WHAT TO DO
> 1. Run: `dart format --set-exit-if-changed .`, `flutter analyze`, `flutter test`. Report the exact output.
> 2. Check every item above and mark each one PASS, PARTIAL or FAIL, with the file and line that proves it.
> 3. Specifically verify:
>     - No file under presentation/ or domain/ imports from data/ (list any violation).
>     - No hard-coded user-facing strings anywhere in lib/ (search `Text('...')` and string literals in widgets, snackbars and tooltips).
>     - No hard-coded colours or spacing outside the theme files.
>     - The Bangla and English JSON files have identical keys, with no missing or unused keys.
>     - Optimistic update logic: state changes before the save finishes, rolls back on failure, snackbar shows a localized message with a working Retry, and a second tap on the same notice while saving is ignored.
>     - "Mark all read" rolls back correctly and only the unread items are affected.
>     - Unread count badge updates instantly and also after rollback.
>     - Read ids are written to local storage only after a successful save, and loaded on startup.
>     - Light and dark mode both look correct (contrast, skeleton colours, chip colours).
>     - Any unused files, unused dependencies in pubspec.yaml, dead code or leftover TODOs.
>     - The assets (mock JSON, translations) are declared in pubspec.yaml.
>     - Widget/notifier behaviour when the screen is disposed during an in-flight save (no setState or ref use after dispose errors).
> 4. Check the README has all required sections and that every claim in it matches the real code (for example, "what I cut" must not list something that actually exists).
> 5. Check the git history: list the commits and tell me if they are meaningful and separated by concern.
>
> OUTPUT FORMAT
> - A checklist table: requirement, status (PASS/PARTIAL/FAIL), evidence (file:line), fix needed.
> - A prioritised list of fixes: blockers first, then nice-to-haves.
> - Then stop and ask me which fixes to apply.

**Why I asked:** I asked because I wanted to know whether I passed the must-have parts of the project and to analyze whether anything still needed to be done.

**Result:** It gave me a list of the must-have items that passed, failed, or were only partial, so that I could fix the ones that did not pass.

---

## Prompt : README

**Prompt:**
> Based on the project, give me the structure of README.md, which contains: How to run, Key decisions, What I cut, What I would do with more time, and AI usage.
> If you don't know anything, don't assume; put TODO for me.

**Why I asked:** I wanted a ready-made README structure with all the sections the brief requires, so I would not miss anything.

**Result:** The AI gave me a README outline with all the required sections. It put TODO in the places where it did not have the information, so I could fill them in myself.

---

## Prompt : AI_PROMPTS.md

**Prompt:**
> Create a template for AI_PROMPTS.md where I can log each AI prompt one by one. Include the date, the prompt, why I asked, what I accepted, and what I changed or rejected. Put TODO where you don't know the answer.

**Why I asked:** The brief requires all AI prompts to be kept in one file, one by one. I wanted a ready-made template so every entry would follow the same format.

**Result:** The AI gave me a reusable template with fields for the date, the exact prompt, why I asked, what I accepted, and what I changed or rejected. It put TODO in the fields I needed to fill in myself.

---

## material_ui and Bangla

**Prompt:**
> There is one issue I found: `package:material_ui/material_ui.dart` does not support Bangla, so I had to go back to `package:flutter/material.dart`.

**Why I asked:**
After the analyzer reported `package:flutter/material.dart` as deprecated, I migrated to `material_ui`. When I tested the app in Bangla, the whole app crashed. I switched back to `flutter/material.dart`.

**What the AI suggested:**
It recommended keeping `material_ui` and fixing the localization delegates. It also said the Bangla problem might come from easy_localization still providing the old delegates, but it said this was a guess and not confirmed.

**What I accepted:**
Going back to `package:flutter/material.dart` and silencing the deprecation lint in `analysis_options.yaml`.

**What I changed or rejected:**
I rejected the advice to keep `material_ui`. My own testing showed Bangla did not work, so a working bilingual app came first. I documented the decision in the README.

**Result:**
`flutter analyze` is clean again and the app runs in English and Bangla.

---
