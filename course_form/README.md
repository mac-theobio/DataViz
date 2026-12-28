ideas about how to make it possible to crosslist this course as a 700-level bio *and* 700-level stats course -- probably the only way that both grad biologists and statisticians would be interested.

Alternatively, could try running this as a pure 400/600 level stats course, which would definitely be worthwhile, but probably wouldn't attract any biology students. Also, if we wanted to have *both* courses on the books eventually (400/600 and 700) we would have to figure out how to avoid overlap (the easy way out would be to make them anti-requisites).

## two-track course

* we would want to design multiple 'tracks', with a larger fraction of flipped/hybrid content. Some of the topics that would be especially useful to stats students:

* more advanced graphical diagnostics (e.g. MCMC trace plots, rank trace plots à la Vehtari et al? Although a lot of stats students still might not know MCMC!)
* high-dimensional vis: comparison with multivariate stats (dimension-reduction and clustering) approaches. Machinery of t-SNE, UMAP, etc..
* spatial viz: fancier stuff like cartograms etc. (is there good theory behind this?) Cool stuff at https://emitanaka.org/slides/SARA2026 (doesn't include cartograms though)



## LLM-centric

* teach the concepts of `ggplot2` (layers, mappings, geoms) and the basics of reading the code, perhaps require a tiny bit of hand-coding at the beginning, but quickly shift to LLM-assisted approaches. Seems like a good use case since students ought to be able to judge whether the results are appropriate or can be adjusted. Also, include the principle of generating _code_ to (re)generate figures so that the workflow is deterministic and LLM-independent.


 high-dimensional visualization mostly seems to fall into two categories: (1) dimension reduction (PCA, PCoA, other
  ordination techniques, UMAP, t-SNE) and (2) approaches like parallel coordinates plots and (for high-dimensional sets of
  _categorical_ predictors) mosaic plots, treemaps, etc.. Particularly in the second case, I have had trouble finding examples
  where people use these graphical approaches to actually discover new insights into the data. Usually they seem to be more
  aimed at simply *illustrating* the data sets, and - at least in pedagogical material introducing them - there doesn't seem
  to be a lot of focus on what was actually discovered. Typically these approaches go along with more sophisticated
  high-dimensional multivariate statistical analyses (factor-analytic, discrete mixture models and other kinds of clustering
  analysis, etc.) which don't necessarily match the visualizations used. I am interested in examples where a researcher
  actually uses these tools to gain new insight. You can look at work by Dianne Cook or Michael Friendly online to start, but
  anything you can find would be useful.
