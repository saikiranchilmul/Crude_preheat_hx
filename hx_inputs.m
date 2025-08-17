function inp = hx_inputs()
% Inputs, geometry, properties, and operating conditions

% Geometry
inp.tube_od = 0.019;           % m
inp.tube_thk = 0.002;          % m
inp.tube_id = inp.tube_od - 2*inp.tube_thk;
inp.tube_len = 6.0;            % m
inp.num_tubes = 100;
inp.shell_D = 0.6;             % m
inp.baffle_pitch = 0.4;        % m
inp.k_wall = 45;               % W/mK (carbon steel)

% Fluids: crude (shell side) and water (tube side) - typical values
inp.crude.rho = 850;           % kg/m3
inp.crude.cp  = 2200;          % J/kgK
inp.crude.k   = 0.13;          % W/mK
inp.crude.mu  = 0.005;         % Pa.s

inp.water.rho = 996;           % kg/m3
inp.water.cp  = 4180;          % J/kgK
inp.water.k   = 0.61;          % W/mK
inp.water.mu  = 0.0008;        % Pa.s

% Operating conditions
inp.T_hot_in  = 180;           % degC (crude in)
inp.T_hot_out = 120;           % degC (target)
inp.T_cold_in = 25;            % degC (water in)
inp.T_cold_out= 60;            % degC (target)

inp.m_hot  = 50;               % kg/s (crude)
inp.m_cold = 40;               % kg/s (water)

% Derived
inp.A_out = inp.num_tubes * pi * inp.tube_od * inp.tube_len;  % outside area
inp.A_in  = inp.num_tubes * pi * inp.tube_id * inp.tube_len;  % inside area
end
