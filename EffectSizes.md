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
