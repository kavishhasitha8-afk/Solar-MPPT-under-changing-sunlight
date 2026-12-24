% Clear sunlight
[~, Voc1] = pv_current(0, 1000);
V1 = linspace(0, Voc1, 2201);
I1 = pv_current(V1, 1000);
P1 = V1 .* I1;

% Cloudy conditions
[~, Voc2] = pv_current(0, 500);
V2 = linspace(0, Voc2, 2201);
I2 = pv_current(V2, 500);
P2 = V2 .* I2;

% Find maximum power points
[Pmax1, k1] = max(P1);
[Pmax2, k2] = max(P2);

% Plot I-V characteristics
figure;
subplot(2,1,1);
plot(V1, I1, 'b', V2, I2, 'r', 'LineWidth', 2);
xlabel('Voltage (V)');
ylabel('Current (A)');
title('I-V Characteristics');
legend('1000 W/m^2', '500 W/m^2');
grid on;

% Plot P-V characteristics
subplot(2,1,2);
plot(V1, P1, 'b', V2, P2, 'r', 'LineWidth', 2);
hold on;
plot(V1(k1), Pmax1, 'bo', 'MarkerFaceColor', 'b');
plot(V2(k2), Pmax2, 'ro', 'MarkerFaceColor', 'r');
xlabel('Voltage (V)');
ylabel('Power (W)');
title('P-V Characteristics');
legend('1000 W/m^2', '500 W/m^2', 'MPP 1', 'MPP 2');
grid on;

% Display results
fprintf('1000 W/m^2: Vmp = %.2f V, Pmax = %.2f W\n', ...
    V1(k1), Pmax1);

fprintf('500 W/m^2: Vmp = %.2f V, Pmax = %.2f W\n', ...
    V2(k2), Pmax2);