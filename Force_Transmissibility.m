r = linspace(0, 3, 1000);

zeta_values = [0.05, 0.15, 0.25, 0.50, 1.00];

figure('Name', 'Force Transmissibility Curve', 'Color', 'w');
hold on;
p = zeros(1, length(zeta_values));

for i = 1:length(zeta_values)
    zeta = zeta_values(i);
    numerator = 1 + (2 * zeta * r).^2;
    denominator = (1 - r.^2).^2 + (2 * zeta * r).^2;

    Tf = r.^2 .* sqrt(numerator ./ denominator);
    p(i) = plot(r, Tf, 'LineWidth', 1.5);
end

yline(1, 'w--', 'LineWidth', 1);

title('Base Excitation: Force Transmissibility', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Frequency Ratio (r = \omega / \omega_n)', 'FontSize', 12);
ylabel('Force Transmissibility (F_T / kY)', 'FontSize', 12);

legend_labels = cell(1, length(zeta_values));
for i = 1:length(zeta_values)
    legend_labels{i} = ['Damping Ratio = ', num2str(zeta_values(i), '%.2f')];
end
legend(p, legend_labels, 'Location', 'northeast', 'FontSize', 11);

grid on;
box on;
hold off;