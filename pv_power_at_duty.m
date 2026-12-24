function P = pv_power_at_duty(G, D, Rload)

% Equivalent input resistance
Rin = Rload * (1 - D)^2;

% Open-circuit voltage
[~, Voc] = pv_current(0, G);

% Calculate operating voltage
V = fzero(@(v) pv_current(v, G) - v/Rin, [0 Voc]);

% Calculate current and power
I = pv_current(V, G);
P = V * I;

end