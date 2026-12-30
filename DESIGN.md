# CaloLens: Style Reference

> sticker-bombed white lab: confetti cards on surgical chrome

**Theme:** light. The app has this one theme and no switch.

Read this file before you change anything a person can see or touch. The values here are the source of truth. The code holds them in `app/lib/core/theme.dart`, and screens use those tokens, never a colour, size or radius of their own.

CaloLens uses a stark-white-canvas minimalism interrupted by playful chromatic confetti: a near-monochrome chrome where black type and thin borders do the structural work, and saturated yellow, pink, blue and green pieces scatter across the layout like sticky notes. The single functional colour is vivid green (`#05c92f`), reserved for the pill that logs or saves a meal. Typography is a single geometric grotesque at extreme display sizes with aggressively tight leading (0.77 to 0.90), so that numbers and headlines feel architectural rather than typographic. Components are flat, border-driven and generously rounded: pill buttons, soft-cornered cards at 17.5px, and larger 35 to 53px radii on interactive elements. The system avoids elevation entirely. Hierarchy comes from size, weight and chromatic contrast, not from shadow depth.

## Tokens: Colours

| Name | Value | Token | Role |
|------|-------|-------|------|
| Acid Lime | `#05c92f` | `Hue.lime` | The one green pill on a screen: log a meal, save a meal, start the app. Nothing else on the same screen is green |
| Sticker Yellow | `#fcea59` | `Hue.yellow` | Accent card backgrounds, icon fills, confetti highlights. Carbs, and anything the app asks the user to check |
| Cotton Pink | `#ffd0e2` | `Hue.pink` | Accent card backgrounds, soft chromatic punctuation. Protein, and anything that failed |
| Powder Blue | `#a7cbf6` | `Hue.blue` | Accent card backgrounds, informational callouts. Fat, and plain information |
| Obsidian | `#000000` | `Hue.obsidian` | Primary text, primary icon strokes, navigation text |
| Carbon | `#0f0f0f` | `Hue.carbon` | Dark surfaces, black pills, button borders, card borders, strong interactive strokes |
| Ash Gray | `#5a585a` | `Hue.ash` | Muted body text, sublabels, secondary icon strokes |
| Slate Gray | `#6e726e` | `Hue.slate` | Low-emphasis borders and tertiary marks. As text only on Paper White or Pure White, where it is still easy to read |
| Paper White | `#f9faf9` | `Hue.paper` | Page canvas, primary background |
| Pure White | `#ffffff` | `Hue.white` | Card surfaces, elevated content panels, tags on a sticker |
| Bone | `#ecefec` | `Hue.bone` | Navigation bar, accordion rows, soft surfaces, muted chips |
| Plaster | `#eeeeee` | `Hue.plaster` | Input field backgrounds, disabled surfaces, empty tracks |

Every text and icon on lime, yellow, pink and blue is black. White on the green would have a contrast of about 2.2 to 1, too little to read outdoors.

## Tokens: Typography

### Space Grotesk

The single typeface of the whole app, a geometric grotesque deployed at extreme display sizes with aggressively tight leading (0.77 to 0.80), so that headlines feel like architectural cutouts rather than composed type. Weight 600 at display, 500 at body and UI. The tight line height at large scale is the signature: it stacks "Say it." and "Snap it." into a single visual block.

- **Weights:** 500, 600
- **Sizes:** 11, 13, 14, 18, 21, 25, 26, 28, 32, 35, 53, 70, 84, 105, 153, 158, 176
- **Line height:** 0.77 to 0.90 for display (70 to 176px), 1.0 to 1.13 for subheadings (25 to 53px), 1.25 to 1.50 for body
- **Letter spacing:** normal at all sizes. The visual tightness comes from line-height compression, not from negative tracking
- **Other scripts:** Space Grotesk has only Latin letters. Every other script uses the phone's own font. A line of it is never lower than 1.4, and never lower than 1.9 in Urdu and Kashmiri, whose letters hang, so that marks above and below are never cut. The numbers 0 to 9 are written the same in every language and keep the tight line. `themeFor` does this

### Type Scale

| Role | Weight | Size | Line height | Token |
|------|--------|------|-------------|-------|
| caption | 500 | 11px | 1.5 | `labelSmall` |
| body-sm | 500 | 13px | 1.4 | `bodySmall` |
| body | 500 | 14px | 1.5 | `bodyMedium`, `labelMedium` |
| body-lg | 500 | 18px | 1.5 (1.25 for one-line labels) | `bodyLarge`, `titleMedium`, `labelLarge` |
| subheading-sm | 500 | 21px | 1.2 | `titleLarge` |
| subheading | 500 | 25px | 1.13 | `headlineSmall` |
| heading-sm | 600 | 35px | 1.06 | `headlineLarge` |
| heading | 600 | 53px | 1.02 | `displaySmall` |
| heading-lg | 600 | 84px | 0.9 | `displayMedium` |
| display | 600 | 153px | 0.8 | `displayLarge` |

A display number or headline is set at 153px and shrinks only as far as the width of the phone demands. It is always on its own line, with room around it.

## Tokens: Spacing and Shapes

**Density:** spacious

### Spacing Scale

4, 7, 9, 11, 13, 18, 26, 31, 35, 42, 44, 53, 55, 70, 80, 105, 149. In code: `Gap.x4` to `Gap.x149`. Use no other distance.

### Border Radius

| Element | Value | Token |
|---------|-------|-------|
| nav | 9px | `Radii.nav` |
| tags | 14px | `Radii.tag` |
| cards | 17.5px | `Radii.card` |
| inputs | 35px | `Radii.input` |
| buttons | 35px | `Radii.button` |
| large elements | 53px | `Radii.large` |

### Layout

- **Page max-width:** 600px on a tablet. The phone is the main size
- **Page margin:** 18px
- **Section gap:** 80px between the hero and the rest on a page with one message, such as a poster (42px on a phone lower than 850px, 26px below 700px). 42 to 53px between the groups of a working page. 26px only between a display number and what belongs to it, such as its progress, its question or the three level cards
- **Card padding:** 26px. 18px inside a row or where three cards share the width of a phone
- **Element gap:** 18px

## Components

### Green Log Pill

**Role:** Primary action. `ActionPill`

Vivid green (`#05c92f`) pill with black text, 35px radius, 18px vertical padding, 26px horizontal padding. It contains one thin icon followed by the label at 18px weight 500. This is the only filled chromatic button in the system: every other button is black or ghost. One per screen at most.

### Black Pill

**Role:** Main action of a page that does not log a meal, and supporting action elsewhere. `FilledButton`

Solid carbon (`#0f0f0f`) pill, 35px radius, white text at 18px weight 500 (14px where space is short), 14 to 18px vertical and 18 to 26px horizontal padding. Use it as a supporting action when green is already present on the page. A label that needs two lines is centred and drops its sign, in every pill. `PillLabel` does this.

### Ghost Pill

**Role:** Quiet action. `OutlinedButton`

No fill, 1px carbon border, 35px radius, black text. The same size as the black pill.

### Navigation Bar

**Role:** The three tabs. `NavBar`

