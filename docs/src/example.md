# Example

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
model_summary(post, [:a, :b, :sigma])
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
