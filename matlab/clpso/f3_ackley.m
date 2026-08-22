function fitness = f3_ackley(x)
    % f3: Ackley's Function
    % Range: [-32, 32]
    % Global minimum: f(0,...,0) = 0
    [dim, pop] = size(x);
    sum1 = sum(x.^2, 1);
    sum2 = sum(cos(2*pi*x), 1);
    fitness = -20 * exp(-0.2 * sqrt(sum1 / dim)) - exp(sum2 / dim) + 20 + exp(1);
end
