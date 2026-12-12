function create_example_dataframe()
    xs = [1.0, 2.0, 3.0, 4.0]
    ys = [10.0, 20.0, 30.0, 40.0]
    groups = [1, 2, 1, 2]
    labels = ["A", "C", "B", "D"]
    return DataFrame(X = xs, Y = ys, Group = groups, Label = labels)
end

@testset "Scatter Plots" begin
    @testset "Multiple Groups without Tooltips" begin
        df = create_example_dataframe()
        pd = plotdata(df, :X, :Y; groupfeature = :Group)
        @test length(pd) == 2
        @test length(pd[1].x) ==  length(pd[2].x)
        @test length(pd[1].y) ==  length(pd[2].y)
        @test isnothing(pd[1].text) 
        @test isnothing(pd[2].text) 
    end
    
    @testset "Multiple Groups with Tooltips" begin
        df = create_example_dataframe()
        pd = plotdata(df, :X, :Y; groupfeature = :Group, text = df.Label)
        @test length(pd) == 2
        @test length(pd[1].x) ==  length(pd[2].x) == 2
        @test length(pd[1].y) ==  length(pd[2].y) == 2
        @test !isnothing(pd[1].text) 
        @test !isnothing(pd[2].text) 
        if !isnothing(pd[1].text) && !isnothing(pd[2].text) 
            @test length(pd[1].text) == length(pd[1].x) == length(pd[1].y) == 2
            @test length(pd[2].text) == length(pd[2].x) == length(pd[2].x) == 2 
            @test pd[1].text[1] == "A"
            @test pd[1].text[2] == "B"
            @test pd[2].text[1] == "C"
            @test pd[2].text[2] == "D"
        end
    end
end

@testset "Layout color axes" begin
    ca = PlotLayoutColorAxis(colorscale = "Viridis", cmin = 0, cmax = 10, colorbar = ColorBar(title_text = "z"))
    @test Dict(ca) == Dict(:coloraxis => Dict{Symbol, Any}(
        :colorscale => "Viridis", :cmin => 0, :cmax => 10,
        :colorbar => Dict{Symbol, Any}(:title => Dict{Symbol, Any}(:text => "z"))))

    layout = PlotLayout(coloraxis = [PlotLayoutColorAxis(showscale = false), PlotLayoutColorAxis(index = 2, reversescale = true)])
    d = render(layout)
    @test d[:coloraxis] == Dict{Symbol, Any}(:showscale => false)
    @test d[:coloraxis2] == Dict{Symbol, Any}(:reversescale => true)
    @test occursin("\"coloraxis2\":{\"reversescale\":true}", json(d))
    @test !haskey(render(PlotLayout()), :coloraxis)
end
