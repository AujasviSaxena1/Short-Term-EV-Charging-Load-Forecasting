%% train_initial_model.m
function [theta0, P0] = train_initial_model(X_train, y_train)
%TRAIN_INITIAL_MODEL Trains initial model parameters using least squares.
% Input:
% X_train - training feature matrix
% y_train - training target vector
% Output:
% theta0 - initial regression weights
% P0 - initial covariance matrix for RLS

% Ensure column vector target
y_train = y_train(:);

% Add bias term if not already included
if size(X_train, 2) == size(y_train, 1)
    X_train = [X_train, ones(size(X_train,1),1)];
end

% Compute initial weights via least squares
theta0 = (X_train' * X_train) \ (X_train' * y_train);

% Initialize covariance matrix (identity scaled)
P0 = eye(size(X_train, 2)) * 1000;

fprintf('Initial model trained: %d parameters.\n', length(theta0));
end