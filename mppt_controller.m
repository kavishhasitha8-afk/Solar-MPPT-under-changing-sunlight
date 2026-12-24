% Controller parameters
Ts = 0.005;
deltaD = 0.02;
D0 = 0.498;
Rload = 27;

% Sunlight profile
G = [1000*ones(1,20), 500*ones(1,20), 1000*ones(1,20)];
t = (0:length(G)-1)*Ts;

% Initialize arrays
D = zeros(size(t));
Pmppt = zeros(size(t));
Pfixed = zeros(size(t));

D(1) = D0;
direction = 1;

% P&O algorithm
for k = 1:length(t)

    % Calculate panel power
    Pmppt(k) = pv_power_at_duty(G(k), D(k), Rload);
    Pfixed(k) = pv_power_at_duty(G(k), D0, Rload);

    % Reverse direction if power decreases
    if k > 1 && Pmppt(k) < Pmppt(k-1)
        direction = -direction;
    end

    % Update the duty cycle
    if k < length(t)
        D(k+1) = D(k) + direction*deltaD;
        D(k+1) = min(max(D(k+1), 0.05), 0.80);
    end

end

% Calculate harvested energy
Efixed = sum(Pfixed)*Ts;
Emppt = sum(Pmppt)*Ts;
improvement = (Emppt-Efixed)/Efixed*100;

% Display results
fprintf('Fixed-duty energy = %.4f J\n', Efixed);
fprintf('MPPT energy = %.4f J\n', Emppt);
fprintf('Energy improvement = %.2f%%\n', improvement);

% Plot results
time_ms = [t, 0.3]*1000;

figure;

subplot(2,1,1);
stairs(time_ms, [Pfixed Pfixed(end)], 'r', 'LineWidth', 2);
hold on;
stairs(time_ms, [Pmppt Pmppt(end)], 'b', 'LineWidth', 2);
xlabel('Time (ms)');
ylabel('Power (W)');
title('Fixed Duty vs P&O MPPT');
legend('Fixed Duty', 'P&O MPPT');
grid on;

subplot(2,1,2);
stairs(time_ms, [D D(end)]*100, 'b', 'LineWidth', 2);
xlabel('Time (ms)');
ylabel('Duty Cycle (%)');
title('MPPT Duty Cycle');
grid on;