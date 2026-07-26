clear; clc;

rho = 900;
D_p = 0.09;
D_o = 0.0125;
Cd  = 0.65;

A_p = pi * (D_p/2)^2;
A_o = pi * (D_o/2)^2;

X_max = 0.095;
f = 2.0;
omega = 2*pi*f;

t = linspace(0, 1/f, 500);
x = abs(X_max * sin(omega*t));
v = abs(X_max * omega * cos(omega*t));

pressure_drop_base = (rho/2) * ((v*A_p) / (Cd*A_o)).^2;
F_d_base = pressure_drop_base * A_p;

fprintf('Baseline (n=2) pressure drop = %.2f bar\n', pressure_drop_base(end)/1e5);
fprintf('Baseline (n=2) damping force = %.2f kN\n', F_d_base(end)/1000);

n_values = [1.0, 1.5, 2.0, 2.5, 3.0];
colors = {'r','m','b','g','k'};

[v_max, idx] = max(v);
F_ref = F_d_base(idx);

figure('Name','Damper Characteristics - Power Law Study','Position',[100,100,1100,850]);

subplot(2,1,1);
hold on;
for i = 1:length(n_values)
    n = n_values(i);
    C_n = F_ref / v_max^n;
    F_n = C_n * v.^n;
    plot(v, F_n, colors{i}, 'LineWidth', 2, 'DisplayName', sprintf('n = %.1f', n));
end
title('Damper Force vs. Velocity — Varying Power-Law Exponent n');
xlabel('Velocity (m/s)');
ylabel('Damping Force (N)');
legend('show','Location','northwest');
grid on;
hold off;

subplot(2,1,2);
plot(v, pressure_drop_base/1e5, 'g', 'LineWidth', 2);
title('Pressure Gradient vs. Velocity (n = 2, Bernoulli baseline)');
xlabel('Velocity (m/s)');
ylabel('Pressure Grad (bar)');
grid on;