Bone (`#ecefec`) container, 9px radius, holding Diary, Trends and Settings at 13 to 14px weight 500, separated by thin 1px vertical dividers in `#0f0f0f`. Above each name stands its thin icon at 21px. The chosen tab is a carbon cell with white text. It sits at the bottom, in reach of a thumb, with the green log pill beside it. A tap on the open tab goes back to its start: the top of the page, and today in the Diary. Each tab is as wide as its name needs, with the same room around every name. With large text the names are never smaller than 14px, the tabs drop their icons, and the pill keeps its word and drops its sign. The pill also drops its sign where the names would otherwise shrink below 85%, as with the long words of some languages. When the names need more room, as in Malayalam on a small phone, the Log button beside them gives up its word first and shows only its plus sign. A screen reader still says what it does.

### Hold Menu

**Role:** The fast way to log, for a hand that knows it. `QuickAdd`

A tap on the green pill opens the sheet. Holding it for 250ms, or pulling up from it, lifts a column above it: Say or type, Photo, Search and Scan, nearest first, and above those the two foods eaten most at this meal. The names stand towards the middle of the screen, so that the thumb never covers them. Each sign is a 53px circle in its confetti colour with a 1px carbon border, each name a white label with a 14px radius. The page behind is veiled in canvas at 94%, the button and the tabs stay clear, and one line at the top says where the food goes.

- **Slide and let go.** The choice at the height of the finger turns carbon and its sign grows by an eighth. How far the finger is to the side does not matter. Letting go chooses, and a food is logged at once with the amount of last time and undo
- **Nothing by accident.** Letting go without having moved leaves the column open for a tap. Sliding back to the button, a tap beside the column and the back button close it
- **Room.** On a low screen the foods are left out first, then the lines come closer. Languages that run from right to left mirror it
- **Never the only way.** Everything in it is also in the sheet, and a screen reader has the four ways as actions of the button. The sheet says that Log can be held, three times after the first four, and never to someone who has done it

### Confetti Accent Card

**Role:** Coloured cards that make a number or a choice stand out. `Sticker`

Solid-fill cards in Sticker Yellow, Cotton Pink or Powder Blue, 17.5px radius, 26px padding (18px in a row of three). They contain a short headline at 18 to 25px weight 500 in black, and a small pill tag at 11 to 13px on white with a 14px radius. They inject colour into the monochrome system: never more than 3 in one visual field, and always with canvas between two colours. A tag over a photo or the camera has a 1px carbon border (`outlined`).

### Level Card

**Role:** Protein, carbs and fat at a glance. `LevelSticker`

A confetti accent card that fills from the bottom towards the goal, like a glass. The unfilled part is Pure White. A 1px carbon border holds both. The name, the amount and the goal are always written on it, below the icon of the nutrient, so the colour is never the only sign. 18px padding, 13px with large text, and the three amounts always have one size. Without a goal the glasses show how the energy is shared between the three, and a line below says so (`MacroRow`).

### Accordion Row

**Role:** Anything that expands or opens. `AccordionRow`, `RowTile`

Bone (`#ecefec`) background, 17.5px radius, 26px vertical padding for a row that stands alone (`roomy`) and 18px in a list, the title at 18px weight 500 in black on the left, and a sign on the right. Rows stack with 4 to 7px gaps. Expanding unfolds the details (see Motion explains), and the page moves up with a row that opens below its edge, never so far that the title leaves the page. Muted text is `#5a585a`. The short note of a closed row is one line, and up to three with large text. A row for a food starts with the sign of its kind (see Icons).

The sign says what a tap does:

- a plus in a circle (1px border, 24px) opens the row in place, or adds something
- an arrow to the right opens a page
- an arrow down opens a sheet with choices (`ChoiceRow`). The sheet opens at the chosen one, on bone with a check

### Paper Card

**Role:** A panel of content, such as a chart. `PaperCard`

Pure White, 1px carbon border, 17.5px radius, 26px padding.

### Display Headline

**Role:** The one number or sentence a page is about. `Display`

Space Grotesk 600 at up to 153px, line height 0.77 to 0.80 (0.9 when it has several words), black. The extreme line-height compression makes it a single visual mass. Centred or left-aligned, never justified. One per page. A number that counts has the size of its end value from the start, so that nothing below it jumps. When the size itself changes, the page glides.

### Section Eyebrow

**Role:** Small text above a display headline. `Eyebrow`

Space Grotesk 500 at 14 to 18px, black or `#5a585a`, aligned with the headline below it. It says what the massive number means. Above calories eaten, in the Diary, in a meal and in Trends, it starts with the flame.

### Way Cluster

**Role:** The ways to log a meal. `WayButton`

Sticker cards or soft pastel circles (yellow, pink, blue), each with one thin line icon in black and a short label. Cards stand two by two. On a phone with less than 760px between its system bars they become one row of 55px circles with the name below at 13px, so that the foods to add again and the workout row below them stay in view. The workout row has one line: the workout that runs, the next one of the plan, or "Workout". With large text the circles stand two by two.

### Confetti Dots

**Role:** The mark of the app. `ConfettiDots`

Three small overlapping circles in a row in pink, yellow and blue with 1px carbon borders, 12 to 16px each, used beside the name CaloLens.

### Plus Toggle

**Role:** Expand, collapse and add. `PlusMark`

Circle, 1px carbon border, 24px, containing a thin plus. It turns into a minus when its row is open, and into a check on carbon when a food is chosen. It is 24px in every row. The area that answers a finger is always at least 48px.

### Input

**Role:** Text, numbers and search

Plaster (`#eeeeee`) fill, 35px radius, 18px text, no border. The one number a form is about may be 53px. Focus shows a 1.5px carbon border. A problem is written under the field in black, with a small sign in front, never by colour alone. Help and problems may take up to six lines, so that no sentence is cut. With large text the name of a field always stands above its text.

### Bottom Sheet

**Role:** A short choice that belongs to the page behind it. `showAppSheet`

Paper White, 1px carbon border along the top and its two corners, not down the sides, 35px top corners, title at 25px, 26px padding. It closes with a swipe, a tap outside or the choice itself. A sheet never opens another sheet.

### Confirm Dialog

**Role:** The question before something that cannot be undone. `confirm`

Paper White, 1px carbon border, 35px radius, 26px padding on every side at every text size, 18px from the edge of the phone. The question at 25px, one short text at 14px, then the action as a black pill and Cancel as a ghost pill, one below the other. The black pill names what happens, never "OK".

### Segments

**Role:** Two to five short choices that are all visible. `Segments`

Bone pill, 35px radius, 52px high, names at 14px. The chosen one is white on a carbon thumb that slides there in 200ms. When four names do not fit side by side they stand two by two in the same pill, whose corners then follow the thumb with 4px around it. After that a name takes a second line rather than get much smaller. Where a word of three names would still break, they stand one below the other. No name is ever smaller than 13px.

### Choice Chip

**Role:** One of several answers of different length, such as a measure. `ChoiceChip`

White pill with a 1px carbon border and black text at 14px. The chosen one is carbon with white text and has no check. Chips wrap to the next line with 7 to 9px between them.

### Switch

**Role:** Something that is on or off and takes effect at once. `Switch` at the end of a `RowTile`

1px carbon border. Off: white with a carbon dot. On: carbon with a white dot. The whole row answers a tap, and a screen reader hears one switch.

### Round Button

**Role:** Back, delete, calendar and other single signs. `CircleButton`

White or clear circle, 44px, 1px carbon border, black sign, also over a photo. The touch area is 48px, but the circle itself stands on the page margin. `bare` leaves only the sign, for a quiet action inside a row.

