
r = linspace(0, 3, 1000); %frequency ratio

% DAMPING RATIOS ('zeta')
zeta_values = [0.05, 0.15, 0.25, 0.50, 1.00];
%Transmissibility graph
figure('Name', 'Transmissibility Curve', 'Color', 'w');
hold on;
p = zeros(1, length(zeta_values)); 

for i = 1:length(zeta_values)
    zeta = zeta_values(i);
    numerator = 1 + (2 * zeta * r).^2;
    denominator = (1 - r.^2).^2 + (2 * zeta * r).^2;
    
    Tr = sqrt(numerator ./ denominator);
    p(i) = plot(r, Tr, 'LineWidth', 1.5);
end

%ploting isolation point
isolation_r = sqrt(2); 
isolation_Tr = 1;
plot(isolation_r, isolation_Tr, 'ko', 'MarkerSize', 8, 'MarkerFaceColor', 'k');
text(isolation_r + 0.05, isolation_Tr + 0.2, 'Isolation Point (r = \surd2)', ...
    'FontSize', 10, 'FontWeight', 'bold');

yline(1, 'w--', 'LineWidth', 1);

title('Base Excitation: Displacement Transmissibility', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Frequency Ratio (r = \omega / \omega_n)', 'FontSize', 12);
ylabel('Transmissibility (T_r)', 'FontSize', 12);


legend_labels = cell(1, length(zeta_values));
for i = 1:length(zeta_values)
    legend_labels{i} = ['Damping Ratio = ', num2str(zeta_values(i), '%.2f')];
end
legend(p, legend_labels, 'Location', 'northeast', 'FontSize', 11);

grid on;
box on;
hold off;