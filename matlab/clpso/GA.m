function [best_solution, best_fitness, convergence_curve] = GA(func_name, dim, lb, ub, max_iter, pop_size)
    % GA: Genetic Algorithm with Tournament Selection, SBX Crossover, 
    %     Polynomial Mutation, and Elitism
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
    
    % GA parameters
    cr = 0.8;      % crossover probability
    mr = 0.1;      % mutation probability
    eta_c = 20;    % SBX distribution index
    eta_m = 20;    % polynomial mutation distribution index
    
    % Initialize population
    pop = lb + (ub - lb) .* rand(dim, pop_size);
    fitness = feval(func_name, pop);
    
    [best_fitness, best_idx] = min(fitness);
    best_solution = pop(:, best_idx);
    convergence_curve = zeros(1, max_iter);
    
    for iter = 1:max_iter
        % === Selection: Tournament Selection (tournament size = 3) ===
        new_pop = zeros(dim, pop_size);
        for i = 1:pop_size
            idxs = randi(pop_size, 3, 1);
            [~, winner] = min(fitness(idxs));
            new_pop(:, i) = pop(:, idxs(winner));
        end
        pop = new_pop;
        
        % === Crossover: Simulated Binary Crossover (SBX) ===
        for i = 1:2:pop_size-1
            if rand < cr
                u = rand(dim, 1);
                beta = zeros(dim, 1);
                
                for j = 1:dim
                    if u(j) <= 0.5
                        beta(j) = (2 * u(j))^(1 / (eta_c + 1));
                    else
                        beta(j) = (1 / (2 * (1 - u(j))))^(1 / (eta_c + 1));
                    end
                end
                
                child1 = 0.5 * ((1 + beta) .* pop(:, i) + (1 - beta) .* pop(:, i+1));
                child2 = 0.5 * ((1 - beta) .* pop(:, i) + (1 + beta) .* pop(:, i+1));
                
                pop(:, i) = max(min(child1, ub), lb);
                pop(:, i+1) = max(min(child2, ub), lb);
            end
        end
        
        % === Mutation: Polynomial Mutation ===
        for i = 1:pop_size
            for j = 1:dim
                if rand < mr
                    r_mut = rand;
                    delta = 0;
                    if r_mut < 0.5
                        delta = (2 * r_mut)^(1 / (eta_m + 1)) - 1;
                    else
                        delta = 1 - (2 * (1 - r_mut))^(1 / (eta_m + 1));
                    end
                    pop(j, i) = pop(j, i) + delta * (ub - lb);
                end
            end
            pop(:, i) = max(min(pop(:, i), ub), lb);
        end
        
        % === Evaluate ===
        fitness = feval(func_name, pop);
        
        % === Elitism: keep best solution found so far ===
        [current_best, best_idx] = min(fitness);
        if current_best < best_fitness
            best_fitness = current_best;
            best_solution = pop(:, best_idx);
        end
        
        convergence_curve(iter) = best_fitness;
    end
end