### Hold Button and Stepper

**Role:** An amount that goes up or down. `HoldButton`, `AmountStepper`

White circle with a 1px carbon border and a thin plus or minus. A tap is one step, holding it keeps counting. A step is 10g, 1g up to 10g, or half a measure, and less never makes an amount larger. At the last step the line and the sign are Slate and the button is off for screen readers. 40px in a Plaster row with the number between them, 70px in the portion sheet, where the number is the largest thing and the kcal stay in view above the button.

### Question Pile

**Role:** What the app is not sure about, before a meal is saved. `AskBox`

One Sticker Yellow card with one question and its likely answers as pills. An answer brings the next card. The button says how many are left. A second question is never visible at the same time.

### Swiped Card

**Role:** A saved meal, or a food of a meal, that a swipe to the left deletes. `SwipeAway`

The card slides over one Obsidian card of the same size with a white bin on the right, so all four corners stay round. The message that follows always offers undo, and a screen reader gets the same as an action.

### Problem Card

**Role:** Something went wrong and there is a way on. `AskBox.problem`

Cotton Pink card with a warning sign level with the first line, one sentence that says what happened, and the best next step as a black pill. Other ways are ghost pills. It replaces the thing that failed, so the page never shows both. When a whole page is about the problem, the pills stand at the bottom in reach of a thumb (`NotOpened`). Trying again shows that it is trying, and a second failure says something new: how many times it was tried.

### Camera and Voice

**Role:** The two ways that watch or listen. `PhotoScreen`, `SpeakScreen`

Both start by themselves, because the person has just asked for them. Nothing else in the app does: a camera or a microphone never opens on a page where somebody did not choose it, with a screen reader on, after a problem, or after undo.

**The meal camera.** `CameraCard`

- **Live at once.** The video fills a card with 17.5px corners, framed by four white corners with a carbon line. A line drawing of a plate with the words "Fit the whole plate in" covers it while the camera starts, for about a second. Then the plate shrinks into the hint pill. The shutter works from the first live picture, also during that movement
- **The hint pill.** One hint at a time at the bottom of the video, in a 35px pill. White with the small plate while nothing is wrong, Sticker Yellow with an icon when something is: "More light", "Tilt the phone a little, so the height shows", "A little more from above". A hint comes only after two looks agree, light before angle. It is advice: it never blocks the shutter, makes no sound and no touch
- **The shutter.** A green circle in a white one with a carbon line, 70px in all, between two white circles for the gallery and the light. It is the one main action of the page, so it may be green
- **The ring.** After the shutter the photo stands still, and a ring closes in the main button for 3 seconds with the seconds inside. Then the photo goes to the provider, whose name stands below. A tap on the button sends it at once. The white cross on the photo takes it back before anything is sent. With large text it takes 6 seconds, and scrolling the page stops it: who looks further down is not done yet. The ring keeps its time also with less motion, because it is a wait and no decoration. `ClosingRing`
- **Note pills.** "Anything to add?" with Choice Chips: Home-made, Restaurant, Little oil, No sugar, Write. A tap starts the ring again, so that nobody is rushed. "Write" stops it and opens the keyboard. On a phone held sideways they stand beside the photo, so that they are in sight while the ring closes
- **No ring** with a screen reader, without a provider, or while the app is not in front. The button waits then
- **When it cannot open**, the Problem Card offers the phone's own camera app and the gallery

**Voice.** `QuietJudge`

- A large Sticker Yellow card with the microphone in a ring of marks. A mark grows as loud as the voice was, and the dots that are left are the time that is left
- **It listens on opening and stops by itself**, about two seconds after the last word, measured against the noise of the room. "Listening. It stops when you are quiet." says so. In a room that is as loud as the voice it waits for "Done". When nobody speaks for about 8 seconds, it stops and sends nothing
- **"Type instead"** throws the recording away and opens the keyboard. The page remembers which of the two was used last and starts with that one

### Scan

**Role:** Getting a packaged food into the diary or the food database. One camera for the barcode and for the nutrition table

- **One camera.** The page finds out by itself what it sees, and nobody chooses first. A white tag at the bottom of the video says what it looks for or does: "Barcode or nutrition table", "Reading the table", "Looking it up". Below the camera stand two quiet ways: a photo from the gallery as a ghost pill, and the field for a barcode
- **It shows what it reads.** Once two names and a number beside one were read, the four corners leave the edge of the video, go to the table and close into a border around it, with the same white edge as the corners. It leans with the packet. Each row turns Sticker Yellow at 35% once it has been read, never before. Every further picture makes the yellow stronger, row by row and up to 60%, so it never goes back. The border moves in 320ms, a row takes 200ms, and with less motion both are simply there. One bad picture does not send the border away. After two without a table, the corners return to the edge
- **The barcode wins.** A product that is found opens its amount at once. Below it a ghost pill offers to read the table instead
- **Not found is not the end.** The card is blue, not pink, because nothing failed: it says "Now the nutrition table", and the camera stays open above it at its full height. The same when the values are missing, there is no internet, or looking up is off. Those keep their own best step
- **Hard to read.** A Problem Card after a few seconds of trying, never a silent wait, also when the table is seen and only its numbers cannot be read. It names what is missing. Steps: try again, type it, and, when a provider for photos is set up, "Read with" its name. The photo goes to a provider only after that tap, and the line below the steps says so
- **A table that was read and left** does not open again by itself. A row says that it is there

### Checking a Table

**Role:** Comparing what was read with the packet, before it is saved. The New Food form, already filled in

- **The photo of the table** stands on top, as wide as the page and at most 260px high, on Bone with 17.5px corners and a 1px border. A tap opens it large, where two fingers zoom. It is thrown away afterwards
- **The numbers come first,** the name and the picture after them, because they are compared with the photo
- **The doubt mark.** A number that may be wrong has a Sticker Yellow field, a warning sign and the words "Check" below it. One that was not found is empty and says "Not read. Type it." Typing takes the mark away. A line above the numbers says how many there are. Without any, it still asks for one look
- **Front of the packet.** A round camera button beside the name. Its photo becomes the picture of the food, and its largest words the name, when none is there yet
- **One tap saves.** The black pill is always on, also with marks. Saving never happens by itself

### Start

**Role:** While the app opens the diary, and when that fails

Every fresh start plays the opening once, in about 1.2 seconds, while the diary loads behind it. The pink, yellow and blue dots drop from above and bounce into the logo, and the name CaloLens comes out beside them (700ms). Then the name goes back in, the dots gather in the centre and open as the pink, yellow and blue rings of a lens, with carbon lines between them, and the first page shows through the hole (520ms). Coming back to an app that is still open plays nothing.

When the diary takes longer, the dots hop one after the other until it is ready, and after 400ms the page says "Opening your diary" in Ash Gray. The lens opens only once the first page is there, so nothing jumps. The page can be touched as soon as the lens opens. When the phone asks for less motion there is no opening: the page comes at once, or the still logo with the same words after 400ms. When the diary does not open, the page has a 35px headline, a Problem Card and its pills at the bottom.

### Onboarding

**Role:** The first start, played instead of read. It asks one thing on each page and sets up the app with the answers. `OnboardingScreen`, `Stage`, `Ruler`

