```@meta
CurrentModule = RegressionAndOtherStoriesTuringPlutoSupport
```

# Functions

The functions this package adds; everything RegressionAndOtherStories.jl exports is documented on its
[Functions](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStories.jl/dev/functions/) page.

```@docs
RegressionAndOtherStoriesTuringPlutoSupport
```

## Sampling and quadratic approximation

```@docs
turing_sample
turing_quap
TuringQuap
```

## Results

```@docs
posterior_df(::Chains)
posterior_df(::TuringQuap)
distr(::TuringQuap)
turing_summary
sampler_summary
turing_elapsed
```

## Comparing with Stan

```@docs
compare_with_stan
```
