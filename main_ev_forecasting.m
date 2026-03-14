% main_ev_forecasting.m
% Short-Term EV Charging Load Forecasting with Drift Adaptation
clear; clc; close all;

disp('--- SHORT TERM EV LOAD FORECASTING WITH DRIFT ADAPTATION ---');

% Step 1: Simulate and Load EV Charging Data
[time, load_kw, features] = simulate_ev_data();

fprintf('Data Loaded: %d samples, %d features.\n', length(load_kw), size(features, 2));

% Step 2: Train Initial Model
train_size = max(1,round(0.3 * length(load_kw))); % 30% initial training
X_train = features(1:train_size, :);
y_train = load_kw(1:train_size);

[theta0, P0] = train_initial_model(X_train, y_train);

% Step 3: Initialize Page-Hinkley Parameters
alpha = 50; % threshold for drift detection
delta = 0.01; % tolerance level
ph_window = []; % store residuals for monitoring

% Step 4: Online Prediction Loop
fprintf('Starting online prediction and adaptation...\n');
[forecast, drift_flags] = ev_online_update(features, load_kw, theta0, P0, alpha, delta);

% Step 5: Plot Results
plot_results(time, load_kw, forecast, drift_flags);

fprintf('\nForecasting complete. Drift points detected: %d\n', sum(drift_flags));

% 4. VISUALIZATION SECTION
fprintf('--- Generating Visualization ---\n');

t = 1:length(load_kw);

figure('Name','EV Load Forecasting with Drift Detection');

% ─────────── Plot 1: Actual vs Predicted ───────────
subplot(3,1,1);
plot(t, load_kw, 'b', 'LineWidth', 1.2); hold on;
plot(t, forecast, 'r--', 'LineWidth', 1.5);
legend('Actual Load','Predicted Load','Location','best');
xlabel('Time Step');
ylabel('Load (kW)');
title('EV Charging Load Forecasting (Online Adaptive Model)');
grid on;

% ─────────── Plot 2: Prediction Error ───────────
subplot(3,1,2);
error_signal = load_kw - forecast;
plot(t, error_signal, 'k', 'LineWidth', 1);
xlabel('Time Step');
ylabel('Error (kW)');
title('Prediction Error Over Time');
grid on;

% ─────────── Plot 3: Page-Hinkley Drift Detection ───────────
subplot(3,1,3);
plot(t, drift_flags*max(error_signal), 'r', 'LineWidth', 1.2); hold on;
stem(find(drift_flags==1), drift_flags(drift_flags==1)*max(error_signal), 'r', 'filled');
xlabel('Time Step');
ylabel('Detection Signal');
title('Drift Detection Events (Page-Hinkley Test)');
legend('Drift Trigger','Location','best');
grid on;

sgtitle('Short-Term EV Load Forecasting with Drift Adaptation');
