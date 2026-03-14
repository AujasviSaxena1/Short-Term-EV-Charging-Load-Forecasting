%% simulate_ev_data.m
function [time, load_kw, features] = simulate_ev_data()
%SIMULATE_EV_DATA Generates synthetic EV charging load data for testing
% Output:
%   time      - time index (hours)
%   load_kw   - simulated EV charging load (kW)
%   features  - matrix of input features for forecasting

N = 350; % total hours
time = (1:N)';

% Feature design (day pattern, temperature effect, randomness)
daily_pattern = sin(2*pi*time/24);        % daily charging cycle
trend = 0.8 * time / N;                   % gradual increase (more EVs over time)
temperature = 25 + 5*sin(2*pi*time/168);  % weekly temperature cycle
random_variation = 0.2 * randn(N,1);      % random fluctuations

% Simulated EV load (kW)
load_kw = 100 + 50*daily_pattern + 100*trend + 20*temperature/30 + random_variation*100;

% Add a drift: sudden increase in mid-period
drift_start = 150;
load_kw(drift_start:end) = load_kw(drift_start:end) + 50;

% Input features matrix
features = [daily_pattern, trend, temperature, random_variation, ones(N,1)];
figure('Name', 'Simulated EV Data with Drift', 'Color', 'w');
plot(time, load_kw, 'LineWidth', 1.2);
xlabel('Time (hours)');
ylabel('EV Load (kW)');
title('Simulated EV Load Data with Concept Drift');
grid on;
end
