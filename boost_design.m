% Run the solar panel model from Step 5
pv_curves;

% Load resistance
Rload = 27;

% Calculate MPP resistance
Rmp1 = V1(k1) / I1(k1);
Rmp2 = V2(k2) / I2(k2);

% Calculate optimum duty cycles
D1 = 1 - sqrt(Rmp1 / Rload);
D2 = 1 - sqrt(Rmp2 / Rload);

% Display results
fprintf('\nBoost Converter Design\n');

fprintf('1000 W/m^2: Rmp = %.2f Ohms, Duty Cycle = %.2f%%\n', ...
    Rmp1, D1 * 100);

fprintf('500 W/m^2: Rmp = %.2f Ohms, Duty Cycle = %.2f%%\n', ...
    Rmp2, D2 * 100);

% Switching frequency
fs = 100e3;

% Operating points
Vin = [V1(k1), V2(k2)];
Iin = [I1(k1), I2(k2)];
D = [D1, D2];

% Output voltage and current
Vout = Vin ./ (1 - D);
Iout = Vout / Rload;

% Inductor calculation
Lmin = Vin .* D ./ (fs * 0.20 * Iin);

% Output capacitor calculation
Cmin = Iout .* D ./ (fs * 0.01 * Vout);

% Selected component values
L = 220e-6;
Cout = 47e-6;
Cin = 22e-6;

% Calculate predicted ripple
delta_IL = Vin .* D / (fs * L);
delta_Vout = Iout .* D / (fs * Cout);

% Display results
fprintf('\nComponent Design\n');
fprintf('Minimum inductor = %.2f uH\n', max(Lmin)*1e6);
fprintf('Minimum output capacitor = %.2f uF\n', max(Cmin)*1e6);

fprintf('Inductor ripple at 1000 W/m^2 = %.3f A\n', delta_IL(1));
fprintf('Inductor ripple at 500 W/m^2 = %.3f A\n', delta_IL(2));

fprintf('Output ripple at 1000 W/m^2 = %.3f V\n', delta_Vout(1));
fprintf('Output ripple at 500 W/m^2 = %.3f V\n', delta_Vout(2));