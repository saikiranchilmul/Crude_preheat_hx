function ps = hx_parametric(inp)
% Sweep tube length and crude/water mass flow ratio
tube_lengths = 4:1:8;                % m
ratios = 0.5:0.25:2.0;               % m_hot/m_cold
E = zeros(numel(tube_lengths), numel(ratios));

for i=1:numel(tube_lengths)
    for j=1:numel(ratios)
        inpx = inp;
        inpx.tube_len = tube_lengths(i);
        inpx.A_out = inpx.num_tubes * pi * inpx.tube_od * inpx.tube_len;
        inpx.A_in  = inpx.num_tubes * pi * inpx.tube_id * inpx.tube_len;
        inpx.m_hot = ratios(j) * inp.m_cold;

        coeffx = hx_calculate_U(inpx);
        perfx  = hx_ntu_effectiveness(inpx, coeffx);
        E(i,j)  = perfx.epsilon;
    end
end

ps.tube_lengths = tube_lengths;
ps.ratios = ratios;
ps.epsilon = E;
end
