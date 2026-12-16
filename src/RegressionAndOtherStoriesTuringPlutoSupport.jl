"""
    RegressionAndOtherStoriesTuringPlutoSupport

The package the RegressionAndOtherStoriesTuringPluto notebooks load (Regression
and Other Stories, with the models of the RegressionAndOtherStoriesCmdStanPluto
notebooks translated to Turing.jl).

It re-exports RegressionAndOtherStories.jl (the datasets and the functions the
three notebook projects share) and Turing.jl, and adds the Turing code:
`turing_sample`, `posterior_df` of its results, `turing_summary`,
`sampler_summary` and `turing_quap` (the quadratic approximation, as rstanarm's
`algorithm = "optimizing"`).

Running the Stan version of a model next to its translation (`compare_with_stan`)
needs `using CmdStan`.
"""
module RegressionAndOtherStoriesTuringPlutoSupport

using Reexport

@reexport using RegressionAndOtherStories
@reexport using Turing
@reexport using MCMCChains: MCMCChains, Chains, replacenames
# Packages the notebooks have used from earlier versions of this package
@reexport using CategoricalArrays, DelimitedFiles, Unicode, OrderedCollections
@reexport using DataStructures, NamedTupleTools, Dates
using Turing: DynamicPPL
using Bijectors: ordered

import RegressionAndOtherStories: posterior_df, distr
using MCMCDiagnosticTools: ess_rhat
import ForwardDiff
import ReverseDiff

# compare_with_stan, implemented in the CmdStanExt extension
include("stan/stubs.jl")

# Translated models: sampling with Turing.jl and its results
include("turing/sampling.jl")
include("turing/quap.jl")

# A MethodError for compare_with_stan says to load CmdStan.jl.
function __init__()
    Base.Experimental.register_error_hint(MethodError) do io, exc, argtypes, kwargs
        exc.f === compare_with_stan || return
        Base.get_extension(@__MODULE__, :CmdStanExt) === nothing || return
        print(io, "\n$(nameof(exc.f)) needs CmdStan.jl: run `using CmdStan` first.")
    end
end

export
    turing_sample,
    turing_summary,
    sampler_summary,
    turing_elapsed,
    TuringQuap,
    turing_quap,
    compare_with_stan,
    ordered

end # module
