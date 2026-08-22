function new_pop = selection(pop, fitness)
    pop_size = size(pop,1);
    fit = max(fitness) - fitness + 1e-6;
    prob = fit / sum(fit);
    new_pop = zeros(size(pop));
    for i = 1:pop_size
        idx = find(rand <= cumsum(prob), 1);
        new_pop(i,:) = pop(idx,:);
    end
end
