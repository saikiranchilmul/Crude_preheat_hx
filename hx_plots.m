function hx_plots(inp, perf, ps)
figure('Name','Parametric Effectiveness','Color','w');
imagesc(ps.ratios, ps.tube_lengths, ps.epsilon);
set(gca,'YDir','normal'); colorbar;
xlabel('Mass flow ratio (m_{hot}/m_{cold})');
ylabel('Tube length (m)');
title('Effectiveness map');
hold on; plot(inp.m_hot/inp.m_cold, inp.tube_len, 'wx', 'MarkerSize',10,'LineWidth',2);

% Temperature profile sketch (linearized)
figure('Name','Temperature Profiles','Color','w');
x = [0, inp.tube_len];
plot(x, [inp.T_hot_in, inp.T_hot_out], 'r-o','LineWidth',2); hold on;
plot(x, [inp.T_cold_in, inp.T_cold_out], 'b-s','LineWidth',2);
xlabel('Length (m)'); ylabel('Temperature (°C)');
legend('Crude (hot)','Water (cold)','Location','best');
grid on; title('Approximate Temperature Profiles');
end
