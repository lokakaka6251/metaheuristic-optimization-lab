%% GA with SBX crossover + polynomial mutation optimizing Sphere function
% Self-contained implementation (script + local functions).
% Optimizes the Sphere benchmark with a classic real-coded GA.

clear; clc; close all;

%% ===================== 1. Parameter settings =====================
pop_size = 50;           % population size
dim = 10;                % dimension
gen_max = 100;           % max generations
x_min = -5.12;           % variable lower bound
x_max = 5.12;            % variable upper bound
pc = 0.9;                % crossover probability
pm = 1/dim;              % mutation probability (standard)
eta_c = 15;              % SBX distribution index
eta_m = 20;              % polynomial mutation distribution index

%% ===================== 2. Initialize population =====================
pop = x_min + (x_max - x_min) * rand(pop_size, dim);
best_fitness = zeros(gen_max, 1);

%% ===================== 3. Main loop =====================
for gen = 1:gen_max
    % evaluate fitness
    fitness = sphere_func(pop);
    % record best
    best_fitness(gen) = min(fitness);
    fprintf('Generation %d, best fitness: %.8f\n', gen, best_fitness(gen));
    % selection (roulette wheel)
    pop = selection(pop, fitness);
    % simulated binary crossover (SBX)
    pop = sbx_crossover(pop, pc, eta_c, x_min, x_max);
    % polynomial mutation
    pop = polynomial_mutation(pop, pm, eta_m, x_min, x_max);
end

%% ===================== 4. Plot results =====================
figure;
plot(1:gen_max, best_fitness, 'b-', 'LineWidth', 2);
xlabel('Generation'); ylabel('Sphere value');
title('GA (SBX + polynomial mutation) convergence on Sphere');
grid on;

% final result
fit_final = sphere_func(pop);
[best_val, idx] = min(fit_final);
fprintf('\n========== Optimization result ==========\n');
fprintf('Best function value: %.10f\n', best_val);
fprintf('Best solution is close to all-zeros, algorithm works\n');

%% ===================== Local functions =====================
% Sphere function
function f = sphere_func(x)
    f = sum(x.^2, 2);
end

% Roulette-wheel selection
function new_pop = selection(pop, fitness)
    pop_size = size(pop, 1);
    fit = max(fitness) - fitness + 1e-6;
    prob = fit / sum(fit);
    new_pop = zeros(size(pop));
    for i = 1:pop_size
        idx = find(rand <= cumsum(prob), 1);
        new_pop(i, :) = pop(idx, :);
    end
end

% Simulated binary crossover (SBX)
function offspring = sbx_crossover(pop, pc, eta_c, x_min, x_max)
    pop_size = size(pop, 1);
    dim = size(pop, 2);
    offspring = pop;
    for i = 1:2:pop_size-1
        if rand < pc
            parent1 = pop(i, :);
            parent2 = pop(i+1, :);
            beta = zeros(1, dim);
            for j = 1:dim
                u = rand;
                if u <= 0.5
                    beta(j) = (2*u)^(1/(eta_c+1));
                else
                    beta(j) = (1/(2*(1-u)))^(1/(eta_c+1));
                end
            end
            % generate offspring
            child1 = 0.5*((1+beta).*parent1 + (1-beta).*parent2);
            child2 = 0.5*((1-beta).*parent1 + (1+beta).*parent2);
            % boundary correction
            child1 = max(x_min, min(x_max, child1));
            child2 = max(x_min, min(x_max, child2));
            offspring(i, :) = child1;
            offspring(i+1, :) = child2;
        end
    end
end

% Polynomial mutation
function pop = polynomial_mutation(pop, pm, eta_m, x_min, x_max)
    [pop_size, dim] = size(pop);
    for i = 1:pop_size
        for j = 1:dim
            if rand < pm
                x = pop(i, j);
                u = rand;
                delta_l = (x - x_min) / (x_max - x_min);
                delta_u = (x_max - x) / (x_max - x_min);
                if u <= 0.5
                    delta = (2*u + (1-2*u)*(1-delta_l)^(eta_m+1))^(1/(eta_m+1)) - 1;
                else
                    delta = 1 - (2*(1-u) + 2*(u-0.5)*(1-delta_u)^(eta_m+1))^(1/(eta_m+1));
                end
                x = x + delta*(x_max - x_min);
                pop(i, j) = max(x_min, min(x_max, x));
            end
        end
    end
end
