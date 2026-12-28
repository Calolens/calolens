# Goals, workouts and check-ins

How CaloLens works out its numbers, and which studies stand behind them. The approach is common in strength training and sports nutrition. We did not invent it, and it has not been checked by a doctor or dietitian for this app. The numbers are starting points for healthy adults, and every one of them can be changed.

The code is in `packages/food_core/lib/src/goals.dart`, `packages/food_core/lib/src/checkin.dart` and `packages/training_core/`.

## The daily goal

1. **Energy at rest:** the Mifflin-St Jeor equation [1]. It was within 10% of the measured value for 82% of 337 adults, and for 75% of those with obesity [2].
2. **Energy in a day:** energy at rest times a factor for daily life (1.2 to 1.9), plus 0.03 for each day of weight training a week. These factors are rough, so we take the lower part of the usual ranges.
3. **The aim:**

   | Aim | Change |
   | - | - |
   | Lose fat | 10 or 20% less. 25% only above 25% body fat for men and 35% for women |
   | Both, or keep the weight | None |
   | Build muscle | 5 to 10% more, by training experience up to 15%, or 25% for beginners |

   A small trial with trained people found that a larger surplus mostly added fat [3], so the gentlest choice comes first.
4. **Protein:** for people who lift, 1.2 to 1.6 g for each pound of lean mass (2.6 to 3.5 g per kg), more for lean people. For others 1.2 g for each kg of body weight, or 1.6 g while losing weight. Never more than 45% of the energy.
5. **Fat:** 22 to 32% of the energy, less for lean people. The macro editor warns outside of about 20 to 40%.
6. **Carbs:** the rest. The usual amount of fibre is 14 g for every 1,000 kcal.

**Where opinions differ.** The amount of protein for people who lift is high. A review of 49 trials found no more muscle above about 1.6 g per kg of body weight, with a margin from 1.0 to 2.2 [4]. A first look at people who diet and lift suggests that more may help them [5]. The Indian guidelines give 0.83 g per kg for healthy adults, see no gain above 1.6 g, and advise against high protein diets and powders [6]. The app says so and lets people choose less.

**Safety.** The calculator is for adults. It never suggests less than 1,200 kcal, or 1,500 for men. It warns before weight loss with a body mass index under 18.5 or with very little body fat. It asks people with kidney disease, diabetes, a pregnancy or a past eating disorder to see a doctor first.

**In the onboarding** the same calculator works from the same answers. It asks for age, sex, height, weight, body fat, daily movement, training and the aim, one at a time. "No answer" for sex uses the middle of both formulas. Someone who leaves out age, height or weight gets no goal, and nobody under 18 gets one.

## Body fat

- **Estimate:** from body mass index, age and sex [7]. It was made with Europeans. In a study in Singapore, an equation of this kind came out 2.7 to 5.6 points too low for Chinese, Malay and Indian adults [8].
- **Tape:** waist and neck, and hips for women, by the method of the US Navy [9].
- **A known number, or a choice from drawings.** The drawings are plain outlines and only a rough help.

## Training days

If someone switches it on, training days get more carbs and the other days a fifth less. The week keeps the same energy.

## Workouts

- **Sets for a muscle in a week:** a set counts fully for the main muscle and half for muscles that help. The range is 6 to 12 for people with under two years of training and 10 to 20 for others. More sets build more muscle, with less and less extra [10]. The exact ranges are a rule of thumb.
- **The next step:** first more repetitions, then a little more weight. Both work about equally well [11].
- **The best set:** the estimated weight for one repetition by the formula of Epley (1985), only up to 12 repetitions.
- **How an exercise is done** is shown by a figure that the app draws itself (`app/lib/features/workout/figure/`) and three or four short tips (`app/assets/exercises/`). Automatic tests check each movement: limbs keep their length, joints bend the right way, hands stay on what they hold and feet do not slide. No trainer has checked the drawings or the tips yet.
- **Rest between sets** counts down from 2 minutes, and a tap changes it to 1, 1.5 or 3. This is a middle value that we chose, not a rule from a study. It is the same for every exercise.
- **Energy used in a workout is not added to the food goal.** The daily goal already counts it.

## The check-in

Every two weeks, with at least 10 days logged in full and 4 weights in each week, the app compares the average weight of the two weeks with the food in the diary. One kilogram of body weight counts as about 7,700 kcal. That gives an estimate of the energy the body uses.

- If the goal works, or the waist got at least 1 cm smaller, it says so and changes nothing.
- If not, it suggests a step of 100 to 250 kcal. Protein stays, and the floor stays.
- If the goal was not met, it asks for that first.
- Nothing changes without a tap.

Two weeks are short. Water, forgotten meals and the menstrual cycle can move the result by several hundred kcal. This is why the steps are small and later check-ins correct earlier ones.

## What stays on the phone

Workouts, body fat, waist and other measures stay in the encrypted diary and in backups. They are not sent to any AI provider. Only the goal of the day goes with a request for a summary.

## Studies

1. Mifflin et al., 1990. [doi.org/10.1093/ajcn/51.2.241](https://doi.org/10.1093/ajcn/51.2.241)
2. Frankenfield, 2013. [doi.org/10.1016/j.clnu.2013.03.022](https://doi.org/10.1016/j.clnu.2013.03.022)
3. Helms et al., 2023. 17 people finished. [doi.org/10.1186/s40798-023-00651-y](https://doi.org/10.1186/s40798-023-00651-y)
4. Morton et al., 2018. [doi.org/10.1136/bjsports-2017-097608](https://doi.org/10.1136/bjsports-2017-097608)
5. Refalo et al., 2025. Exploratory. We read only the abstract. [doi.org/10.1519/SSC.0000000000000888](https://doi.org/10.1519/SSC.0000000000000888)
6. ICMR-National Institute of Nutrition, Dietary Guidelines for Indians, 2024. [nin.res.in](https://nin.res.in/dietaryguidelines/pdfjs/locale/DGI_2024.pdf)
7. Deurenberg, Weststrate and Seidell, 1991
8. Deurenberg-Yap et al., 2000. [doi.org/10.1038/sj.ijo.0801353](https://doi.org/10.1038/sj.ijo.0801353)
9. Hodgdon and Beckett, 1984, Naval Health Research Center
10. Pelland et al., 2026. [doi.org/10.1007/s40279-025-02344-w](https://doi.org/10.1007/s40279-025-02344-w)
11. Plotkin et al., 2022. 43 people. [doi.org/10.7717/peerj.14142](https://doi.org/10.7717/peerj.14142)

The guides in the app list the other studies about food, sleep, cardio and supplements.
