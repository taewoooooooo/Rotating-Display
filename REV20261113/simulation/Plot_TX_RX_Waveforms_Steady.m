%% TX winding currents and RX coil voltage from the LTspice transient
% RD_LED8_Mohan_TXCurrents_20ns.raw, 19.950 to 19.976 ms.
% V_RX is V(N019,N018), measured ahead of the bridge rectifier.
graphDir = fileparts(mfilename('fullpath'));
data = readtable(fullfile(graphDir, 'TX_RX_Waveforms_Steady.csv'), ...
    'VariableNamingRule', 'preserve');
assert(all(diff(data.Time_relative_us) > 0), 'Expected increasing time samples.');

t = data.Time_relative_us;
fig = figure('Visible', 'off', 'Color', 'white', 'Units', 'pixels', ...
    'Position', [100 100 1050 790], 'Renderer', 'painters');
panels = tiledlayout(fig, 2, 1, 'TileSpacing', 'compact', 'Padding', 'compact');
ink = [0.12 0.17 0.24];
blue = [0.12 0.36 0.63];
orange = [0.72 0.31 0.12];
green = [0.04 0.42 0.38];
axesList = gobjects(2, 1);

axesList(1) = nexttile(panels);
h1 = plot(axesList(1), t, data.I_Lp1_A, 'Color', blue, 'LineWidth', 2.15);
hold(axesList(1), 'on');
h2 = plot(axesList(1), t, data.I_Lp2_A, '--', 'Color', orange, 'LineWidth', 2.0);
ylabel(axesList(1), 'TX winding current (A)');
ylim(axesList(1), [-1.1 1.1]);
yticks(axesList(1), -1:0.5:1);
key = legend(axesList(1), [h1 h2], {'I(Lp1)', 'I(Lp2)'}, ...
    'Orientation', 'horizontal', 'Location', 'northoutside', ...
    'Interpreter', 'none', 'Box', 'off', 'TextColor', ink);
key.FontSize = 15;

axesList(2) = nexttile(panels);
plot(axesList(2), t, data.V_RX_V, 'Color', green, 'LineWidth', 2.1);
ylabel(axesList(2), 'RX coil voltage (V)');
xlabel(axesList(2), 'Time relative to 19.950 ms (\mus)');
ylim(axesList(2), [-9 9]);
yticks(axesList(2), -8:4:8);

linkaxes(axesList, 'x');
for ax = axesList.'
    xlim(ax, [0 26]);
    xticks(ax, 0:5:25);
    grid(ax, 'on');
    ax.FontName = 'Arial';
    ax.FontSize = 15;
    ax.LineWidth = 0.85;
    ax.TickDir = 'out';
    ax.XColor = ink;
    ax.YColor = ink;
    ax.GridColor = [0.65 0.70 0.75];
    ax.GridAlpha = 0.32;
    ax.Box = 'off';
    ax.XLabel.FontSize = 16;
    ax.YLabel.FontSize = 16;
end
xticklabels(axesList(1), []);
exportgraphics(fig, fullfile(graphDir, 'TX_RX_Waveforms_Steady.png'), ...
    'Resolution', 300, 'BackgroundColor', 'white');
exportgraphics(fig, fullfile(graphDir, 'TX_RX_Waveforms_Steady.pdf'), ...
    'ContentType', 'vector', 'BackgroundColor', 'white');
close(fig);
