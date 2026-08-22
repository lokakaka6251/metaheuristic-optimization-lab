function [best_solution, best_fitness, convergence_curve] = CLPSO(func_name, dim, lb, ub, max_iter, pop_size)
    % CLPSO: Comprehensive Learning Particle Swarm Optimizer
    % Based on: Liang J J, Qin A K, Suganthan P N, et al.
    % "Comprehensive learning particle swarm optimizer for global
    %  optimization of multimodal functions."
    % IEEE Transactions on Evolutionary Computation, 2006, 10(3): 281-295.
    %
    % Inputs:
    %   func_name - function handle
    %   dim      - problem dimension
    %   lb, ub   - lower and upper bounds (scalars)
    %   max_iter - maximum iterations
    %   pop_size - population size
    %
    % Outputs:
    %   best_solution     - best solution found
    %   best_fitness      - best fitness value
    %   convergence_curve - convergence history over iterations
    
    % ============================================================
    % Parameter Settings (following the CLPSO paper)
    % ============================================================
    w_max = 0.9;            % maximum inertia weight
    w_min = 0.4;            % minimum inertia weight
    c = 1.49445;            % acceleration constant (c1=c2 in standard PSO)
    m_refresh = 7;          % refreshing gap (Section III-E, Fig. 7)
    Vmax = 0.2 * (ub - lb); % maximum velocity
    
    % ============================================================
    % Learning Probability Pc for each particle
    % Equation (10): Pc_i = 0.05 + 0.45 * (exp(10*(i-1)/(pop_size-1)) - 1) / (exp(10) - 1)
    % ============================================================
    Pc = zeros(1, pop_size);
    for i = 1:pop_size
        Pc(i) = 0.05 + 0.45 * (exp(10*(i-1)/(pop_size-1)) - 1) / (exp(10) - 1);
    end
    
    % ============================================================
    % Initialize Population
    % ============================================================
    x = lb + (ub - lb) .* rand(dim, pop_size);
    v = -Vmax + 2 * Vmax .* rand(dim, pop_size);
    
    % Evaluate fitness (minimization)
    fitness = feval(func_name, x);
    % For CLPSO tournament selection: larger fitness = better
    % So we negate the minimization objective
    fit_for_selection = -fitness;
    
    % Personal best
    pbest = x;
    pbest_fitness = fitness;
    pbest_fit_select = fit_for_selection;
    
    % Global best
    [best_fitness, gbest_idx] = min(fitness);
    best_solution = x(:, gbest_idx);
    
    % ============================================================
    % Initialize Exemplar Indices fi(d, i)
    % fi(d, i) = which particle's pbest particle i's dimension d learns from
    % ============================================================
    fi = zeros(dim, pop_size);
    for i = 1:pop_size
        for d = 1:dim
            if rand > Pc(i)
                fi(d, i) = i;  % learn from own pbest
            else
                % Tournament selection: pick 2 random candidates (excluding i)
                candidates = setdiff(1:pop_size, i);
                idx1 = candidates(randi(length(candidates)));
                idx2 = candidates(randi(length(candidates)));
                % Select the better one (larger fit_for_selection)
                if pbest_fit_select(idx1) > pbest_fit_select(idx2)
                    fi(d, i) = idx1;
                else
                    fi(d, i) = idx2;
                end
            end
        end
        % Ensure at least one dimension learns from another particle
        if all(fi(:, i) == i)
            d_rand = randi(dim);
            candidates = setdiff(1:pop_size, i);
            idx1 = candidates(randi(length(candidates)));
            idx2 = candidates(randi(length(candidates)));
            if pbest_fit_select(idx1) > pbest_fit_select(idx2)
                fi(d_rand, i) = idx1;
            else
                fi(d_rand, i) = idx2;
            end
        end
    end
    
    % Stagnation counter (flag when particle hasn't improved for m_refresh generations)
    stagnate_count = zeros(1, pop_size);
    
    convergence_curve = zeros(1, max_iter);
    
    % ============================================================
    % Main Loop
    % ============================================================
    for iter = 1:max_iter
        % Update inertia weight (linearly decreasing)
        w = w_max - (w_max - w_min) * iter / max_iter;
        
        % Update each particle
        for i = 1:pop_size
            % Velocity update using comprehensive learning strategy
            % Equation (5): v_i^d = w * v_i^d + c * rand * (pbest_{fi(d)}^d - x_i^d)
            for d = 1:dim
                v(d, i) = w * v(d, i) + c * rand * (pbest(d, fi(d, i)) - x(d, i));
            end
            
            % Velocity clamping
            v(:, i) = max(min(v(:, i), Vmax), -Vmax);
            
            % Position update
            x(:, i) = x(:, i) + v(:, i);
            
            % Boundary enforcement (reflect back into range)
            x(:, i) = max(min(x(:, i), ub), lb);
        end
        
        % Evaluate all particles
        new_fitness = feval(func_name, x);
        new_fit_select = -new_fitness;
        
        % Update personal best and stagnation counter
        for i = 1:pop_size
            if new_fitness(i) < pbest_fitness(i)
                pbest(:, i) = x(:, i);
                pbest_fitness(i) = new_fitness(i);
                pbest_fit_select(i) = new_fit_select(i);
                stagnate_count(i) = 0;
            else
                stagnate_count(i) = stagnate_count(i) + 1;
            end
        end
        
        % Update global best
        [current_best, gbest_idx] = min(pbest_fitness);
        if current_best < best_fitness
            best_fitness = current_best;
            best_solution = pbest(:, gbest_idx);
        end
        
        convergence_curve(iter) = best_fitness;
        
        % ============================================================
        % Refresh Exemplars for Stagnating Particles
        % When stagnate_count >= m_refresh, reassign fi for that particle
        % ============================================================
        for i = 1:pop_size
            if stagnate_count(i) >= m_refresh
                stagnate_count(i) = 0;
                for d = 1:dim
                    if rand > Pc(i)
                        fi(d, i) = i;
                    else
                        candidates = setdiff(1:pop_size, i);
                        idx1 = candidates(randi(length(candidates)));
                        idx2 = candidates(randi(length(candidates)));
                        if pbest_fit_select(idx1) > pbest_fit_select(idx2)
                            fi(d, i) = idx1;
                        else
                            fi(d, i) = idx2;
                        end
                    end
                end
                % Ensure at least one dimension learns from another particle
                if all(fi(:, i) == i)
                    d_rand = randi(dim);
                    candidates = setdiff(1:pop_size, i);
                    idx1 = candidates(randi(length(candidates)));
                    idx2 = candidates(randi(length(candidates)));
                    if pbest_fit_select(idx1) > pbest_fit_select(idx2)
                        fi(d_rand, i) = idx1;
                    else
                        fi(d_rand, i) = idx2;
                    end
                end
            end
        end
    end
end
