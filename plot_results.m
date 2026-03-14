%% plot_results.m
function plot_results(time, actual, predicted, drift_flags)
figure('Name', 'EV Load Forecasting Results', 'Color', 'w');

subplot(2,1,1);
plot(time, actual, 'k', 'LineWidth', 1.2); hold on;
plot(time, predicted, 'r--', 'LineWidth', 1.2);
legend('Actual Load', 'Predicted Load');
xlabel('Time (t)');
ylabel('Load (kW)');
title('Short-Term EV Load Forecasting');
grid on;

% Mark drift points
drift_idx = find(drift_flags == 1);
if ~isempty(drift_idx)
    scatter(time(drift_idx), actual(drift_idx), 60, 'b', 'filled', 'DisplayName', 'Drift Detected');
    legend('Actual', 'Predicted', 'Drift Detected');
end

subplot(2,1,2);
plot(time, abs(predicted - actual), 'm');
xlabel('Time (t)');
ylabel('Absolute Error (kW)');
title('Prediction Error Over Time');
grid on;
end
