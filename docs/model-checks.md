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
