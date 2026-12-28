# RegressionAndOtherStoriesTuringPlutoSupport.jl: versions

## Version 0.2.0

1. Breaking: uses RegressionAndOtherStories.jl v3, which no longer has `arm_datadir` and the datasets of Gelman and Hill's ARM book. They are in [ARMModeling.jl](https://github.com/ARMModelingJulia/ARMModeling.jl). The code of this package is unchanged.

## Version 0.1.1

1. Documentation: a [docs site](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesTuringPlutoSupport.jl/stable/) with the contents, an example and the functions; the README is a summary.
2. The `compare_with_stan` docstring links to `compare_posteriors` in the RegressionAndOtherStories.jl documentation. The code is unchanged.

## Version 0.1.0

1. First registered version. The package the RegressionAndOtherStoriesTuringPluto notebooks load: the Turing.jl code
   for the translated models, `compare_with_stan` (with CmdStan.jl loaded) and the
   re-exported RegressionAndOtherStories.jl v2, which holds the datasets and the
   general functions.
