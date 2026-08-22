function [best_solution, best_fitness, convergence_curve] = SA(func_name, dim, lb, ub, max_iter, pop_size)
    % SA: Simulated Annealing Algorithm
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
    
    % Initialize population
    x = lb + (ub - lb) .* rand(dim, pop_size);
    fitness = feval(func_name, x);
    
    % Initial temperature and cooling rate
    T0 = 1000;
    T = T0;
    alpha = 0.95;
    
    % Best solution tracking
    [best_fitness, best_idx] = min(fitness);
    best_solution = x(:, best_idx);
    convergence_curve = zeros(1, max_iter);
    
    for iter = 1:max_iter
        for i = 1:pop_size
            % Generate neighbor by small perturbation (scale with temperature)
            neighbor = x(:, i) + (ub - lb) / 10 .* randn(dim, 1) .* (T / T0);
            
            % Boundary check
            neighbor = max(min(neighbor, ub), lb);
            
            % Evaluate neighbor
            neighbor_fitness = feval(func_name, neighbor);
            
            % Metropolis acceptance criterion
            delta = neighbor_fitness - fitness(i);
            if delta < 0 || rand < exp(-delta / (T + eps))
                x(:, i) = neighbor;
                fitness(i) = neighbor_fitness;
            end
        end
        
        % Cool down (exponential cooling schedule)
        T = alpha * T;
        
        % Track best
        [current_best, best_idx] = min(fitness);
        if current_best < best_fitness
            best_fitness = current_best;
            best_solution = x(:, best_idx);
        end
        convergence_curve(iter) = best_fitness;
    end
end