- **The three dots** of the logo are its actors: pink, yellow and blue, 1px carbon border, no face, no arms. They stay on the page the whole time and roll, hop or fly to their next place, so that all pages feel like one scene. They squash when they land and stretch when they jump, and a finger can flick them. On the page of the goal they grow into protein, carbs and fat, the colours they have everywhere
- **A page.** The stage at the top, a 35px question, one short line, the control, and the button at the bottom. "Next" is a black pill. Only "I really ate this", "Start my diary" and the two buttons that are learned on the practice page, "Log" and "Save meal", are green, and there is never more than one on a page. On a phone 640px high the question, its control and the button are visible at once where the text has its normal size. Only notes, guides and the lower part of "Make it yours" may need a scroll. A second tap right after a page came does nothing, so a double tap skips no question
- **Every answer is ready.** A page starts with a likely answer, or with the one given before. Only age, height and weight wait for the first touch, because a goal is never worked out from numbers nobody gave
- **New to it?** The second page asks whether counting calories is new, with two rows that answer and go on in one tap. Only who says yes sees the four pages that explain, everybody sees the practice page. They are written for someone who has never heard of a calorie: one idea on each page, shown by something that moves and can be touched, no formula, no studies and no "should"
  - *A calorie.* A seesaw: a spoon of oil on one side, dishes with as much energy on the other. The food falls, the board swings and comes to rest level. The amounts are true to the food table
  - *Less, the same or more.* The dots stand on the line that a weight takes over some weeks. It tilts with the choice
  - *Protein, carbs and fat.* The dots are large, wear their icons and introduce themselves
  - *A day.* A bowl that fills with the meals of an example day. It is called an example, because nobody has a goal yet
- **Practice.** Logging a meal once with the real buttons: Log, one of the four ways, the check, "Save meal". The dots are the three steps, and a step that is done lifts its dot onto a block. The page says that nothing is saved, and "Try another way" starts it again. Back goes one step back
- **Skip.** 13px, Ash Gray, at the top corner, touch area 48px. It leaves the whole onboarding and keeps what was answered. A message says where to go on
- **How far.** A 6px bar at the top fills with pink, yellow and blue, one after the other, on Plaster
- **Humour.** The dots are funny, the words are dry: at most one such line on a page. Never about weight, a body or an appetite, and the pages for weight, body fat and the aim are kind and plain. Where a language has no fitting joke, the line says something useful
- **Guides.** A page whose question has a guide shows it as a small ghost pill. It opens above the onboarding and leads back to the same page
- **Ruler.** The number at 53px above a scale with thin carbon lines, a longer one at every fifth or tenth, and a carbon needle in the middle. A finger pulls the scale or the number, which rolls on and stops on a whole step. A tap on the number types it. A screen reader hears an amount that goes up and down
- **Exceptions, only here.** The dots may move for longer than 600ms, and confetti falls on the last page too. They come to rest about five seconds after the last touch. When the phone asks for less motion they stand still in their pose, pages change at once, and everything works the same
- **Again.** A row in Settings plays it from the beginning with every answer filled in. A goal or a plan is only replaced when something was changed, with undo

### Meal Photos

**Role:** Looking back at what was eaten

- **In the diary.** A meal with a photo shows it at the start of its row, 42px with 9px corners, in place of the icon. The other rows of that day keep the same width free, so that the names stay in line. Opened, the photo stands on top of the foods, 149px high. A tap shows it in full
- **Meal photos page.** Photos by day, the newest first, in lines that are always full: one photo takes the whole width, more stand two or three in a line, with 7px between them, 17.5px corners and a 1px border. A small white tag in the corner carries the calories. With large text at most two stand in a line. The page opens from a Round Button on the diary and on the camera page once there is a photo, from Settings, and from the page after saving
- **One photo.** The whole photo is never cut. Below it are the time, the calories, the foods and the three nutrient glasses. A swipe shows the next one. Delete takes only the photo, not the meal, and can be undone. Deleting all of them cannot, so it asks
- **Nothing yet.** Three paper cards in the confetti colours, and the one step that is missing: take a photo, or switch keeping them on
- **Private.** The page says that the photos are only on this phone, and that a backup can take them along. With "Hide numbers" no calories are shown

### Pictures of Foods

**Role:** Knowing a food again at a glance

- **In a list.** A food shows its picture before its name, 42px with 9px corners and a 1px border. A food without one shows the sign of its kind, in the middle of the same width, so that the names stay in line. The same in the diary, the search, the review, the log sheet and the food list (`FoodSign`)
- **Opened.** The portion sheet shows it 80px wide with 17.5px corners at the start of its head, the food page 149px wide above the name. The maker and the licence stand below in small text, and a tap on the picture opens their page (`CreditedPicture`)
- **Whose picture.** A photo the user took comes first, then the picture they chose, then the one of the app. "No picture" shows the sign
- **Shared.** Many foods share one picture: all beef steaks show the same steak. When it shows something close and not the food itself, the food page says "A similar food"
- **Without room.** On a phone narrower than 350px and with large text, pictures step aside like the signs, so that names stay readable
- **Never waiting, never an error.** The small version is there at once and the large one takes its place quietly. No spinner, no empty frame and no message when a download fails. Only "Keep all pictures on this phone" on the Food database page shows how far it is, because the user asked for it there
- **Credits.** "Photo credits" in Data and licences lists every picture
- **Which pictures.** One food, seen from near, without people, hands or text. A picture of another dish is worse than the sign

### Food Database

**Role:** Where the food data comes from, and every food there is. A page behind one row in Settings

- **First the foods.** A blue sticker with the number of foods and a few of their pictures opens the list. The number is the largest thing on the page
- **Sources.** One bone row for each source: its name, its number of foods, and a switch. Two bare round arrows move it up or down. Own foods come first and have no switch, because they can never be missing. A line below says what the order does
- **Pictures.** The switch for downloading, then the switch "Keep all pictures on this phone" with the size of what is missing. While it runs, its text counts the pictures, with a thin carbon bar below. Then two small ghost pills: look for new ones, and delete the large ones
- **Nutrients.** Chips for fibre, sugar, saturated fat and sodium. Protein, carbs and fat always show

### Food List

**Role:** Finding one of thousands of foods, and what the user changed

- **Search on top,** as on the search page, and below it one line of chips that scrolls sideways: Filter, All, Yours, Edited, Favourites, Hidden. A chosen filter turns the first chip carbon and says how many are on
- **Filter sheet.** Kind of food, source and order, as chips. The black pill at the end says how many foods remain, before the sheet closes
- **Rows.** Picture, name, then the kcal of 100 g and the three macros in small text. When two foods have the same name, their source stands below. Rows are drawn as they come into view. The number of foods stands above the first row
- **New food.** A round plus at the end of the title bar. Its form starts with the row "Scan a packet", which fills it in and logs nothing

### Packaged Foods Online

**Role:** Finding a product that is not on the phone, below the results of the search page

- **One row** after the last result: a globe, "Search packaged foods online", and what it sends in small text. It never searches while someone types
- **The answer stands in its place** under the heading "Packaged foods", as usual food rows without the tag of the source, products sold in India first, with a shimmer while it waits. No results and problems are one quiet line, with "Try again" as a ghost pill
- A product is kept on the phone once it is used, not before

### Food Page

**Role:** Everything about one food, and the way to change it

