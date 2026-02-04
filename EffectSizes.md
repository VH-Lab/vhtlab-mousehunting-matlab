# Effect Sizes in Analysis

## Cumulative Histograms

When comparing two data samples, especially when visualizing them as cumulative histograms, it is often useful to quantify the "effect size" or the magnitude of difference between the two distributions.

The function `vlt.stats.probOfSuper` calculates the **Probability of Superiority**, also known as the Common Language Effect Size (CLES) or the Area Under the Receiver Operating Characteristic Curve (AUC).

This metric answers the question: **"What is the probability that a randomly selected value from group B is greater than a randomly selected value from group A?"**

### Usage

To calculate this probability, use the following syntax:

```matlab
P = vlt.stats.probOfSuper(A, B);
```

**Inputs:**
*   `A`: A numeric vector of data points for the first group (e.g., control).
*   `B`: A numeric vector of data points for the second group (e.g., experimental).

**Output:**
*   `P`: A scalar value between 0 and 1 representing the probability of superiority.
    *   `P = 0.5` implies the distributions are stochastically equal.
    *   `P > 0.5` implies values in `B` tend to be larger than in `A`.
    *   `P < 0.5` implies values in `B` tend to be smaller than in `A`.

### Example

Suppose you have two samples, `A` and `B`:

```matlab
A = [1, 2, 3];
B = [2, 3, 4];

p = vlt.stats.probOfSuper(A, B);
disp(p);
```

In this case, the function calculates the probability that an element from `B` is strictly greater than an element from `A` (plus half the probability of a tie).

## Low Pass Index without Xpro

The Cohen's D is -0.5303 and the Standardized Beta is -0.2565.

## Linear Mixed Effect Models

The function `vlt.stats.get_lme_effect_sizes` computes effect sizes for a Linear Mixed Effects model.

```
  get_lme_effect_sizes Computes effect sizes for a Linear Mixed Effects model.

    effectSizes = get_lme_effect_sizes(lme) takes a fitted LinearMixedModel
    object and returns a structure containing the raw Beta, Cohen's d
    approximation, and Standardized Beta for each fixed effect term.

    ERROR CONDITION:
    This function checks for interaction terms (e.g., 'A:B'). If any are
    present, it throws an error as requested, because simple main effect
    calculations are misleading in the presence of interactions.

    METHODS / FORMULAS:
    1. Cohen's d Approximation:
       Measures the shift in the response variable relative to the raw
       standard deviation of the data.

       Formula:  d = Beta / sigma_y

       Where:
         Beta    = The estimated fixed effect coefficient (Raw Estimate).
         sigma_y = The standard deviation of the response variable (y).

    2. Standardized Beta (Beta_std):
       Measures the change in the outcome (in standard deviations) for a
       1 standard deviation change in the predictor.

       Formula:  Beta_std = Beta * (sigma_x / sigma_y)

       Where:
         sigma_x = The standard deviation of the specific column in the
                   fixed effects design matrix corresponding to that term.
                   (For categorical variables, this is the SD of the 0/1
                   dummy vector).

    INPUT:
        lme - A fitted LinearMixedModel object (from fitlme).

    OUTPUT:
        effectSizes - A structure containing vectors for:
            .TermNames   (Cell array of coefficient names)
            .RawBeta     (The original estimates)
            .CohensD     (The approximated Cohen's d)
            .StdBeta     (The standardized coefficients)

    Example:
        lme = fitlme(tbl, 'ReactionTime ~ Drug + (1|Subject)');
        es = get_lme_effect_sizes(lme);
```

### Usage in `generateOPhysFigures.m`

The function is used within `generateOPhysFigures.m` to calculate effect sizes for all generated LME models:

```matlab
    if options.verbose
        disp('Performing Vision Analysis');
    end
    [lme, lme_] = bissenEtAl2026.plotVisionAnalysis(primaryTable);
    stats.VisionAnalysis.lme = lme;
    stats.VisionAnalysis.lme_ = lme_;
    stats.VisionAnalysis.effectSizes = computeEffectSizes(lme);
    stats.VisionAnalysis.effectSizes_ = computeEffectSizes(lme_);
```

The `computeEffectSizes` helper function recursively handles cell arrays of LME models.

### Accessing Effect Sizes

You can access the computed effect sizes from the returned `stats` structure. For example, to inspect the effect sizes for the first model in the `VisionAnalysis` results:

```matlab
>> stats.VisionAnalysis.effectSizes{1}{1}.TermNames

ans =

  2×1 cell array

    {'(Intercept)'           }
    {'condition_name_hunting'}

>> stats.VisionAnalysis.effectSizes{1}{1}.StdBeta

ans =

         0
   -0.2565


>> stats.VisionAnalysis.effectSizes{1}{1}.CohensD

ans =

    2.7452
   -0.5303
```

**Why choose the second element?**

In the output above, the `StdBeta` and `CohensD` vectors correspond to the terms listed in `TermNames`.
*   The first element corresponds to `(Intercept)`, which represents the baseline level. Its standardized effect size is typically 0 or not meaningful in this context.
*   The second element corresponds to `condition_name_hunting`, which is the predictor of interest (the experimental condition). Therefore, **-0.2565** is the Standardized Beta representing the effect of the "hunting" condition.
