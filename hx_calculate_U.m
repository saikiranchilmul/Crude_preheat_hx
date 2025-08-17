function coeff = hx_calculate_U(inp)
% Tube-side (water) using Dittus-Boelter
A_flow_tube = inp.num_tubes * (pi*(inp.tube_id/2)^2);
v_tube = inp.m_cold/(inp.water.rho * A_flow_tube);
Re_t = inp.water.rho * v_tube * inp.tube_id / inp.water.mu;
Pr_t = inp.water.mu * inp.water.cp / inp.water.k;
Nu_t = 0.023 * Re_t^0.8 * Pr_t^0.4;
h_t = Nu_t * inp.water.k / inp.tube_id;

% Shell-side (crude) approximate crossflow over tube bundle
% Cross-section for shell flow (very rough estimate)
A_shell_flow = (pi*(inp.shell_D^2)/4) - inp.num_tubes * (pi*(inp.tube_od^2)/4);
A_shell_flow = max(A_shell_flow, 1e-4); % avoid zero/negative
v_shell = inp.m_hot/(inp.crude.rho * A_shell_flow);
De_shell = inp.tube_od; % hydraulic diameter approx
Re_s = inp.crude.rho * v_shell * De_shell / inp.crude.mu;
Pr_s = inp.crude.mu * inp.crude.cp / inp.crude.k;
Nu_s = 0.36 * Re_s^0.55 * Pr_s^(1/3);
h_s = Nu_s * inp.crude.k / inp.tube_od;

% Thermal resistances and overall U (based on outside area)
R_i = 1/(h_t * inp.A_in);
R_w = log(inp.tube_od/inp.tube_id)/(2*pi*inp.k_wall*inp.tube_len*inp.num_tubes);
R_o = 1/(h_s * inp.A_out);
R_tot = R_i + R_w + R_o;

U_out = 1/(R_tot * (inp.A_out/inp.A_out)); % W/m2K (on outside area basis)

coeff.Re_tube = Re_t;
coeff.Re_shell= Re_s;
coeff.h_tube  = h_t;
coeff.h_shell = h_s;
coeff.U       = U_out;
end
