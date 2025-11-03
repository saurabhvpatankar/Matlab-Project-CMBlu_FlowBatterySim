%% ========================================================================
%  CMBlu Organic Flow Battery – Initialization Script
%  Author: Saurabh Patankar
%  Compatible with MATLAB R2025b
% ========================================================================

clc; clear; close all;

% --- Electrochemical Constants ---
F = 96485;        % [C/mol] Faraday constant
n = 1;            % electrons transferred per mole

% --- Flow Cell Parameters (based on literature / CMBlu scale) ---
V_cell = 0.5;     % [L] = 5e-4 m^3 cell volume
C_in   = 1000;    % [mol/m^3] inlet concentration
I      = 30;      % [A] constant current discharge
Q_in   = 0.0002;  % [m^3/s] electrolyte flow rate (≈12 L/min)

% --- Derived Parameters ---
t_end = 1800;     % [s] simulation time (30 min)
dt    = 1;        % [s] time step
t     = 0:dt:t_end;
n_steps = numel(t);

% --- Initialize State Variables ---
C     = zeros(1,n_steps);   % concentration [mol/m^3]
C(1)  = C_in;               % start fully charged

disp('✅ CMBlu Flow Battery parameters initialized.');
vars = who;
for i = 1:numel(vars)
    assignin('base', vars{i}, eval(vars{i}));
end
