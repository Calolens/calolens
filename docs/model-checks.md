# Model checks

Small checks done in December 2026 to choose default models and to see whether Quick match is worth its download. They are not a benchmark. The samples are small, the tasks were written by the developers, and no portion or calorie accuracy was measured. Run your own checks before you rely on them.

## Text and summaries: Gemma 4 instead of Sarvam 105B

The [system design](system-design.md) planned Sarvam 105B for text and summaries. Both models were called through the Sarvam API with the same prompts and a fixed JSON reply format.

| Check | Gemma 4 (`gemma4`) | Sarvam 105B (`sarvam-105b`) |
| - | - | - |
| Summary keeps the given numbers, adds none, and is in the right language: 2 meals in 11 languages | 22 of 22 | 8 of 22 |
| Foods named correctly in typed text: 12 messages in English, Hindi, Malayalam, Tamil and mixes | 11 of 12 | 11 of 12 |

The common failures of Sarvam 105B on summaries were a reply in another language, a goal that was not in the facts, and an empty sentence. On text both missed the same message, and that miss was partly a too strict check. Sarvam 105B sometimes added details such as "with sugar" that the person did not say.

So `gemma4` is the default for photos, text and summaries. Anyone can change the model of each job on the Engine page. The app also checks each summary in code and shows a fixed sentence instead if a number or the script is wrong.

## Gemma 4 and the cheaper models

The "Lowest price" setup uses GLM 5.3 Flash (`glm5.3-flash`) when the only key is from Sarvam. Both models were called through the Sarvam API with the app's own prompt on 26 December 2026, with 30 photos of 15 dishes from the dataset named below.

| Check | Gemma 4 (`gemma4`) | GLM 5.3 Flash (`glm5.3-flash`) |
| - | - | - |
| Calls that gave a usable answer | 30 of 30 | 30 of 30 |
| Main dish named as in the dataset, or close to it | 29 of 30 | 27 of 30 |

GLM 5.3 Flash took a kathi roll for a wrap with strawberries and a kofta for an egg curry. Both called one photo of kofta "meatballs in tomato sauce". Amounts were not checked. Gemma 4 stays the default.

We also gave three models 8 typed meals and asked each for 6 summaries (Hindi, Malayalam and Tamil):

| Check | Gemma 4 | GLM 5.3 Flash | Sarvam 105B Conversations |
| - | - | - | - |
| Typed meals with every food and amount right | 8 of 8 | 8 of 8 | 5 of 8 |
| Summaries with the right foods and numbers | 6 of 6 | 5 of 6 | 6 of 6 |

GLM 5.3 Flash called dal tadka something else in one Malayalam summary, and misspelled a word in another. Sarvam 105B Conversations joined foods ("puttu kadala") and lost "half plate". So with only a Sarvam key, "Lowest price" reads meals with GLM 5.3 Flash and writes the summary with Sarvam 105B Conversations. These are small samples, read by us and not by native speakers.

Photos were not compared between companies: OpenAI, Google and Anthropic models have not been called with a real key.

## Ounces, pounds and kilos

From 0.12.0 the prompt for typed and spoken meals tells the model to keep the unit the person used, and code converts it. On 28 December 2026 we sent 8 meals to Gemma 4 through the Sarvam API, 3 times each. Six had such a unit, for example "6 oz grilled chicken and 1 cup rice", "half a pound of paneer and two rotis", "aaj maine aadha kilo tarbooz khaya" and one in Hindi script. Two had only the usual measures. All 24 answers had every food and amount right.

## Quick match

