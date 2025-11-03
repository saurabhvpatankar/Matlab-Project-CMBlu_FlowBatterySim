%% ========================================================================
%  CMBlu Flow Battery – Dynamic Concentration Model
% ========================================================================
init_CMBlu_battery

for k = 1:n_steps-1
    dCdt = (Q_in*(C_in - C(k)))/V_cell - I/(n*F*V_cell);
    C(k+1) = C(k) + dCdt*dt;
    
    % Prevent negative concentration
    if C(k+1) < 0
        C(k+1) = 0;
        break
    end
end

% --- Compute efficiency proxy ---
C_avg = mean(C(1:k));
Eff   = (C_avg / C_in) * 100;

save('CMBlu_results.mat','t','C','C_in','I','Q_in','V_cell','Eff');
disp(['✅ Simulation completed. Average concentration efficiency: ', ...
      num2str(Eff, '%.2f'), ' %']);
