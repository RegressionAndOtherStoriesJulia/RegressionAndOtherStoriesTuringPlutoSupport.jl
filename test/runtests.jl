using RegressionAndOtherStoriesTuringPlutoSupport
using CmdStan
using Test

@testset "RegressionAndOtherStoriesTuringPlutoSupport" begin
    # The re-exported RegressionAndOtherStories.jl and StatisticalRethinking.jl, and both CmdStan extensions
    @test isdefined(@__MODULE__, :model_summary) && isdefined(@__MODULE__, :binomial_logit_lpmf)
    @test Base.get_extension(StatisticalRethinking, :CmdStanExt) !== nothing
    @test Base.get_extension(RegressionAndOtherStoriesTuringPlutoSupport, :CmdStanExt) !== nothing
    @test isfile(ros_datadir("ElectionsEconomy", "hibbs.csv"))
    include(joinpath(@__DIR__, "test_turing.jl"))
end