Quick match compares a photo with 113 foods and 12 things that are not food, using SigLIP 2 (ViT-B/16, 224 pixels). Checked with `tools/quick_match/evaluate.py` on 72 photos, 8 for each of 9 dishes, from the CC0 dataset [bharat-raghunathan/indian-foods-dataset](https://huggingface.co/datasets/bharat-raghunathan/indian-foods-dataset):

| | Right dish first | Right dish in the five suggestions |
| - | - | - |
| 72 photos | 69 | 72 |

These are clear web photos of one dish each. Expect worse results with thalis, home cooking, poor light and dishes outside the list. That is why the user always picks from the suggestions and sets the amount.

## Nutrition tables

The Scan page reads tables with PP-OCRv6 tiny and our own code. We measured the six main values (energy, protein, carbohydrate, fat, sugar and saturated fat; fibre and sodium were not counted) on photos of products sold in India from [Open Food Facts](https://world.openfoodfacts.org), and compared them with what is printed. The code and the model were the same as in the app, run on a computer on 28 December 2026.

| Photos | Values | Right | Missing | Wrong, marked | Wrong, not marked |
| - | - | - | - | - | - |
| 45 labels never used before, first try | 262 | 89.3% | 8 | 14 | 6 (2.3%) |
| The same 45 after we fixed what they showed | 262 | 93.5% | 4 | 8 | 5 (1.9%) |
| 85 labels used while writing the code | 499 | 84.0% | 35 | 43 | 2 (0.4%) |
| 58 labels made to look like camera pictures, three pictures of each | 337 | 89.6% | 15 | 20 | 0 |

The first row is the fair one. The others were seen while the code was written, so they say less about new packets. We left out photos whose table was cut off or too blurred to read by eye. The printed values were read from the photos once and not checked by a second person. Real phones, shiny foil, curved packets and bad light were not measured, and neither was the speed on a phone.

Version 0.11.1 reads short lines with a half-width copy of the same reader, and gives a second look only to the lines of the table that need one. On 144 label photos, shrunk to the size of a camera picture and read once each, this took 34% less time on a computer (273 instead of 414 seconds in all, on one thread each). It read 598 of 841 values correctly instead of 596, and 62 instead of 65 were wrong without a mark. These counts are lower than those in the table, because the pictures were smaller and the values to compare with came from Open Food Facts unchecked. They only compare the two versions.

With "Read with Sarvam AI", Gemma 4 (`gemma4`) copied 259 of the 262 values of the 45 labels correctly. It gives no sign for the three it misread, so its numbers go through the same checks and the same form.

## Meal camera

**Is the plate cut off?** The camera should have told people to move back when the plate does not fit. We tried EfficientDet-Lite0 (4.4 MB, Apache-2.0), which knows bowls and some foods but no plate, on 212 pictures sorted by eye. The hint would have come when the largest food touches an edge.

| Pictures | Wanted | Result |
|---|---|---|
| 50 web photos with the whole dish | No hint | 10 wrong hints |
| 50 photos of plates from above, from Nutrition5k | No hint | 4 wrong hints |
| 62 web photos with a cut dish | Hint | 26 noticed |
| The same 50 plates, cropped | Hint | 26 noticed |

A wrong hint on 14 of 100 whole plates, and only half of the cut ones noticed: that would confuse more than it helps. So version 0.16.0 has no such model, and the camera only says "Fit the whole plate in".

**Do the note buttons change anything?** We sent three photos to Sarvam (Prism) with each button and without one, on 2026-12-29. The foods found stayed the same every time. With "Little oil", five of the six dishes went from the usual amount of oil to "a little"; a naan stayed at the usual amount. "No sugar" raised milk tea without sugar from 51% to 85%, in a question without a photo. "Home-made" and "Restaurant" changed no answer. A small check, not a measurement of accuracy.

**When does the microphone stop?** We mixed six spoken meals in five languages, made with Sarvam's voice Bulbul v3, with four kinds of made-up noise on a computer, loud and quiet, 24 mixes for each. In a quiet room and beside a fan the app stopped 1.5 to 1.8 seconds after the last word, with clattering dishes after 1.5 to 3.5 seconds, and never in the middle of a meal. While somebody else talked nearby, it stopped by itself in only 1 of 24, and the others waited for "Done". Real voices, kitchens and phones are not tested.

## What a meal costs

On 29 December 2026 we sent 16 example meals through the app's own steps to the real Sarvam API, once each, with the default models. The token counts come from Sarvam's answers, the prices from its [price page](https://docs.sarvam.ai/api-reference-docs/pricing) of the same day, before GST. Eight meals were sentences in English, Hindi (once in Latin letters), Tamil, Malayalam and Bengali. Eight were photos of the dataset named above, enlarged to 1024 x 768 pixels, the size that the app sends.

| Step | Sentence, average | Photo, average |
| - | - | - |
| Name the foods (Gemma 4) | Rs 0.040 | Rs 0.047 |
| Decide (Prism, or Clef for a photo) | Rs 0.003 | Rs 0.044 |
| Write the summary (Gemma 4) | Rs 0.015 | Rs 0.015 |
| **Together** | **Rs 0.057** (0.046 to 0.069) | **Rs 0.105** (0.078 to 0.148) |
| Hear 10 seconds of speech (Saaras v4), worked out | Rs 0.082 | |
| Read 160 characters aloud (Bulbul v4 Flash), worked out | Rs 0.32 | Rs 0.32 |

- Four meals had a food that is not in the table. The app asks for it before it saves, so our run stopped there. For these the average cost of a summary was used.
- Naming costs more when there are more foods, and the same sentence did not always give the same number of tokens: 257 and 366 for one breakfast.
- Sarvam charges less for a repeated beginning of a prompt. We did not count that, so the real cost can be a little lower.
- This is a small sample. AI activity in Settings shows an estimate for each request, and the Sarvam account shows the real cost.
