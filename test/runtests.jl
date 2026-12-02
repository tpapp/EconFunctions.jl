using EconFunctions, Test, LogExpFunctions

using JET
@testset "static analysis with JET.jl" begin
    JET.test_package(EconFunctions, target_modules=(EconFunctions,))
end

@testset "QA with Aqua" begin
    import Aqua
    Aqua.test_all(EconFunctions)
end

@testset "log logistic share" begin
    for _ in 1:10
        r = randn()
        s = log_logistic_share(r)
        @test s ≈ log(logistic(r))
        @test exp(s) + exp(log_logistic_share(-r)) ≈ 1
        @test inv_log_logistic_share(s) ≈ r
    end
end
