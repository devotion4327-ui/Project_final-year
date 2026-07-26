clc
clear
close all

rho = 900;
Cd = 0.65;
Dp = 0.09;

Ap = pi*(Dp/2)^2;

Ao = [60 80 100 120 140]*1e-6;

v = linspace(0,1.5,300);

figure
hold on

for i = 1:length(Ao)

    F = 0.5*rho*((Ap./(Cd*Ao(i))).^2).*Ap.*v.^2;

    plot(v,F/1000,'LineWidth',2)

end

grid on
box on

xlabel('Piston Velocity (m/s)')
ylabel('Damping Force (kN)')
title('Family of Force-Velocity Curves for Different Orifice Areas')

legend('60 mm^2','80 mm^2','100 mm^2','120 mm^2','140 mm^2','Location','northwest')