using RegressionAndOtherStoriesTuringPlutoSupport, Documenter

# CmdStan.jl activates the CmdStan extension (compare_with_stan's method).
using CmdStan

makedocs(
    sitename = "RegressionAndOtherStoriesTuringPlutoSupport.jl",
    authors = "Rob Goedman and contributors.",
    modules = [RegressionAndOtherStoriesTuringPlutoSupport, Base.get_extension(RegressionAndOtherStoriesTuringPlutoSupport, :CmdStanExt)],
    checkdocs = :exports,
    repo = Remotes.GitHub("RegressionAndOtherStoriesJulia", "RegressionAndOtherStoriesTuringPlutoSupport.jl"),
    format = Documenter.HTML(prettyurls = haskey(ENV, "GITHUB_ACTIONS"), edit_link = "main"),
    pages = ["Home" => "index.md", "Contents" => "contents.md", "Example" => "example.md",
        "Functions" => "functions.md"],
)

deploydocs(
    repo = "github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesTuringPlutoSupport.jl.git",
    devbranch = "main",
    push_preview = true,
)
