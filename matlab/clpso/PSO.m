function [best_solution, best_fitness, convergence_curve] = PSO(func_name, dim, lb, ub, max_iter, pop_size)
    % PSO: Particle Swarm Optimization (Standard PSO with inertia weight)
    % Inputs:
    %   func_name - function handle
    %   dim - dimension
    %   lb, ub - lower and upper bounds (scalars)
    %   max_iter - maximum iterations
    %   pop_size - population size
    % Outputs:
    %   best_solution - best solution found
    %   best_fitness - best fitness value
    %   convergence_curve - convergence history
    
    % PSO parameters
    w_start = 0.9;    % initial inertia weight
    w_end = 0.4;      % final inertia weight
    c1 = 2;           % cognitive acceleration coefficient
    c2 = 2;           % social acceleration coefficient
    Vmax = 0.2 * (ub - lb);  % maximum velocity
    
    % Initialize population
    x = lb + (ub - lb) .* rand(dim, pop_size);
    v = -Vmax + 2 * Vmax .* rand(dim, pop_size);
    
    % Evaluate initial population
    fitness = feval(func_name, x);
    
    % Personal best
    pbest = x;
    pbest_fitness = fitness;
    
    % Global best
    [best_fitness, gbest_idx] = min(fitness);
    best_solution = x(:, gbest_idx);
    
    convergence_curve = zeros(1, max_iter);
    
    for iter = 1:max_iter
        % Linearly decreasing inertia weight
        w = w_start - (w_start - w_end) * iter / max_iter;
        
        for i = 1:pop_size
            r1 = rand(dim, 1);
            r2 = rand(dim, 1);
            
            % Velocity update
            v(:, i) = w * v(:, i) + ...
                      c1 * r1 .* (pbest(:, i) - x(:, i)) + ...
                      c2 * r2 .* (best_solution - x(:, i));
            
            % Velocity clamping
            v(:, i) = max(min(v(:, i), Vmax), -Vmax);
            
            % Position update
            x(:, i) = x(:, i) + v(:, i);
            
            % Boundary enforcement
            x(:, i) = max(min(x(:, i), ub), lb);
        end
        
        % Evaluate
        fitness = feval(func_name, x);
        
        % Update personal best
        improved = fitness < pbest_fitness;
        pbest(:, improved) = x(:, improved);
        pbest_fitness(improved) = fitness(improved);
        
        % Update global best
        [current_best, gbest_idx] = min(pbest_fitness);
        if current_best < best_fitness
            best_fitness = current_best;
            best_solution = pbest(:, gbest_idx);
        end
        
        convergence_curve(iter) = best_fitness;
    end
end
