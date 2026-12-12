module StipplePlotlyPlotsExt

using StipplePlotly
using StipplePlotly.Stipple
using StipplePlotly.Charts
import Stipple: render, stipple_parse

if isdefined(Base, :get_extension)
    using Plots
    using PlotlyBase
else
    using ..Plots
    using ..PlotlyBase
end

function Stipple.render(pl::Plots.Plot)
    # make sure the Plotly backend code is loaded and that the current backend is not changed
    if !Base.invokelatest(isdefined, Plots, :plotly_series)
        current_backend = Plots.backend()
        Plots.plotly() === current_backend || Plots.backend(current_backend)
    end

    # the Plotly backend code is loaded at runtime, so it is only visible in the latest world
    return Base.invokelatest(plotlybase_plot, pl)
end

function plotlybase_plot(pl::Plots.Plot)
    p = PlotlyBase.Plot()
    PlotlyBase.addtraces!(p, [PlotlyBase.GenericTrace(pop!(series, :type); series...) for series in Plots.plotly_series(pl)]...)
    PlotlyBase.relayout!(p, Plots.plotly_layout(pl))
    pop!(p.layout, :height)
    pop!(p.layout, :width)
    p.layout.fields[:margin] = Dict(:l => 50, :b => 50, :r => 50, :t => 60)

    return p
end

end

