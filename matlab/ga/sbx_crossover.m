function offspring = sbx_crossover(pop, pc, eta_c, x_min, x_max)
    pop_size = size(pop,1);
    dim = size(pop,2);
    offspring = pop;
    
    for i = 1:2:pop_size-1
        if rand < pc
            parent1 = pop(i,:);
            parent2 = pop(i+1,:);
            
            beta = zeros(1,dim);
            for j = 1:dim
                u = rand;
                if u <= 0.5
                    beta(j) = (2*u)^(1/(eta_c+1));
                else
                    beta(j) = (1/(2*(1-u)))^(1/(eta_c+1));
                end
            end
            
            % 产生子代
            child1 = 0.5*((1+beta).*parent1 + (1-beta).*parent2);
            child2 = 0.5*((1-beta).*parent1 + (1+beta).*parent2);
            
            % 越界修正
            child1 = max(x_min, min(x_max, child1));
            child2 = max(x_min, min(x_max, child2));
            
            offspring(i,:) = child1;
            offspring(i+1,:) = child2;
        end
    end
end
