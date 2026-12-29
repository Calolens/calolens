# Threat model

What CaloLens protects, from whom, and what it does not cover. It adds detail to section 11 of the [system design](system-design.md).

## What matters

| Item | Where it is |
| - | - |
| Diary, weight, goals with the age, height and sex behind them, custom foods | SQLite database encrypted with SQLite3 Multiple Ciphers, in the app's private storage |
| Database key | Random 256-bit key in the platform's secure storage (Android Keystore) |
| AI provider keys | Secure storage only. Never in the database, logs or backup |
| Meal photos | In memory while you review. The temporary copy of the camera, the photo picker or another app that shared the photo is deleted as soon as it is read. Photos of saved meals are kept in private storage, unencrypted, so that you can look back at them. You can switch that off, delete one or delete all. They go into a backup file only when you add them |
| Photos of foods | Downloaded ones in private storage, unencrypted. The large ones show which foods somebody opened, unless all of them were downloaded. Pictures a person chose for a food are in the encrypted database and in the backup |
| The live picture of the camera | Only in memory, for the picture on the screen and its brightness. Never stored or sent. The camera closes when the app is not in front |
| Motion of the phone | Read only while the meal camera is open, to see how the phone is held. Never stored or sent |
| Voice recordings | A temporary file, deleted after sending. Without a voice it is deleted unsent |
| Backup file | Wherever you save it. Encrypted with your passphrase, unless you switch the lock off. The app's own copy is deleted once it is saved, or at the next start |

## Threats and answers

| Threat | Answer |
| - | - |
| Someone reads the app's files from a lost phone or a disk image | The database is encrypted. The app checks at start that the cipher is active and refuses to run without it. The phone's own lock and encryption matter most |
| A cloud backup or phone transfer copies the diary | Android backup and device transfer are off |
| Someone gets an open backup file | Nothing protects it: it is a normal ZIP with the diary and, if added, the photos. The lock is on at first, and the page says before and after saving that anyone who has an open file can read it |
| Someone gets a locked backup file | AES-256-GCM with a key from Argon2id (19 MiB, 2 passes). A weak passphrase can still be guessed, so the app asks for at least 10 characters |
| A changed or hostile backup file | A locked file is authenticated block by block, and its settings are limited before use. An open file can come from anyone, so only the expected names are read, sizes are limited, and a photo has to be a JPEG. No name from the file becomes a path. The restore is one database transaction. A diary in use keeps its own settings |
| Someone listens on the network | HTTPS only. Cleartext traffic is off, and custom provider addresses must use HTTPS |
| Photo metadata gives away a place | Every photo is decoded and written again from its pixels before it is sent, so no metadata is left |
| An AI provider gets more than the user expects | Consent per provider with a list of what is sent. No automatic switch to another provider. Privacy screen with every call. When several providers share the jobs, the Engine page shows which job goes to whom, and a provider only gets what its jobs need |
| The website learns who visits it | It sets no cookies, counts nobody and loads nothing from another address. GitHub hosts it and sees the internet address of a visitor. The app never opens it by itself |
| Somebody steals the key that publishes the website | It is a secret of this repository and can write only to `calolens.github.io`, not to the app or its releases. Pull requests from forks do not get it. Removing the deploy key there stops it at once |
| A host of food photos learns what somebody eats | The small versions of all pictures come in one file, and names of foods are never sent. The large one of a food that somebody opens is loaded by its own address, which the host (jsDelivr or GitHub) sees. That is off while no AI provider is set up, and "Keep all pictures on this phone" avoids it. One switch turns all downloads off |
| Open Food Facts learns what somebody eats | It gets a barcode, or a word after a tap on the search button. Nothing is sent while typing. One switch turns both off |
| A changed or hostile photo file | It comes over HTTPS from this repository, has a size limit and a checksum, and only JPEG, PNG and WebP are shown. Credits can only open Wikimedia Commons. Someone who controls the repository could still change the photos |
| The microphone or the camera runs without being noticed | They start only on the page that somebody opened for it: Say or type, Photo, Scan. The page shows it, and both stop when the app goes to the back. Other apps cannot open these pages. With a screen reader nothing starts by itself |
| A photo goes out that nobody wanted to send | It stands still for 3 seconds with the name of the provider below and a cross that takes it back. Nothing is sent before the consent for that provider |
| Another app shares a harmful file | Only one picture, only through the phone's own sharing, never an address of a file or of CaloLens itself. It has a size limit, is decoded to pixels like every photo, and only shows the photo page |
| Text in a photo or a note gives the AI instructions | The model can only fill a fixed JSON format, which the code checks. It has no tools, and it never supplies nutrients for foods found in the database |
| A nutrition table is misread, or its text gives the AI instructions | Numbers are only filled into a form beside the photo, the doubtful ones are marked, and the user saves them. A provider reads a table only after a tap and can only fill a fixed JSON format, which the same checks go through |
| A model invents numbers | Code calculates the nutrients. AI estimates for unknown foods are checked against their protein, carbohydrate and fat, labelled, and need the user's approval |
| The Quick match download is replaced | Fixed revision and SHA-256 check before the file is used |
| Someone reads a reminder on the locked phone | It names the meal, the workout or the task, never a food, an amount or a weight. All reminders are off until someone switches them on. The phone's own setting can hide the text too |
| A signing key or API key is committed | Keys are kept outside the repository and `.gitignore` covers the usual file names |

## Permissions for reminders

| Permission | Why | When it is asked |
| - | - | - |
| Notifications | To show a reminder | With the first switch on the Notifications page or in the onboarding (Android 13 and later) |
| Alarms & reminders | The end of a rest at the exact second with the screen off. Once allowed, the other reminders come on time too | Only with the switch for the rest (Android 14 and later) |
| Start after a restart | Android forgets planned reminders when the phone restarts | Android does not ask |

Reminders need no internet, and nothing about them leaves the phone.

## Not covered

- A phone that is rooted, infected or unlocked in someone else's hands. The app has no lock of its own yet.
- What an AI provider does with data after it receives it. Read its terms. Google may use what is sent with a free key to improve its products, and people may read it.
- Screenshots and the recent apps view.
- Certificate pinning. The app trusts the certificates that the phone trusts.
