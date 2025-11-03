%% ========================================================================
%  CMBlu Flow Battery Simulation – Plot Results
% ========================================================================
load('CMBlu_results.mat');

figure('Name','CMBlu Flow Battery Dynamics','Color','w');

subplot(2,1,1)
plot(t/60, C, 'LineWidth', 2, 'Color',[0 0.45 0.74]);
xlabel('Time [min]');
ylabel('Concentration [mol/m^3]');
title('Electrolyte Concentration vs. Time');
grid on;

subplot(2,1,2)
plot(t/60, (C/C_in)*100, 'r', 'LineWidth', 2);
xlabel('Time [min]');
ylabel('State of Charge [%]');
title('State of Charge vs. Time');
grid on;

sgtitle('CMBlu Organic Flow Battery – MATLAB Simulation');
disp('✅ Results plotted successfully.');
