using PlotlyBase
import Plots

@testset "Plots extension" begin
    pl = Plots.plot(1:3, [1, 4, 9], label = "squares")
    backend = Plots.backend()

    p = Stipple.render(pl)
    @test p isa PlotlyBase.Plot
    @test length(p.data) == 1
    @test p.data[1][:y] == [1, 4, 9]
    @test p.data[1][:name] == "squares"
    @test !haskey(p.layout.fields, :width) && !haskey(p.layout.fields, :height)
    @test p.layout[:margin] == Dict(:l => 50, :b => 50, :r => 50, :t => 60)
    @test Plots.backend() == backend

    @test Stipple.render(pl).data[1][:y] == [1, 4, 9]
end
