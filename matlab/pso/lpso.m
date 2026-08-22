function [gbest, gbest_val, iter_history] = lpso(obj_func, dim, bounds, max_iter, swarm_size)
    if nargin < 5
        swarm_size = 30;
    end
    if nargin < 4
        max_iter = 100;
    end
    
    lb = bounds(:, 1);
    ub = bounds(:, 2);
    
    X = rand(swarm_size, dim);
    for i = 1:dim
        X(:, i) = lb(i) + (ub(i) - lb(i)) * X(:, i);
    end
    V = zeros(swarm_size, dim);
    
    pbest = X;
    pbest_val = arrayfun(@(i) obj_func(X(i, :)), 1:swarm_size);
    
    [gbest_val, gbest_idx] = min(pbest_val);
    gbest = pbest(gbest_idx, :);
    
    iter_history = zeros(max_iter, 1);
    
    for iter = 1:max_iter
        w = 0.9 - 0.4 * (iter / max_iter);
        c1 = 2.0 - 1.0 * (iter / max_iter);
        c2 = 0.5 + 1.0 * (iter / max_iter);
        
        r1 = rand(swarm_size, dim);
        r2 = rand(swarm_size, dim);
        
        V = w * V + c1 * r1 .* (pbest - X) + c2 * r2 .* (gbest - X);
        
        X = X + V;
        for i = 1:dim
            X(:, i) = max(X(:, i), lb(i));
            X(:, i) = min(X(:, i), ub(i));
        end
        
        current_vals = arrayfun(@(i) obj_func(X(i, :)), 1:swarm_size);
        
        update_mask = current_vals < pbest_val;
        pbest(update_mask, :) = X(update_mask, :);
        pbest_val(update_mask) = current_vals(update_mask);
        
        [new_gbest_val, new_gbest_idx] = min(pbest_val);
        if new_gbest_val < gbest_val
            gbest_val = new_gbest_val;
            gbest = pbest(new_gbest_idx, :);
        end
        
        iter_history(iter) = gbest_val;
    end
end