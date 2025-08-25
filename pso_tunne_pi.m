clc;clear;close all;
% Model name (used  for reference)
model = 'FOC_PI_restored_from_autosave';
% PSO Parameters
num_particles = 30;
max_iter = 100;
w = 0.6;
c1 = 1.5;
c2 = 2.0;
% Updated PI bounds
Kp1_min = 1510; Kp1_max = 1530;
Ki1_min = 42;   Ki1_max = 48;
Kp2_min = 10200; Kp2_max = 10400;
Ki2_min = 23;    Ki2_max = 28;
Kp3_min = 9800; Kp3_max = 10000;
Ki3_min = 23;    Ki3_max = 28;

lb = [Kp1_min, Ki1_min, Kp2_min, Ki2_min, Kp3_min, Ki3_min];
ub = [Kp1_max, Ki1_max, Kp2_max, Ki2_max, Kp3_max, Ki3_max];
dim = numel(lb);

% Initialize particles
X = rand(num_particles, dim) .* (ub - lb) + lb;
V = zeros(num_particles, dim);

pbest = X;
pbest_val = inf(num_particles, 1);
gbest = X(1, :);
gbest_val = inf;

cost_history = zeros(max_iter, 1);

% PSO Loop
for iter = 1:max_iter
    for i = 1:num_particles
        fitness = objective_function(X(i, :));
        
        if fitness < pbest_val(i)
            pbest_val(i) = fitness;
            pbest(i, :) = X(i, :);
        end
        
        if fitness < gbest_val
            gbest_val = fitness;
            gbest = X(i, :);
        end
    end

    for i = 1:num_particles
        r1 = rand(); r2 = rand();
        V(i, :) = w * V(i, :) + c1 * r1 * (pbest(i, :) - X(i, :)) + c2 * r2 * (gbest - X(i, :));
        X(i, :) = X(i, :) + V(i, :);
        X(i, :) = max(min(X(i, :), ub), lb);
    end

    cost_history(iter) = gbest_val;
    fprintf('Iter %3d: Best Cost = %.5f\n', iter, gbest_val);
end

% Display final gains
fprintf('\n✅ Final Iteration: %d\n', max_iter);
fprintf('✅ Optimized PI Gains:\n');
fprintf('Kp1 = %.4f, Ki1 = %.4f\n', gbest(1), gbest(2));
fprintf('Kp2 = %.4f, Ki2 = %.4f\n', gbest(3), gbest(4));
fprintf('Kp3 = %.4f, Ki3 = %.4f\n', gbest(5), gbest(6));

% Plot convergence
figure;
plot(1:max_iter, cost_history, 'b-', 'LineWidth', 2);
xlabel('Iteration');
ylabel('Best Cost');
title('PSO Convergence');
grid on;
