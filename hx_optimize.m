function opt = hx_optimize(inp)
% Grid search over length and number of tubes to meet duty with minimal area
best.cost = inf;
best.params = [inp.tube_len, inp.num_tubes];

for L = 4:0.5:8
    for N = 80:10:150
        inpx = inp;
        inpx.tube_len = L;
        inpx.num_tubes = N;
        inpx.A_out = N * pi * inpx.tube_od * L;
        inpx.A_in  = N * pi * inpx.tube_id * L;

        coeffx = hx_calculate_U(inpx);
        perfx  = hx_ntu_effectiveness(inpx, coeffx);

        % Heat transfer requirement: achieve at least 95% of Q_hot target
        if perfx.Q_actual >= 0.95*perfx.Q_hot
            % Simple cost proxy: area + mild penalty on high N
            cost = inpx.A_out + 0.001*N^2;
            if cost < best.cost
                best.cost = cost;
                best.params = [L, N];
                best.U = coeffx.U;
                best.eps = perfx.epsilon;
                best.Q  = perfx.Q_actual;
            end
        end
    end
end

opt = best;
fprintf('--- OPTIMIZATION (grid) ---\n');
if isfinite(best.cost)
    fprintf('Best L=%.2f m, N=%d, U=%.0f W/m2K, eps=%.2f, Q=%.1f kW, Cost=%.2f\n', ...
        best.params(1), round(best.params(2)), best.U, best.eps, best.Q/1000, best.cost);
else
    fprintf('No feasible design found in the grid.\n');
end
end
