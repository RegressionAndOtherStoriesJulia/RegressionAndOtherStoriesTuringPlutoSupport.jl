using RegressionAndOtherStoriesTuringPlutoSupport
using CmdStan
using Test

@testset "RegressionAndOtherStoriesTuringPlutoSupport" begin
    include(joinpath(@__DIR__, "test_general.jl"))
    include(joinpath(@__DIR__, "test_comparison.jl"))
    include(joinpath(@__DIR__, "test_makie.jl"))
    include(joinpath(@__DIR__, "test_PC_and_FCI.jl"))
    include(joinpath(@__DIR__, "test_dag.jl"))
    include(joinpath(@__DIR__, "test_cmdstan.jl"))
    include(joinpath(@__DIR__, "test_turing.jl"))
end
