# Can the Female Sarpanch Deliver? Evidence from Maharashtra

[Sathe et al. (2013), Economic and Political Weekly](https://www.jstor.org/stable/23391421) · [Exhibit ledger](reproduction/exhibits.csv) · [Original source](https://www.jstor.org/stable/23391421)

**Does the participation comparison hold across election cohorts?** The sign changes between the two groups of villages surveyed in 2008. Twenty respondents shared each village leader.

| Election cohort | Participation under female minus male leaders | Reported-data test p | Illustrative p with correlation .05 |
|---|---:|---:|---:|
| 2005 | +6.10 | .00010 | .005 |
| 2007 | −3.73 | .024 | .106 |
| Pooled | +3.03 | .020 | .097 |

The last column assumes a correlation of .05 between respondents in the same village. The published summaries cannot establish that correlation. [Sensitivity calculations and sample counts](findings/f001_clustering/README.md).

**Coverage.** 6 numbered tables mapped. Selected cells from 2 tables are transcribed. Zero original models rerun. No author code or survey deposit located. This is a local assessment of the available materials. No native run is certified.

The [companion analysis](https://github.com/in-rolls/quota_empowerment) uses the same Sangli survey. Count the village sample once.

## Findings

[PR 1](https://github.com/in-rolls/quota_village_services/pull/1) records the baseline. Each check starts from that comparison. The ranking prioritizes consequences for the main claim, then secondary outcomes and reporting details. Unresolved explanations are listed separately.

| Rank | Finding and evidence | Implication |
|---|---|---|
| 1 | [Correlation within villages](https://github.com/in-rolls/quota_village_services/issues/2) · [PR 3](https://github.com/in-rolls/quota_village_services/pull/3) · [Files](findings/f001_clustering/README.md) | A hypothetical intravillage correlation of .0211 moves the overall participation p-value to .05. The 2005 cohort requires a much larger correlation. |
| 2 | [Participation across cohorts](https://github.com/in-rolls/quota_village_services/issues/4) · [PR 5](https://github.com/in-rolls/quota_village_services/pull/5) · [Files](findings/f002_labels/README.md) | The male-led cohort difference gives z = 5.32 under the paper’s method. Its journal significance label disagrees with the discussion paper. |

## Reproduce

Run `./reproduction/run.sh` with shasum and R to check the [transcribed cells](reproduction/published/) and rebuild the inventory. No microdata required. Each finding also gives its own command.

Use the [recorded environment](reproduction/environment/versions.txt) and run commands from the repository root. [Coverage and tolerances](reproduction/README.md) · [Earlier review](https://github.com/in-rolls/quota_spending_review/tree/8317c790dac1be69b4662f7d05229618585f4b0d). The tag `upstream_v1` identifies the archive or intake manifest.

Install R with testthat. After the baseline above succeeds, run every finding from the repository root. The loop stops at the first failed check.

```sh
for script in findings/*/check.R; do
  Rscript --vanilla "$script" || exit 1
done
```

### Bound village influence using the reported standard deviations

[The 2005 participation gap and 2007 services gap retain their signs under every single village deletion consistent with the printed moments.](findings/f003_bounds/README.md) · [Issue 7](https://github.com/in-rolls/quota_village_services/issues/7)
