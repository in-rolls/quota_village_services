# Which comparisons survive any single village deletion?

The 2005 participation gap and 2007 services gap retain their signs under every single village deletion consistent with the printed moments.

For each group with n respondents, assume 20 per village, equal weights and sample standard deviation s. If deleting one village moves the mean by d, the omitted mean must differ from the original by (n − 20)d/20 in the other direction. The two groups alone then account for n(n − 20)d²/20 of the total squared deviations. This cannot exceed (n − 1)s². Use the larger group bound, allow .005 rounding per mean and standard deviation, and omit one village from one side.

The 2005 participation difference stays above +0.86 points before rounding. The 2007 services difference stays below −0.58. Pooled participation has an outer range of −1.39 to +7.45 around +3.03. A range covering zero leaves the sign unresolved. Score limits and actual village totals may narrow it. These are arithmetic bounds on the raw differences, separate from sampling uncertainty.

Run `Rscript --vanilla findings/f003_bounds/check.R`. [Results](results/bounds.csv) include all six comparisons.

[Issue 7](https://github.com/in-rolls/quota_village_services/issues/7)
