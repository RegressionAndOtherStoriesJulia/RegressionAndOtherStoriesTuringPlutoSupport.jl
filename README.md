# RegressionAndOtherStoriesTuringPlutoSupport.jl

[![CI](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesTuringPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesTuringPlutoSupport.jl/actions/workflows/CI.yml)

> **Status:** version 0.2.0, not yet registered. It builds on RegressionAndOtherStories.jl v2, which will be registered first.

The package the RegressionAndOtherStoriesTuringPluto.jl notebooks load. They work through
*Regression and Other Stories* (ROS) with Pluto, using
[Turing.jl](https://github.com/TuringLang/Turing.jl) for the models. The models are
translations of the Stan models in
[RegressionAndOtherStoriesCmdStanPluto.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPluto.jl);
Stan (through [CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) v7) remains available to
check a translation against the original: CmdStan.jl is a weak dependency, loaded only
when a notebook compares with Stan (`using CmdStan`).

The datasets and the general functions come from RegressionAndOtherStories.jl (and
through it StatisticalRethinking.jl); this package adds only the Turing.jl code.

## Installation

Until it is registered, the RegressionAndOtherStoriesTuringPluto notebooks use a clone in `~/.julia/dev`
next to that project, which finds it there through `[sources]`:

```
$ cd ~/.julia/dev
$ git clone https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesTuringPlutoSupport.jl.git RegressionAndOtherStoriesTuringPlutoSupport
```

This package needs Julia 1.11 or later. Running the Stan version of a model also needs
CmdStan.jl in the environment (`using CmdStan`) and a CmdStan installation (≥ 2.40); see the
CmdStan.jl README. The Turing.jl models need neither.

## Contents

`using RegressionAndOtherStoriesTuringPlutoSupport` loads:

* [RegressionAndOtherStories.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStories.jl)
  v2: the datasets (`ros_datadir`, `arm_datadir`) and `jitter`, and through it
  [StatisticalRethinking.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinking.jl)
  v6 with the general functions: `model_summary`, `summary_value`, `hpdi`, `PI`, `link`,
  `lppd`, `psisloo`, `waic`, `pk_qualify`, `compare_models`, `compare_posteriors`,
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

## Usage

A model is a Turing.jl `@model` function of the data. Constraints come from the
support of the priors: `sigma ~ Exponential(5)` keeps `sigma` positive. The election
regression of ROS chapter 7:

```julia
using CairoMakie
using RegressionAndOtherStoriesTuringPlutoSupport     # also loads Turing.jl

hibbs = CSV.read(ros_datadir("ElectionsEconomy", "hibbs.csv"), DataFrame)

@model function m7_1(growth, vote)
    a ~ Normal(50, 10)
    b ~ Normal(5, 5)
    sigma ~ Exponential(5)
    for i in eachindex(vote)
        vote[i] ~ Normal(a + b * growth[i], sigma)
    end
end

chn = turing_sample(m7_1(hibbs.growth, hibbs.vote))
turing_summary(chn)

post = posterior_df(chn)
hpdi(post.b)
trankplot(post, "b")
```

The same model with Stan, to check the translation:

```julia
using CmdStan     # loads the CmdStanExt extension

m7_1s = StanModel("m7_1", "
data { int N; vector[N] growth; vector[N] vote; }
parameters { real a; real b; real<lower=0> sigma; }
model {
    a ~ normal(50, 10);
    b ~ normal(5, 5);
    sigma ~ exponential(0.2);
    vote ~ normal(a + b * growth, sigma);
}")

fit = stan(m7_1s, Sample(); data = (N = nrow(hibbs), growth = hibbs.growth, vote = hibbs.vote))
compare_posteriors(post, posterior_df(fit))
```

A DAG:

```julia
using CausalInference

dag_6_1 = DAG("dag{ U [unobserved]; X -> Y; X <- U <- A -> C -> Y; U -> B <- C }")
adjustment_sets(dag_6_1, :X, :Y)      # [[:A], [:C]]
```

## Issues, comments and questions

Please file issues, comments and questions
[here](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesTuringPlutoSupport.jl/issues).
Pull requests are also welcome.
