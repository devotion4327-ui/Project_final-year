clc; clear; close all;

m = 100;
k = 16000;
wn = sqrt(k/m);

zeta_values = [0.05, 0.15, 0.25, 0.50, 1.00];
c_values = zeta_values * 2 * sqrt(m*k);
c_min = 200;

amplitude = 0.05;
r_range = linspace(0.1, 3, 50);
n_cycles = 30;

options = odeset('MaxStep', 1e-3);

Tr_skyhook = zeros(length(zeta_values), length(r_range));

for j = 1:length(c_values)
    c_max = c_values(j);
    for i = 1:length(r_range)
        omega = r_range(i) * wn;
        tspan = [0, n_cycles * 2*pi/omega];
        y0 = [0; 0];

        [t, x] = ode45(@(t,y) dynamics(t, y, m, k, omega, amplitude, c_max, c_min), tspan, y0, options);
        steady = t > tspan(2) * 0.7;
        Tr_skyhook(j,i) = (max(x(steady,1)) - min(x(steady,1))) / (2*amplitude);
    end
end

figure('Name', 'Skyhook Transmissibility Family', 'Color', 'w');
hold on;
p = zeros(1, length(zeta_values));

for j = 1:length(zeta_values)
    p(j) = plot(r_range, Tr_skyhook(j,:), 'LineWidth', 1.5);
end

isolation_r = sqrt(2);
plot(isolation_r, 1, 'ko', 'MarkerSize', 8, 'MarkerFaceColor', 'k');
yline(1, 'k--', 'LineWidth', 1);

title('Skyhook-Controlled Displacement Transmissibility', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Frequency Ratio (r = \omega / \omega_n)', 'FontSize', 12);
ylabel('Transmissibility (T_r)', 'FontSize', 12);

legend_labels = cell(1, length(zeta_values));
for j = 1:length(zeta_values)
    legend_labels{j} = ['\zeta_{sky} = ', num2str(zeta_values(j), '%.2f')];
end
legend(p, legend_labels, 'Location', 'northeast', 'FontSize', 11);

grid on;
box on;
hold off;

function dxdt = dynamics(t, y, m, k, omega, A, c_max, c_min)
    x = y(1);
    v = y(2);

    y_road = A * sin(omega * t);
    v_road = A * omega * cos(omega * t);
    v_rel = v - v_road;

    if v * v_rel > 0
        F_d = c_max * v;
    else
        F_d = c_min * v_rel;
    end

    a = (-k * (x - y_road) - F_d) / m;
    dxdt = [v; a];
end