- **Head.** Picture, name at 32px, source, and the tags "Edited" or "Hidden"
- **Numbers.** A choice between 100 g and the usual measure, the kcal large, the three macros and the chosen nutrients. A value the data does not have shows "No data", never 0
- **Actions.** "Edit" is the black pill at the bottom. Above it, as ghost pills: "Add to a meal", "Hide" or "Show again", and for a changed food "Back to the original". The star stands in the title bar
- **After a change** a message offers to work out old meals with this food again. Nothing old changes by itself. Undo brings everything back

### Celebration

**Role:** The moment after a meal is saved

Confetti chips in the three sticker colours fall once, in under a second, and come to rest around the calories of the meal. Never more than once, on no other page except the last one of the onboarding, and not at all when the phone asks for less motion.

### Day Glass, Week and Calendar

**Role:** How full a day was, and the way to another day. `DayGlass`, `WeekStrip`, `showCalendar`

- A white glass with a 1px carbon border and 9px corners that fills with carbon from the bottom towards the goal. In the week it is 24 by 35px, in the calendar a 13px dot. Empty means that nothing was logged; an empty dot has a Slate border, so that the logged days stand out. A day still to come has an Ash border in the week, no dot in the calendar, and does not answer a tap
- The chosen day is a carbon cell with 9px corners and white text. Today has a thin carbon line around its number
- The week runs from Monday to Sunday above the number of the day. A swipe goes to the same day of another week, never past today, so the week and the title always agree
- The calendar is a bottom sheet with one month, two round buttons and a swipe for other months, and a ghost pill for today. It opens from a Round Button whose sign is a calendar page with dots for the days. A tap on a day chooses it and closes the sheet. Six rows are always reserved, so that the buttons keep their place
- A screen reader hears the day and its amount, such as "Friday 25 December, 1,979 of 2,000 kcal"

### Choice Card

**Role:** One of several setups, where each needs a line of explanation. `ChoiceCard`

Bone row, 17.5px radius, 18px padding, title at 18px and a note at 14px. The chosen one is Pure White with a 1px carbon border and the tag "In use". A logo on a 42px circle stands in front where a provider is meant (`VendorLogo`), and the chosen one carries a small check. A tap chooses at once and the message offers undo.

**A choice keeps its place.** The cards never change their order while the page is open, and what is above them may change its height only when the page moves along, so that the card stays under the finger (`HoldBelow`). In a row of cards that is swiped, the choice counts when the row has come to rest.

### Language

**Role:** The choice between English and the 22 languages of the Eighth Schedule of the Constitution of India. `LanguageScreen`

- **Way in.** A row with a globe near the top of Settings, and a ghost pill with a globe on the first page of the onboarding, both with the name of the language the app is in
- **The list.** "Same as the phone" first, then every language by its English name. A row shows the language in its own script, so that its speakers find it, and its English name below. The chosen one is bone with a check. One tap changes the whole app at once, this page too, and nothing asks for a confirmation
- **Beta.** A yellow tag marks a language whose translation probably has more mistakes. The top of the page says that AI wrote the translations, and the last row reports a mistake
- **What follows.** The names of our own dishes, dates, the meal summary and its voice. Where there are no summaries in a language, the chosen row says in which language they stay. All other foods keep the name they came with

**Right to left.** In Urdu and Kashmiri the whole page is mirrored: rows, arrows, the way back, charts, the week, the pictures and a note that leaves the pile. Time runs from right to left. The mark of the app, photos, numbers and logos are never mirrored. In code: `start` and `end` in place of left and right, and `Turned` around a drawing that has a direction.

**Room.** Words in other languages can be half as long again. A label may take a second line before it shrinks, and never loses its end. Two buttons side by side share the width equally, unless a word needs more than its half: no word is broken in the middle. `TwoPills`

### Units

**Role:** Metric or US, for everything at once. Settings, below the app language

- **The choice.** Segments with "Metric" and "US", and below them the units of the chosen one: kg, cm, g, ml, or lb, ft, in, oz, fl oz. One tap changes every page. A new diary starts with metric
- **What changes.** Weights of the body and in a workout, height, waist and other measures, and amounts of food and drink. Protein, carbs, fat and "per 100 g" stay in grams and energy stays in kcal, because packets print them so. The text of the guides stays metric
- **Never a changed number.** The diary keeps metric. Going back and forth changes nothing, and neither does saving a page without touching the number
- **Steps that fit.** 5 lb in a workout, 0.5 oz for food and 0.1 oz below one ounce
- **Height** has two fields in one row, feet and inches, each with its unit behind it (`FeetRow`). Every other number has one (`NumberEntry`)

In code: a page never writes a unit itself. It asks `context.units` and the functions in `core/text.dart`.

### Notifications

**Role:** Reminders that people choose, and nothing else. `NotificationsScreen`, a row with a bell in Settings, and the switch "Remind me of meals" on the "My app" page of the onboarding

- **Off until chosen.** Each kind has its own Switch Row: meals, workout days, end of a rest, weight, check-in, backup. The phone asks for its permission with the first switch, never before
- **Times** unfold below a switch as white rows. A tap opens a sheet with Time Wheels. The times of the meals follow the diary until someone sets their own. Each meal has a switch too
- **Few.** At most one for each main meal, and none for a meal that is logged already or never logged. After a week without a meal, those for meals stop, and after a week without a meal or a workout, those for workouts. What passed while the phone was off is not shown later, and a message goes when its task is done. Never a series, a streak or a second message about the same thing
- **What it says.** The title is the thing itself, such as "Lunch", the line below says what to do. Never a food, an amount or a weight, because others can see a locked phone. No blame, and nothing about eating too much
- **A tap opens the place to do it:** the Log sheet for that meal and day, the workout, Trends or Backup. The one for a meal has two buttons, Say or type and Photo
- **When the phone says no,** the switch stays off, and a Problem Card says so with a button to the phone's settings. "Send a test" shows whether it works. A closed row explains what to do when a phone holds reminders back
- **The sign** in the status bar is the lens with its four dots, in one colour

### Time Wheels

**Role:** Setting a time of day. `TimeWheels`

Two wheels, hours and minutes in steps of five, and a third for AM and PM when the phone uses 12 hours. The chosen line stands in the middle on a Plaster bar with 35px corners, and the ones around it are faded. The hour stands before the minutes in every language. A finger spins a wheel, and a tap on a number brings it to the middle. The time counts as soon as the wheel rests. There is no Save button: closing the sheet is enough, and the message offers undo. Each step gives the `spin` touch. A screen reader raises and lowers each wheel.

### Backup

**Role:** One file to keep safe or to take to a new phone. `BackupScreen`

- **Save and restore** are two Segments on one page
- **Two Switch Rows** on the way to a file, both remembered: "Lock with a passphrase", on at first, and "Add meal photos", off at first, with the number of photos and their size below it. Without any photo the second one cannot be switched on and says why
- **Locked.** The passphrase and its repetition stand below the switch and fold away with it. **Open.** One line says that anyone who has the file can read it. It is said again after saving, and nothing asks for a confirmation
- **Restoring** shows a passphrase field only for a file that has a lock
- **How far it is.** The pill shows the part that is done while the file is written or read, and the page stays usable
- **What stays out** is listed below, always: the API keys and the AI history, and the photos while their switch is off

### Engine

**Role:** Who does what: the setup of the AI. Settings, then Engine

The page goes from one tap to every detail, so that nobody has to read all of it:

