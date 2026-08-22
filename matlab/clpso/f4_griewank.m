function fitness = f4_griewank(x)
    % f4: Griewank's Function
    % Range: [-600, 600]
    % Global minimum: f(0,...,0) = 0
    [dim, pop] = size(x);
    sum1 = sum(x.^2, 1) / 4000;
    prod1 = ones(1, pop);
    for j = 1:dim
        prod1 = prod1 .* cos(x(j, :) / sqrt(j));
    end
    fitness = sum1 - prod1 + 1;
end
