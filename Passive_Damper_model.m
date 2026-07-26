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

pressure_drop = (rho/2) * ((v*A_p) / (Cd*A_o)).^2;
F_d = pressure_drop * A_p;

fprintf('pressure drop = %.2f bar\n', pressure_drop(end)/1e5);
fprintf('damping force = %.2f kN\n', F_d(end)/1000);

figure('Name', 'Damper Characteristics', 'Position', [100, 100, 1000, 450]);

subplot(1,2,1);
plot(v, F_d, 'b', 'LineWidth', 2);
title('Damper Force vs. Velocity');
xlabel('Velocity (m/s)');
ylabel('Damping Force (N)');
grid on;

subplot(1,2,2);
plot(v, pressure_drop/1e5, 'g', 'LineWidth', 2);
title('Pressure Gradient vs. Velocity');
xlabel('Velocity (m/s)');
ylabel('Pressure Grad (bar)');
grid on;