function perf = hx_ntu_effectiveness(inp, coeff)
% Heat duties (from targets)
Q_hot  = inp.m_hot  * inp.crude.cp * (inp.T_hot_in - inp.T_hot_out);
Q_cold = inp.m_cold * inp.water.cp * (inp.T_cold_out - inp.T_cold_in);

% LMTD (counterflow assumption)
dT1 = inp.T_hot_in - inp.T_cold_out;
dT2 = inp.T_hot_out - inp.T_cold_in;
if dT1<=0 || dT2<=0
    error('Invalid temperature approach; check inputs.');
end
LMTD = (dT1 - dT2)/log(dT1/dT2);

% Capacity rates
C_hot  = inp.m_hot  * inp.crude.cp;
C_cold = inp.m_cold * inp.water.cp;
Cmin = min(C_hot, C_cold);
Cmax = max(C_hot, C_cold);
Cr = Cmin/Cmax;

% NTU and effectiveness (counterflow)
NTU = coeff.U * inp.A_out / Cmin;
eps = (1 - exp(-NTU*(1 - Cr))) / (1 - Cr*exp(-NTU*(1 - Cr)));

Q_max = Cmin * (inp.T_hot_in - inp.T_cold_in);
Q_act = eps * Q_max;

perf.Q_hot = Q_hot;
perf.Q_cold = Q_cold;
perf.Q_actual = Q_act;
perf.LMTD = LMTD;
perf.NTU = NTU;
perf.Cr  = Cr;
perf.epsilon = eps;
end
