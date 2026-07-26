function Airspring_model()
% Parameters (user-specified)
disp_min = 0;           % minimum displacement
disp_max = 95;          % maximum displacement
L0 = 250;               % initial floating piston length (when displacement = 0)
p0_atm = 125;           % initial gas pressure in atm

% Choose cylinder cross-sectional area A such that initial gas volume is reasonable.
% We set initial gas length = L0 (piston length) => V0 = A * L0. Choose A = 1 (arbitrary)
A = 1;                  % cross-sectional area (arbitrary units)
V0 = A * L0;            % initial gas volume (units: area*length)

% Displacement vector
x = linspace(disp_min, disp_max, 500);   % piston displacement into the gas chamber
% Gas length reduces as piston moves in: L = L0 - x. Ensure non-negative.
L = max(L0 - x, eps);
V = A * L;              % gas volume as function of displacement

% Polytropic indices
n_isothermal = 1.0;
gamma = 1.4;            % adiabatic index for diatomic gas (approx. N2)
n_polytropic = 1.2;     % example polytropic index between 1 and gamma

% Compute constants p0*V0^n
C_iso = p0_atm * V0.^n_isothermal;
C_adi = p0_atm * V0.^gamma;
C_poly = p0_atm * V0.^n_polytropic;

% Compute pressures as functions of volume (atm)
p_iso = C_iso ./ V;     % isothermal
p_adi = C_adi ./ (V.^gamma);
p_poly = C_poly ./ (V.^n_polytropic);

% Plot 1: Displacement vs Pressure
figure('Name','Displacement vs Pressure');
plot(x, p_iso, 'b-', 'LineWidth', 1.5); hold on
plot(x, p_adi, 'r--', 'LineWidth', 1.5);
plot(x, p_poly, 'g-.', 'LineWidth', 1.5);
xlabel('Displacement (mm)');
ylabel('Pressure (atm)');
title('Displacement vs Pressure (Isothermal, Adiabatic, Polytropic)');
legend(sprintf('Isothermal (n=%.2f)', n_isothermal), ...
       sprintf('Adiabatic (\\gamma=%.2f)', gamma), ...
       sprintf('Polytropic (n=%.2f)', n_polytropic), ...
       'Location','Best');
grid on; box on;

% Plot 2: Displacement vs Volume
figure('Name','Displacement vs Volume');
plot(x, V, 'k-', 'LineWidth', 1.5);
xlabel('Displacement (mm)');
ylabel('Gas Volume (mm^3)');
title('Displacement vs Gas Volume');
grid on; box on;

% Plot 3: Pressure vs Volume (PV curves)
figure('Name','Pressure vs Volume');
plot(V, p_iso, 'b-', 'LineWidth', 1.5); hold on
plot(V, p_adi, 'r--', 'LineWidth', 1.5);
plot(V, p_poly, 'g-.', 'LineWidth', 1.5);
xlabel('Volume (mm^3)');
ylabel('Pressure (atm)');
title('Pressure vs Volume: Isothermal, Adiabatic, Polytropic');
legend(sprintf('Isothermal (n=%.2f)', n_isothermal), ...
       sprintf('Adiabatic (\\gamma=%.2f)', gamma), ...
       sprintf('Polytropic (n=%.2f)', n_polytropic), ...
       'Location','Best');
set(gca,'XDir','reverse'); % optional: show compression left-to-right (decreasing V)
grid on; box on;

% Annotate initial state point
for fig = findall(0,'Type','figure')'
    figure(fig);
    hold on;
end
figure(1); plot(0, p0_atm, 'ko', 'MarkerFaceColor','y');
figure(3); plot(V0, p0_atm, 'ko', 'MarkerFaceColor','y');

% Print key values to command window
fprintf('Initial pressure: %.2f atm, Initial volume V0 = %.3f (mm^3)\n', p0_atm, V0);
fprintf('Polytropic indices: isothermal n=%.2f, adiabatic gamma=%.2f, polytropic n=%.2f\n', n_isothermal, gamma, n_polytropic);

end