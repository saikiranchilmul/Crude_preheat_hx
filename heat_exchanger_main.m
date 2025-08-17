clear; clc; close all;

% 1) Inputs
inp = hx_inputs();

% 2) Core calculations: coefficients, U, NTU, effectiveness
coeff = hx_calculate_U(inp);
perf  = hx_ntu_effectiveness(inp, coeff);

% 3) Report key results
fprintf('--- CORE RESULTS ---\n');
fprintf('Re_tube=%0.0f, Re_shell=%0.0f\n', coeff.Re_tube, coeff.Re_shell);
fprintf('h_tube=%0.0f W/m2K, h_shell=%0.0f W/m2K, U=%0.0f W/m2K\n', coeff.h_tube, coeff.h_shell, coeff.U);
fprintf('LMTD=%0.1f C, NTU=%0.2f, Cr=%0.2f, eps=%0.2f\n', perf.LMTD, perf.NTU, perf.Cr, perf.epsilon);
fprintf('Q_hot=%0.1f kW, Q_cold=%0.1f kW, Q_act=%0.1f kW\n\n', perf.Q_hot/1000, perf.Q_cold/1000, perf.Q_actual/1000);

% 4) Parametric study (optional)
ps = hx_parametric(inp);

% 5) Optimization (optional; will do a simple grid if GA not available)
opt = hx_optimize(inp);

% 6) Plots
hx_plots(inp, perf, ps);

disp('Done.');
