% ev_online_update.m
function [forecast, drift_flags] = ev_online_update(X, y, theta0, P0, alpha, delta)
%EV_ONLINE_UPDATE Performs online load forecasting with drift detection.
% Inputs:
% X - Feature matrix (N x d)
% y - True load values (N x 1)
% theta0 - Initial model parameters
% P0 - Initial covariance matrix
% alpha - PH detection threshold
% delta - PH sensitivity
%
% Outputs:
% forecast - Predicted load vector
% drift_flags - Binary vector (1 where drift detected)

N = length(y);
forecast = zeros(N,1);
drift_flags = zeros(N,1);

% Initialize parameters
theta = theta0;
P = P0;
errors = zeros(N,1);

% Initialize Page-Hinkley statistic arrays
g = zeros(N,1);
T = zeros(N,1);

fprintf('Running online learning and drift detection...\n');

for t = 1:N
    % Prediction
    x_t = X(t,:)';
    y_pred = theta' * x_t;
    forecast(t) = y_pred;

    % Compute error
    e_t = y(t) - y_pred;
    errors(t) = e_t;

    % Update Page-Hinkley statistics
    if t > 1
        g(t) = g(t-1) + (e_t - delta);
        T(t) = min(T(t-1), g(t));

        if (g(t) - T(t)) > alpha
            drift_flags(t) = 1;
            fprintf('⚠️ Drift detected at t = %d\n', t);

            % Reinitialize RLS after drift
            theta = (X(1:t,:)' * X(1:t,:)) \ (X(1:t,:)' * y(1:t));
            P = eye(size(X,2)) * 1000;
        end
    end

    % Recursive least squares update
    x_t = x_t(:);
    K = (P * x_t) / (1 + x_t' * P * x_t);
    theta = theta + K * e_t;
    P = (eye(size(P)) - K * x_t') * P;
end
end