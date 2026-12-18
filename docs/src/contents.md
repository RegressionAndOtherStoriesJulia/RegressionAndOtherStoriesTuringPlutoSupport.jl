# Contents

`using RegressionAndOtherStoriesTuringPlutoSupport` loads:

* [RegressionAndOtherStories.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStories.jl)
  v2 (see its [Functions](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStories.jl/dev/functions/) page): the datasets (`ros_datadir`, `arm_datadir`), `jitter` and the general functions:
  `model_summary`, `summary_value`, `link`, `lppd`, `psisloo`, `waic`, `pk_qualify`,
  `compare_posteriors`, `getellipsepoints`,
  `notebook_layout`, `default_figure_resolution`, the Stan-style log mass functions
  (`binomial_logit_lpmf`, `poisson_log_lpmf`, `categorical_logit_lpmf`,
  `neg_binomial_2_log_lpmf`, `ordered_logistic_lpmf`), `logistic`, `log1pexp`, …, and,
  through package extensions, the plotting functions (with Makie) and the methods for
  CmdStan.jl results (with CmdStan).
* Turing.jl and MCMCChains' `Chains`, re-exported, and the packages the notebooks used through earlier versions (CategoricalArrays, Dates, DataStructures, NamedTupleTools, OrderedCollections, DelimitedFiles, Unicode).
* The Turing.jl code of this package:

  | Function | Does | Stan counterpart |
  |---|---|---|
  | `turing_sample(model; sampler, ndraws, nchains, rng, init)` | NUTS on a Turing `@model`, several chains | `stan(m, Sample(); data, init)` |
  | `turing_quap(model; init)` | quadratic approximation: posterior mode and covariance; `distr(q)`, `posterior_df(q; draws)` | `stan_glm(..., algorithm = "optimizing")`, CmdStan's `laplace` |
  | `posterior_df(chn)` | draws as a DataFrame with Stan-style column names (`mu`, `b.1`, `S.1.2`) | `posterior_df(fit)` |
  | `turing_summary(chn)`, `turing_summary(post)` | mean, sd, bulk ESS and R̂ per parameter element, of a chain or a table of draws | `fit_summary(fit)` |
  | `sampler_summary(chn)` | acceptance rate, tree depth, divergences | CmdStan's diagnostics |
  | `compare_with_stan(name, prog, data, post; method, params, kwargs...)` | (needs `using CmdStan`) compiles and runs the Stan program, compares with `post`; also returns the elapsed times (`turing_s`, `stan_s`, `stan_chains_s`, `stan_compile_s`) | |
  | `turing_elapsed(chn)`, `turing_elapsed(post)` | elapsed time of a Turing run | |
  | `ordered` | Bijectors' ordered-vector constraint | Stan's `ordered[n]` |

  Without CmdStan.jl, calling `compare_with_stan` gives a `MethodError` that says to load it.
