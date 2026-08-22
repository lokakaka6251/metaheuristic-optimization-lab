function pop = polynomial_mutation(pop, pm, eta_m, x_min, x_max)
    [pop_size, dim] = size(pop);
    for i = 1:pop_size
        for j = 1:dim
            if rand < pm
                x = pop(i,j);
                u = rand;
                delta_l = (x - x_min)/(x_max - x_min);
                delta_u = (x_max - x)/(x_max - x_min);
                
                if u <= 0.5
                    delta = (2*u + (1-2*u)*(1-delta_l)^(eta_m+1))^(1/(eta_m+1)) - 1;
                else
                    delta = 1 - (2*(1-u) + 2*(u-0.5)*(1-delta_u)^(eta_m+1))^(1/(eta_m+1));
                end
                
                x = x + delta*(x_max - x_min);
                pop(i,j) = max(x_min, min(x_max, x));
            end
        end
    end
end