- **Suggested for your keys.** Choice Cards made from the keys that work: the best mix, the lowest price, one company only, and this phone only. Each says who gets what. A mix that fits none of them stands first as "Your own mix"
- **Who does what.** One row for each job in the order of a meal, in three groups: understand, decide, tell. A row has the logo, the job, the model and the provider. A job that is off has the phone and says what happens in its place
- **Your keys.** One row for each provider, then which key to get first
- **How CaloLens works.** A Paper Card with the small diagram, always the last thing on the page

Without a key only the last two groups and "This phone only" are shown.

### Model List

**Role:** Choosing the model for one job. `ModelScreen`

A page, not a field: a model is never typed, except on a server of the user that has no list. It opens with one sentence about the job. Below it each provider with a key has its name with the logo and its models as Choice Cards without a logo: the name, what it is good at and its list price. "Suggested" and "Free tier" are small tags. Models that this version does not know stand behind an Accordion Row and say that nobody has tried them here. Providers without a key come last, as rows that lead to their setup. A tap chooses, goes back and offers undo.

### Diagram

**Role:** How the app works, drawn instead of told. `HowScreen`, `MealMap`

Flat shapes joined by 2px carbon lines, no arrowheads larger than 7px and no perspective. The colour always says **where** something happens, and a key above the first diagram says so in words:

- Pure White with a carbon border: on this phone
- Powder Blue: sent to a provider of the user
- Sticker Yellow: the user decides

Provider logos stand on white circles. Lines draw themselves once in 600ms when a diagram comes into view, and are simply there when the phone asks for less motion. Every diagram has one sentence that says the same for a screen reader. With large text a diagram becomes a list. A step opens in place for its details (`AccordionRow`), and every number in an example comes from the food table and the app's own maths, never typed in.

### Goal

**Role:** Working out a daily goal and changing its parts. `GoalScreen`, `showMacroEditor`, `showBodyFat`

- **The page.** The goal is the display number at the top and changes with every answer below it: about me, body fat, how much I move, weight training, what I want. A line under each choice says in words what it means, such as the kg a week. Nothing changes the goal in force until "Save goal"
- **Macro editor.** A tap on a glass opens a sheet with protein, carbs and fat, each with a stepper of 5g, its share of the energy and the grams per kg (per lb with US units). The energy stays, so carbs give way to protein and fat, and fat gives way to carbs. A bar in the three sticker colours shows the shares, with a 1px carbon line between them. "Back to suggested" undoes every change. An unusual amount gets one sentence with a warning sign, and is never refused
- **Body fat.** One row with the percentage and where it comes from. Its sheet has four ways, as Segments: the estimate, a tape measure, a number the user knows, and drawings. The estimate says how rough it is
- **Drawings.** Five plain outlines of a body from the neck to the thighs, one carbon line, white inside, no face, no clothes and no skin. They and the figure that shows an exercise (see Exercise Figure) are the only people in the app. Each has its percentage below it, and the chosen one is a Choice Card
- **Training days.** A switch gives training days more carbs. Its note has both amounts of energy

### Workout

**Role:** Writing down a workout while doing it, with one hand. `WorkoutScreen`

- **Way in.** The green log pill offers a workout as a quiet row below the ways to log a meal. In the diary a workout is one row below the meals, with its name, the sets and the minutes. Energy burned is never shown and never added to the goal
- **A set.** One bone row in a white card for its exercise: the number of the set, the weight, the repetitions, and a Plus Toggle that turns into a check. The amounts are filled in from last time. One tap on the check finishes the set and stores it at once. A tap on an amount opens a sheet with steppers. The first time there is no weight, so the check asks for it
- **Rest.** After a set the rest runs down quietly at the bottom, above the black pill that ends the workout, and then counts how long it is over. A tap on the line unfolds the lengths: 1:00, 1:30, 2:00, 3:00. The choice is kept. It never makes a sound by itself. Someone who wants a signal switches it on under Notifications: a touch pattern in the open app, a notification when the app is not in front
- **A little more.** When every set reached the top of its range last time, a Powder Blue card in the exercise says so, and the new weight is already filled in
- **Plans.** Choice Cards, each with its days. A plan that is followed shows its next workout first
- **Times.** A workout goes on for up to 12 hours, also past midnight. A correction after it has ended never makes it longer. A look at an empty plan does not end the one that is followed, and an own plan that stays empty is not kept
- **In Trends.** One bar for each muscle, carbon on Plaster, with the recommended range as two thin lines and the number of sets at the end. Progress of an exercise is a line like the one for weight

### Exercise Figure

**Role:** Showing how an exercise is done. `ExerciseFigure`, `MovingFigure`, `showExercise`

- **The figure.** One body with fixed proportions, drawn in code: a 1.5px carbon outline, white inside, round limbs, no face, no hair, no clothes and no skin. A thin line down the back tells it from the front. Every exercise uses the same body, seen from the side that shows the movement best
- **Muscles.** Sticker Yellow for the muscle that works most, Powder Blue for those that help, as a soft stroke on the limb. The words below the picture say the same, so nothing depends on colour. Cardio has no colour
- **Equipment.** The same line. Frames are white, cushions Plaster, weights carbon. A plate is a thick ring, so that the body behind it is seen. Machines are simplified, because they differ from gym to gym
- **Small.** 48px on white at the start of a row and in the card of a workout, still, in the position that says most. A tap on it opens the sheet, a tap on the rest of the row does what the row does. An exercise the user made has the dumbbell sign and no sheet
- **The sheet.** The name, the moving figure on Plaster, the muscles, the equipment, three short tips and who made them. When an exercise is being chosen, a black pill adds it
- **Movement.** One repetition takes about three seconds, with a short stop at each end, and repeats while the sheet is open. A tap stops it and shows a play sign. A position that is held is taken once and stays. Hands stay on what they hold, feet do not slide, and knees and elbows bend only as they can
- **Less motion.** Start and end stand side by side and nothing moves. An exercise with many positions, such as Surya namaskar, shows them all with their numbers, three in a line
- **Without room.** With large text, the small figure stands above the name, because it is the way to the sheet
- **Right to left.** The figure is never mirrored. English tips read from left to right on a page of any direction

### Check-in

**Role:** Every two weeks, whether the goal works. A Paper Card in Trends

One sentence with the result as its headline, then the numbers it comes from: the average weight of both weeks, the energy eaten, what the body probably uses. When something should change, the suggestion is a black pill with the new number in it, and "Keep my goal" a ghost pill. It never changes anything by itself, and the message after it offers undo. When something is missing, the card says what, in one line, without any blame. With "Hide numbers" there is no card.

### Guides

**Role:** Short articles about food and training. `GuidesScreen`, `GuideScreen`

- **The way in.** One bone card in Trends, below what the food adds up to and above the weight. It also shows without any meals and when numbers are hidden. Settings does not list the guides
- **The list.** One bone row for each guide with its icon, its title and the minutes it takes to read
- **A guide.** A 35px headline, the most important thing in a Sticker Yellow card, then short sections with a 25px title, text at 18px and at most one flat drawing or table each. Lines of text are never longer than 640px. Numbers of foods come from the food table of the app
- **Sources.** The studies stand in an Accordion Row at the end, with a link to each. A guide says what is uncertain, and when to ask a doctor
- **Language.** A Round Button with the translate sign stands at the top right of the list and of every guide. One tap turns the page into the other language at once: titles, minutes, text and the direction of the page. A screen reader and a long press give the name of the language it leads to, in its own script. The rest of the app keeps its language. The choice is remembered. Until somebody chooses, the guides follow the app, in English when the app's language has none. With a third language the button opens a list

