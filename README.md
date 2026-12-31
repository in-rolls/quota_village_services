# Can the Female Sarpanch Deliver? Evidence from Maharashtra

[Sathe et al. (2013), Economic and Political Weekly](https://www.jstor.org/stable/23391421) · [Exhibit ledger](reproduction/exhibits.csv) · [Original source](https://www.jstor.org/stable/23391421)

**Do service and participation comparisons differ between election cohorts?** The participation gap in Table 5 is +6.10 points in the 2005 cohort and −3.73 in 2007. The comparison spans different villages surveyed in 2008. The village-level data needed for direct inference remain unavailable.

**Coverage.** 6 numbered tables mapped. Selected cells from 2 tables are transcribed. Zero original models rerun. No author code or survey deposit located. This is a local assessment of the available materials. No native run is certified.

The [companion analysis](https://github.com/in-rolls/quota_empowerment) uses the same Sangli survey. Count the village sample once.

## Findings

[PR 1](https://github.com/in-rolls/quota_village_services/pull/1) records the baseline. Each check starts from that comparison. The ranking prioritizes consequences for the main claim, then secondary outcomes and reporting details. Unresolved explanations are listed separately.

| Rank | Finding and evidence | Implication |
|---|---|---|
| 1 | [Correlation within villages](https://github.com/in-rolls/quota_village_services/issues/2) · [PR 3](https://github.com/in-rolls/quota_village_services/pull/3) · [Files](https://github.com/in-rolls/quota_village_services/tree/f001_clustering/findings/f001_clustering) | A hypothetical intravillage correlation of .0211 moves the overall participation p-value to .05. The 2005 cohort requires a much larger correlation. |
| 2 | [Participation across cohorts](https://github.com/in-rolls/quota_village_services/issues/4) · [PR 5](https://github.com/in-rolls/quota_village_services/pull/5) · [Files](https://github.com/in-rolls/quota_village_services/tree/f002_labels/findings/f002_labels) | The male-led cohort difference gives z = 5.32 under the paper’s method. Its journal significance label disagrees with the discussion paper. |

## Reproduce

Run `./reproduction/run.sh` with shasum and R to check the [transcribed cells](reproduction/published/) and rebuild the inventory. No microdata required. Each later check gives its own command.

Use the [recorded environment](reproduction/environment/versions.txt) and run commands from the repository root. [Coverage and tolerances](reproduction/README.md) · [Earlier review](https://github.com/in-rolls/quota_spending_review/tree/8317c790dac1be69b4662f7d05229618585f4b0d). The tag `upstream_v1` identifies the archive or intake manifest.
