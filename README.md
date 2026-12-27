# Income Level Prediction Using R

By [Esad Kopru](https://www.ekopru.com/). Reuse only with credit: see [Credit and reuse](#credit-and-reuse).

A reproducible R comparison of a majority baseline, ridge logistic regression, a decision tree, a probability random forest, and a linear SVM on the [UCI Adult dataset](https://archive.ics.uci.edu/dataset/2/adult). Esad Kopru built the original project as an independent learning exercise. Version 2 revised its evaluation and added grouped cross-validation, probability diagnostics, conditional uncertainty, and traceable outputs. Version 3 repeats the version 2 design with tuning grids widened past every setting version 2 selected. Both versions are reported.

**Scope:** a historical, unweighted classification study. The official test file was already examined in versions 1 and 2, so version 3 evaluates a **reused benchmark test** for the third time, not a fresh independent confirmation. This is not a current-income estimator or deployed decision system.

## Version 2 results

The October 8, 2026 full run used 32,537 training and 16,255 reused-test records ([report](docs/evidence/v2-full-2026-10-08/report.md), [charts](docs/figures/labeled-evidence/README.md#version-2-october-8-2026)).

- On the reused test, the tree had the highest observed accuracy (86.42%) and balanced accuracy (77.92%); the forest, preferred by training cross-validation, had the highest ROC AUC (0.9090) and average precision (0.7933).
- The tree-minus-forest balanced-accuracy difference was only 0.043 percentage points. Its conditional 95% paired interval, -0.523 to 0.626 points, includes zero; it does not establish a clear balanced-accuracy advantage.
- **Conclusion:** the comparison exposes tradeoffs among classification, ranking, probability quality, and subgroup errors. It does not establish a universal winner or independent confirmation on a fresh population.

![Seven-metric performance scorecard](docs/figures/v2-results-summary/01_performance_scorecard.png)

## Version 3 results

The November 14, 2026 full run used the same records, folds, and seed ([report](docs/evidence/v3-full-2026-11-14/report.md), [charts](docs/figures/labeled-evidence/README.md#version-3-november-14-2026)). Recorded grid positions (plateau: a margin below 0.001 in mean fold balanced accuracy; labels are not significance tests):

- Ridge `lambda = 0.00001` (version 2: `0.0001`): interior, 5th of 6; plateau on both sides.
- Tree `cp = 0.0005` (unchanged): interior, 4th of 9; separated on both sides.
- Forest `mtry = floor(p / 3)` (unchanged): interior, 2nd of 5; separated on both sides.
- SVM `cost = 30` (version 2: `10`): grid edge, 4th of 4, not bracketed; plateau.

Tree and forest test results match version 2; ridge and SVM confusion counts each differ by a single false positive. Version 3 widened four grids at once, so differences cannot be attributed to one change, and neither version is preferred because of its test scores.

## Run the project

Use **R 4.6.1**. From the repository directory:

```sh
Rscript --vanilla scripts/install_dependencies.R
Rscript --vanilla tests/run_tests.R
Rscript --vanilla scripts/verify_evidence.R
Rscript --vanilla IncomeLevelPrediction.R --download --smoke --output results/v3-smoke
Rscript --vanilla IncomeLevelPrediction.R --download --output results/v3-full
```

The installer needs internet access and restores recorded packages into the ignored project-local `.R-library`. Smoke-run scores are not full-study evidence. [DETAILS.md](DETAILS.md#run-the-project) has the full instructions.

## Limits

- Intervals are **conditional on the fitted models and this reused test sample**: they exclude training and selection variability, prior test exposure, population shift, and unknown person-level dependence, and are not multiplicity-adjusted significance tests.
- Recorded sex and race remain predictors. Subgroup and profile checks do not certify fairness, establish causal discrimination, or identify repeated people.

## History and details

The [original script](archive/IncomeLevelPrediction_original.R) mixed cleaned and uncleaned row indices, trained some models on evaluation records, applied a probability-style threshold to log odds, and used class labels in a ROC calculation ([code review](docs/CODE_REVIEW.md)).

[DETAILS.md](DETAILS.md) keeps the complete previous write-up and links the protocols, evidence, and [validation record](docs/VALIDATION.md).

## Credit and reuse

© 2026 Esad Kopru. Reuse only with credit. You may quote, copy, share, or adapt any part of this work, including its code, text, figures, tables, reports, and the original presentation, only with this reference:

> Esad Kopru, *Income Level Prediction Using R*, 2026, https://github.com/efkopru/income-level-prediction

[LICENSE.md](LICENSE.md) has the full rules, and lists the material from others that needs its own credit.

The data keep their own credit:

Becker, B. and Kohavi, R. (1996). *Adult*. UCI Machine Learning Repository. [doi:10.24432/C5XW20](https://doi.org/10.24432/C5XW20). Data license: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

The historical labels, sampling, income threshold, and category definitions limit transfer to current populations. The data license does not license this project's code.