### Charts

**Role:** Days and weight at a glance

- Black bars with 9px corners on a 1px carbon baseline. No grid, no value axis
- A touched bar stays black, the others turn Slate, and its value is written above the chart in the place of the average
- Today is striped, because it is not over. A day without a meal is an empty circle on the baseline, never a bar of zero
- The goal is a dashed line with its number at the end of the line
- Weight is one 2px black line with a dot on the last value
- A sentence above every chart says what it means, and a screen reader hears the same

### Message

**Role:** What just happened, with undo

Carbon pill-cornered bar with white text, above the navigation bar. It always offers undo after something was added or deleted. It is short and has no full stop, unless it has several sentences. It stays for 7 seconds with undo and 4 without, and with a screen reader an undo stays until it is used. It belongs to its page and goes when another page or tab opens, so that an undo is never left behind.

## Do and Don't

### Do

- Use `#05c92f` exclusively for the one pill that logs or saves a meal, or starts the app, and for the shutter of the meal camera. It is the only chromatic action colour in the system
- Set the display number or headline as large as the page allows, up to 153px, with a line height of 0.77 to 0.80, to achieve the architectural cutout effect
- Use a 17.5px radius for cards and a 35px radius for buttons and inputs. This two-tier rounding is the system's structural signature
- Communicate elevation through surface colour shifts (`#f9faf9`, `#ffffff`, `#ecefec`) and 1px borders, never through drop shadows
- Scatter confetti cards (yellow, pink, blue) to inject energy into the monochrome canvas, 2 to 3 per visual field at most
- Keep all body and UI text at weight 500 and all display text at weight 600. Do not introduce weight 400 or 700
- Use Space Grotesk as the sole typeface. Never pair it with a second Latin font

### Don't

- Do not use drop shadows, glows, gradients or blur effects. The system is intentionally flat and border-driven
- Do not use more than one accent colour in a single card or group. The confetti effect needs canvas between the colours
- Do not set display text with a line height above 0.90. The tight compression is what makes headlines feel monumental
- Do not introduce a second action colour. Use black or ghost buttons instead of more chromatic pills
- Do not use sharp corners on any interactive element: at least 9px on navigation, 17.5px on cards, 35px on buttons
- Do not pair the green pill with another green element on the same screen. It must remain the single chromatic focal point
- Do not use `#000000` and `#0f0f0f` interchangeably. `#0f0f0f` is for borders and dark surfaces, `#000000` for text and icons

## Surfaces

| Level | Name | Value | Purpose |
|-------|------|-------|---------|
| 0 | Canvas | `#f9faf9` | Page background: a warm off-white that softens the stark contrast of pure white |
| 1 | Card | `#ffffff` | Content cards and panels |
| 2 | Bone Surface | `#ecefec` | Navigation bar, accordion rows, muted interactive surfaces |
| 3 | Input | `#eeeeee` | Form fields, disabled states, empty tracks |

## Elevation

This system deliberately avoids shadows. Elevation is communicated through surface colour shifts (canvas `#f9faf9`, card `#ffffff`, bone `#ecefec`) and thin 1 to 2px borders in `#0f0f0f` or `#5a585a`. The flat, border-driven approach keeps the interface graphic and print-like, like stickers laid on paper.

## Imagery

The user's own meal photos in cards with a 1px border (see Meal Photos). Foods have small pictures by volunteers (see Pictures of Foods). No other stock photography and no people, except the plain outlines for body fat (see Goal) and the figure for exercises (see Exercise Figure). The visual language is sticker-bomb and collage: colourful paper-like pieces around one clean element on a white canvas. The aesthetic reads as a designer's moodboard: curated chaos around a single clean reveal.

## Icons

Icons are line-based with a 1 to 1.5px stroke, black unless they sit in the confetti palette. They come from the app's own icon font, `AppIcons`; `tools/icons/build.py` adds one. An icon helps to find a word again at a glance. It always stands beside that word, never in its place, except in a Round Button, and a screen reader hears only the word.

- **Nutrients.** Calories are a flame, protein a dumbbell, carbs an ear of grain, fat a drop and fibre a leaf. The same sign everywhere, and never for something else on the same page. Where the three stand in one line, as in the portion sheet, each icon sits on a 26px circle in its confetti colour with a 1px carbon border
- **Foods.** `foodSign` gives a food the sign of its kind: flatbread, bread, rice and grain, curry, meat, fish, egg, dairy, vegetable, fruit, nut, sweet, snack, fast food, hot drink, drink or fat. The kind is worked out from the English name (`FoodKind`). When that says nothing, the food gets the fork and knife. A picture of the food takes its place where there is one. The sign is only a help to the eye and never changes a number
- **Providers.** `vendorSign` gives the logo of an AI provider, a server stands for an own address and a phone for this phone. Logos are one colour, black, at the size of the other icons, and appear only where the provider is named. In lists each sits on a 42px white circle with a 1px carbon border (`VendorLogo`), and one in use carries a small check
- **Engine.** Every job of the AI has one sign: the camera, the speech bubble, the ticked list for decisions, the note for a summary, the microphone and the speaker. The circuit stands for the engine itself
- **Weight.** The scales stand before the weight in Trends, as they do where it is typed in. Charts carry no icons: their bars and lines are the picture
- **Not too many.** One icon in a row, before the words. No icon on running text, on headings of a section or on choices inside Segments and chips. With large text, and in narrow rows on a phone under 350px (`context.wide`), the icon goes before a word breaks

## Touch

The app also answers the hand. `Feel` has one pattern for each kind of action, made of short notes with their own pitch: a deep thud, a low tick, a click, a high tick, and two that slide up or down. The same action feels the same everywhere, so that it can be told apart without looking. Three rules make the patterns a family: **up is higher than down, good news rises, and what goes away falls.**

| Pattern | When | How it feels |
|---|---|---|
| `turn`, `press` | Another tab; the Log button | A faint high tick; a soft click |
| `lift` | The Log button was held, and its choices rise | A slide up |
| `select` | A chip, a switch, a day, a month, the next photo | One high tick |
| `step`, `end` | An amount goes up or down; it can go no further | High for more, low for less; one deep thud |
| `level` | A finger on a chart; a finger on another choice of the hold menu | Low and soft for a low day or choice, high and strong for a high one |
| `add`, `takeOut` | A food goes into the meal, or out before it is saved | A click; a low tick |
| `armed` | A swipe has gone far enough to delete | A firm click |
| `listen`, `heard` | The microphone starts; it stops | Low then high; high then low |
| `found` | The foods of a photo or of speech, a barcode, a nutrition table | Two quick high ticks |
| `success` | Something is saved | Low, then a full click |
| `gone`, `back` | Deleted; undone | A slide down; a slide up |
| `stop` | Something failed, or a field needs attention | A click and a low knock |
| `cheer` | The confetti falls | A patter of six light notes, one time |
| `land`, `open` | The opening: a dot lands; the lens opens | Three soft notes, each higher; a faint slide up |
| `spin` | One line of a time wheel passes the middle | A faint tick, always the same |
| `notch` | One line of a ruler passes the needle | A faint tick, deep at the low end of the scale and high at the top |
| `plop` | A dot of the onboarding lands, or is caught | One soft note, as deep as the fall was high |
| `pile` | One more food on the first plate | A click that gets stronger with each food |
| `rested` | The rest between two sets is over, when its signal is on | One deep note, then two full clicks |
| `arrive` | The goal appears at the end of the questions | A rise of three notes, then a full click |

