# CaloLens design system

A bright food diary in cloudlight: a white page, near-black headlines, mist-blue cards, and small bright colours that belong to the numbers. The app shell is almost monochrome. Colour means health data.

The code is the source of truth. Colours, type and shapes are in `app/lib/core/theme.dart`, timing and touch feedback in `app/lib/core/motion.dart`, and shared parts in `app/lib/widgets/`. Screens use these and never set their own colours, sizes or durations.

## Principles

1. **The next tap is obvious.** Each screen has one dark main button. On a screen with a form, it stays at the bottom, above the keyboard.
2. **Few taps to log.** The add button is on every tab. Recent foods are added again with one tap. Search adds several foods without closing.
3. **Say what is uncertain.** The app asks in a yellow box about what it is not sure of, and shows doubtful foods first. It never hides a guess.
4. **Everything can be undone.** Deleting shows Undo. Leaving a meal that is not saved asks first.
5. **Works for everyone.** Large text, screen readers, less motion and dark mode are part of each screen, not extras.

## Colour

| Name | Light | Dark | Used for |
| - | - | - | - |
| Canvas | `#FFFFFF` | `#0F1217` | The page |
| Cloud card | `#EBF0F8` | `#1B2029` | Cards, quiet buttons and fields on the page |
| Control on a card | `#FFFFFF` | `#2B323F` | Quiet buttons and fields inside a card |
| Plate | `#FFFFFF` | `#1D232D` | The plate, round buttons on the sky |
| Track | `#DCE3EE` | `#38414F` | The empty part of a ring or bar, disabled buttons |
| Main fill | `#1F2025` | `#EBF0F8` | Main buttons, the selected option |
| Text on main fill | `#EBF0F8` | `#1F2025` | |
| Ink | `#222326` | `#F2F5FA` | Headlines and text |
| Quiet text | `#5B5E63` | `#A7AFBD` | Labels, help text, units |
| Sky, top to bottom | `#D2E5FF` to `#FFF9EE` | `#1F3560` to `#141821` | Behind the top of the diary and the welcome screen only |
| Question | `#FFF1C2`, text `#3D3100` | `#2F2B20`, text `#FFE08A` | Anything the user should check |
| Error | `#B3261E` | `#FFB0A1` | Errors in forms |
| Dimmed page | Charcoal, 45% | Black, 60% | The page behind a sheet or a question |

The greys of the dark theme have a little blue in them, like the cards of the light theme. Plain grey looks dull beside the data colours.

### Choosing the theme

Settings, Appearance: Automatic, Light or Dark. Automatic follows the phone and is the default. The change is instant and stays after a restart. Before Android 12, the phone's own start screen always follows the phone.

### Data colours

| Data | Light | Dark |
| - | - | - |
| Energy | `#415EEE` | `#7D92FF` |
| Protein | `#B9A6FF` | `#B9A6FF` |
| Carbs | `#FFCA00` | `#FFCA00` |
| Fat | `#FFAB94` | `#FFAB94` |
| Done | `#31CE01` | `#31CE01` |

Rules for data colours:

- They are for rings, bars, dots and charts. Never use them for page backgrounds, main buttons or text.
- Protein, carbs, fat and done do not reach 3:1 contrast on a white page, and some pairs look alike to colour-blind people. So a name and a number always stand next to the colour, and protein, carbs and fat always come in this order.
- Energy is always blue: the ring, the bars in Trends and the download bar. The weight line is blue too, in its own chart.

Text contrast is at least 4.5:1 in both themes. A test in `app/test/screens_test.dart` checks each pair. This is why quiet text is darker than a typical light grey.

## Type

Figtree, in weights 400, 500 and 600, ships with the app. It is round and friendly like the plate and the pill buttons, and its numbers are clear. Nothing is heavier than 600. Indian scripts use the phone's own fonts, so running text keeps its normal letter spacing. Tight spacing would break joined letters.

| Style | Size / line | Weight | Spacing | Used for |
| - | - | - | - | - |
| displayMedium | 48 / 48 | 600 | -3% | The energy total of the day |
| displaySmall | 40 / 40 | 600 | -3% | Welcome headline, energy of a saved meal |
| headlineLarge | 34 / 37 | 600 | -3% | Title of a tab |
| headlineMedium | 28 / 32 | 600 | -3% | Result of a goal |
| headlineSmall | 24 / 29 | 600 | -2.5% | Sheet title, total at the bottom |
| titleLarge | 20 / 25 | 600 | -2% | Section title |
| titleMedium | 17 / 22 | 600 | -1% | Page title, card title |
| titleSmall | 15 / 20 | 600 | 0 | Small heading |
| bodyLarge | 16 / 23 | 400 | 0 | Running text, text fields |
| bodyMedium | 15 / 22 | 400 | 0 | Text in cards |
| bodySmall | 13 / 18 | 400 | 0 | Help text, in quiet text colour |
| labelLarge | 16 / 20 | 500 | 0 | Buttons, rows |
| labelMedium | 13 / 17 | 500 | 0 | Chips |
| labelSmall | 12 / 14 | 500 | 0 | Navigation |

