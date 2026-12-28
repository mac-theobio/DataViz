---
title: "Does high-dimensional visualization lead to new insights?"
date: 2026-12-28
bibliography: ./vis.bib
csl: harvard-cite-them-right.csl
link-citations: true
---

## Question

Beyond dimension reduction (PCA, ordination, t-SNE, UMAP), are there examples where
parallel coordinates, mosaic plots, treemaps, tours, etc. led researchers to a new
finding, rather than just illustrating a data set?

**Short answer:** a targeted (not systematic) search found only a few solid cases, and
none among those checked for mosaic plots or treemaps.

## Best examples

### Diabetes subtypes: rotating 3-D views [@reavenAttempt1979]

- 145 non-obese adults; sets of three variables (out of six) rotated in PRIM-9.
- Glucose area, insulin area and insulin resistance (SSPG) looked like "a boomerang
  with two wings and a fat middle": unlikely to be one population.
- Wings = chemical and overt diabetes; authors conclude that most people with chemical
  diabetes are unlikely to progress to overt diabetes.
- Caveats:
    - A "horse shoe" relationship between glucose and insulin was already known to the
      authors from two variables (1968).
    - Both wings show in the 2-D glucose--insulin plot; the glucose--SSPG plot looks
      like a continuum.
    - Cluster analysis had the number of groups fixed at three, with starting values
      from an earlier study; 20 subjects moved relative to the clinical classification.
    - Cannot tell whether normal and chemical subjects are one group or two;
      cross-sectional data.

### VLSI chip yield: parallel coordinates [@inselbergMultidimensional1997]

- 473 batches, 16 variables (yield, quality, 10 defect types, 4 physical parameters).
- Production experts believed defects limited yield, so the goal was zero defects.
- The 9 batches with none of 9 of the 10 defect types (ignoring type X3) all had poor
  yields, and mostly low quality.
- The highest-yield batches had small but non-zero amounts of defect types X3 and X6.
- High yield and quality also went with the lower cluster of one physical parameter
  (X15).
- Author says the data set was well studied and his findings "differed markedly" from
  those of other process-control methods.
- Caveats: small subsets of observational data; no experimental follow-up reported;
  anonymized variables; written by the developer of the method.

### Radcliffe Wave: linked views [@alvesGalacticscale2020]

- Nearby star-forming clouds form a narrow, 2.7 kpc undulating structure, disputing the
  Gould Belt ring model.
- `glue` was used to "explore, visualize, and understand" the structure; a damped
  sinusoid with explicit outliers was then fitted.
- Mostly 3-D spatial data, so only marginally high-dimensional.

## Weaker but relevant

- **Tours for physics model fits** [@cookDynamical2018]: 56-dimensional space; shows
  groupings, outliers and the influence of individual measurements. Understanding of a
  model more than a new physical result.
- **Controlled evaluation** of microarray tools, several with parallel coordinates
  [@saraiyaInsightbased2005]: only a few insights led to new biological hypotheses.
- **Mosaic plots** (Berkeley admissions, Titanic) [@friendlyVisualizing2000]: show
  clearly where a loglinear model fails, but the Berkeley paradox was already known
  from tabulation.

## Matching plots to models

- @wickhamVisualizing2015: plot the model in data space, look at collections of models,
  and watch the fitting process.
- @gamageQuollr2025 (`quollr`): put a 2-D UMAP/t-SNE layout back into the
  high-dimensional space to see where it distorts.

## Teaching idea

- Data: `heplots::Diabetes` or `mclust::diabetes`
  ([`heplots` documentation](https://github.com/friendly/heplots/blob/master/man/Diabetes.Rd)).
- Hide the group labels; explore the three variables with a tour (`tourr`); decide how
  many groups there are.
- Check each 2-D view, then fit a mixture model that chooses the number of clusters: do
  the picture and the model tell the same story?
- Compare with Fig. 1 of @reavenAttempt1979 (artist's rendition of the PRIM-9 view).
- Inselberg's example works for "exploration produces a hypothesis that still needs
  testing".

## Interpretation (speculative)

Discoveries may be under-reported because papers present the confirmatory model and
drop the exploratory plot that prompted it. No evidence collected for this.

## Not yet searched thoroughly

- Cook and Swayne's GGobi book
- astronomy applications of `glue`
- engineering design studies
- treemap case studies

## How well each source was checked

- Read (text, at least the relevant parts): Reaven & Miller, Inselberg, Alves et al.
  (arXiv version), Saraiya et al.
- Based on search summaries or abstracts: Cook et al., Friendly, Wickham et al.,
  Gamage et al.
- PDFs are in `../papers/` (git-ignored).

## References

::: {#refs}
:::