- Plain navigation, scrolling and typing are silent. A touch without a meaning makes the others harder to read
- One pattern at a time, and never one that repeats while the app waits. A ruler and a wheel play at most one note every 40ms, so that a fast pull does not buzz
- The feedback only repeats what the page shows or says. Nothing is told by touch alone
- The phone's setting for touch feedback decides whether there is any. Android also leaves it out while the phone saves power
- Samsung phones get plain pulses in place of the notes, because the notes were not felt on a Galaxy S26. A pulse has no pitch, so a deep note is longer and a high one shorter. The softest is still strong enough to feel
- Any other phone whose motor does not know the notes uses its own feedback for the same kind of action, and leaves out the opening and the confetti

## Layout

A page has one message. It opens with the eyebrow, the display number or headline and what it means, stacked with generous breathing room. Groups below alternate between coloured cards and quiet rows. The main action stays at the bottom in reach of a thumb. The overall feel is spacious but compact in type: wide whitespace around dense, tightly set text.

## How it behaves

The look is loud, the behaviour is calm.

- **Today is today.** After midnight, or when the app comes back in the morning, every page moves to the new day by itself. An older day that was opened stays open
- **Few taps.** Logging a food eaten before takes two taps from any tab. Speaking, photo, search and scanning are two taps away. Holding Log makes both one movement. Holding the app icon on the home screen shows photo, speaking and scanning too. While the meal of this time of day is empty, one row offers "Same as yesterday" with its foods: one tap logs them, with undo. The button that copies the whole day before shows only when it would bring more. Never ask for something the app can work out, such as the meal of the day
- **Glance first.** Every screen answers its question within a second: a number, a filled shape, a short sentence. Details come after a tap
- **Undo, not "Are you sure?".** Adding and deleting happen at once and can be undone. A question appears only before something that cannot be undone
- **One thing at a time.** One main action per screen, one display headline, one sheet
- **Always an answer.** A control reacts to the finger within 100ms, waiting shows what is happening, and a problem says what to do next
- **Motion explains.** Things grow from where the finger was and go back there: 90ms for a press, 200ms for a change, 320ms for a move, 600ms for a number that counts. Only the opening and the dots of the onboarding take longer. Nothing moves when the phone asks for less motion. `Grow` moves what stands below a part that changes its height
- **Things fold.** What opens and closes in place unfolds and folds away with `Fold`: a spring without a bounce that starts and ends softly, 320ms for a line and up to 480ms for a tall card. The contents stay until the fold is closed, and fade on the way. A tap in the middle turns it round from where it is
- **Everyone.** Text contrast is at least 4.5 to 1, touch areas are at least 48px, text grows with the phone's setting, and every picture and chart has words for a screen reader. With large text things stand below each other, take a second line or drop their sign before a word gets smaller, and no word is cut

## Website

**Role:** One page that shows what CaloLens is and leads to the download. `site/`

The same style on more room: the page is one long sheet of paper with a few stickers on it. Colours, type, radii, borders, distances and icons are the ones above. Only this is different or new:

- **Sizes.** The phone is still the first size, from 320px, with 18px at the sides. The content is at most 1120px wide. From 900px on, cards and steps stand beside each other. 105px between sections, 80px on a phone
- **Headlines.** The first one grows with the page from 42px to 105px, section headlines from 35px to 84px. The line height is 0.9 from 900px on, and 1.0 below. The name at the foot goes up to 153px. Hindi has 1.25 and is a little smaller, so that no mark above or below is cut
- **One green pill in view.** Green is the download, at the top and at the end. In between, a small black pill in the top line does the same, and it is only there while no green one is
- **The example.** The first section plays the app's main idea: the words of a sentence appear beside the microphone, two foods land as stickers with their picture, and the calories count up. It says that it is an example. Eight languages take turns, starting with the one of the page, a chip chooses one, and a round button stops the movement. Its foods and numbers come from the app's own food table when the page is built. The space for every language is kept free from the start, so that nothing below it moves
- **The dots** fall in once above the first headline, as in the opening of the app, and then stay still
- **Pictures of the app** are drawn from its code, with a 1px carbon border and a 28px radius. They have no phone around them. On a phone the four steps show only the upper half of theirs. A row of them is pulled sideways, with two round buttons for a mouse
- **Sarvam AI** is named in words, never with its logo, never in a section headline, and never larger than the name CaloLens at the foot
- **Calm.** Sections do not fly in while scrolling. With "less motion" the example stands still in its finished state, and everything works without JavaScript, except for playing the example
- **Languages.** English and Hindi. The round button with the translate sign leads to the same place in the other one. Other scripts use the visitor's own fonts
- **Nothing from elsewhere.** No fonts, pictures, scripts or counters from another address, and no cookies

### Drawings in the documents

The README and the system design explain how CaloLens works with drawings in the same style. Their source is `docs/images/drawings.html`, and each picture is taken from it at twice its size.

- 1000px wide, one drawing per picture, on Paper White with a 2px black border, so that it also stands out on GitHub's dark page. No text below 22px, because a phone shows it at about a third of its size
- Colours say who does the work: yellow is you, blue is a provider in the cloud, white or bone is the phone. The engine is black
- Every model stands with its maker. Sarvam's logo is unchanged and black, stands only beside Sarvam's own models and its API, and is never larger than a headline. The table or text below repeats what the drawing says

## Quick Colour Reference

- Text (primary): `#000000`
- Text (muted): `#5a585a`
- Background (canvas): `#f9faf9`
- Background (card): `#ffffff`
- Background (row, navigation): `#ecefec`
- Background (input): `#eeeeee`
- Border: `#0f0f0f`
- Accent (confetti cards): `#fcea59`, `#ffd0e2`, `#a7cbf6`
- Log or save a meal: `#05c92f` with `#000000` text
- Every other main action: `#0f0f0f` with `#ffffff` text

## Example Components

1. **Black pill:** `#0f0f0f` background, `#ffffff` text, 35px radius, 18px vertical and 26px horizontal padding.
2. **Confetti accent card:** Cotton Pink (`#ffd0e2`) fill, 17.5px radius, 26px padding. Headline "On target 5 of 7 days" at 25px weight 500, line height 1.13, black. Tag "This week" at 11px weight 500 on a white pill with a 14px radius.
3. **Accordion row:** `#ecefec` fill, 17.5px radius, 26px vertical padding. "Breakfast" at 18px weight 500, black. On the right a circular plus: 1px `#0f0f0f` border, 24px, thin glyph.
4. **Navigation bar:** `#ecefec` background, 9px radius, 7px by 18px padding. Diary, Trends and Settings at 13px weight 500, each below its 21px icon, separated by 1px vertical dividers in `#0f0f0f`.
5. **Display number:** a flame and the eyebrow "kcal eaten today" at 18px weight 500, black, centred. Below it "615" in Space Grotesk 600 at 153px, line height 0.80, black.