Text follows the phone's text size. Only fixed graphics hold it back: the bowls on the plate, the week strip and the navigation bar. A long number shrinks to fit. It is never cut.

## Space and shape

- Base unit 8. Page sides 16, card padding 20, gap between cards 12, gap above a section title 28.
- Radius: card 28, photo 24, field 20, top of a sheet 32. Buttons and chips are pills. There are no square buttons.
- Cards have no border and no shadow. Only things that float have a shadow: the plate, the navigation bar and the add button. In dark mode a sheet has a thin edge instead.
- Touch targets are at least 48 by 48. Main and quiet buttons are 52 high.

## Parts

| Part | Code | Rules |
| - | - | - |
| Page | `AppPage` | Round back button, title in the middle, content, main button at the bottom. |
| Tab | `LargeTitle` | Large title on the left. No bar on top. |
| Navigation | `CapsuleNav` | Floating pill with a blur, and the round add button beside it. |
| Card | `CloudCard` | Everything inside automatically uses the colours for the inside of a card. |
| Main button | `FilledButton` | One on a screen. |
| Quiet button | `OutlinedButton` | Same shape, card colour. |
| Round button | `CircleButton` | An icon with a spoken name. |
| One of a few | `Segments` | Two to five short options. The dark pill slides to the choice. |
| One of many | `ChoiceField` | Opens a sheet with a tick on the choice. The app has no drop-down menus. |
| Text field | `TextField` with the theme | Filled, with the label inside above the text. As high as a choice. |
| Amount | `AmountStepper` | Minus and plus. Hold to repeat. Tap the amount for exact entry. |
| Question | `AskBox` | Yellow box with the answers as buttons inside. |
| Plate | `Thali` | The rim fills towards the goal. Each meal is a bowl: dark with a number when logged, pale with a plus when empty. |
| Macros | `MacroRow` | Dot, name, amount, goal and bar. |
| Clock area and navigation buttons | `ClockShade`, `NavShade` | Scrolled content never shows behind the clock, and the page fades out behind the phone's navigation buttons. |
| Sheet | `showAppSheet` | Drag handle, title, content. Opens above the navigation bar and moves up with the keyboard. |
| Message | `showMessage` | Short text, with Undo when something was deleted. |

## States

| State | Look |
| - | - |
| Pressed | Shrinks to 96.5% in 90 ms, and springs back in 200 ms. Large rows shrink less. There is no ripple. |
| Focused by keyboard | A 3 px blue line around the control. Fields get a 2 px dark line. |
| Disabled | Track colour with quiet text. It does not react. Use it only when the reason is plain to see. Otherwise the button stays active, says what is missing and scrolls to it. |
| Busy | The button keeps its place and size, shows a small spinner and cannot be tapped again. |
| Waiting for a photo | A light moves over the photo. |
| Waiting for text | Grey lines with a slow shine, in the place of the text. |
| Listening | Rings around the microphone follow the voice. A line around it shows the time left. The button stays in one place between start and stop, and messages appear right under it. |
| Empty | One sentence on what will be here, and the action that fills it. |
| Error | Says what happened and what to do next, with the button for it. |

## Motion

| Name | Time | Used for |
| - | - | - |
| press | 90 ms | A control answers a finger |
| quick | 200 ms | A control lets go, a chip changes |
| move | 320 ms | Something enters, leaves or slides |
| count | 600 ms | A number counts, a bar or ring fills |

The curve is `easeOutCubic`. Things move from where they were to where they are, so the eye can follow. When the phone asks for less motion, every duration is zero and the app shows the end state at once.

## Touch feedback

The same action always feels the same. Plain navigation has no feedback.

| Name | When |
| - | - |
| `Feel.select` | An option, a switch or one step of an amount |
| `Feel.add` | A food was added, a recording started or stopped |
| `Feel.success` | A meal, a goal or a food was saved |
| `Feel.warn` | Something was deleted, or something is still missing |

## Words

- Short, plain sentences in sentence case. A button says what it does: "Save meal", not "OK".
- No blame and no praise. The app does not call a food or a day good or bad.
- Every text is in `app/lib/l10n/app_en.arb`, ready for translation.

## Do and don't

**Do**

- Keep the page white and let one dark button lead.
- Put a number in ink and its colour in the dot, bar or ring beside it.
- Give space before adding a line. Cards are separated by gaps, not by rules.
- Check each new screen in light and dark, at 320 px wide with 160% text, and with a screen reader.

**Don't**

- Don't fill a card or a main button with a data colour.
- Don't show the same choice in two controls at once.
- Don't use a heading heavier than 600 or a card with a border.
- Don't add an animation that makes the user wait.
