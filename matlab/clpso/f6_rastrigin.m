function fitness = f6_rastrigin(x)
    % f6: Rastrigin's Function
    % Range: [-5.12, 5.12]
    % Global minimum: f(0,...,0) = 0
    fitness = sum(x.^2 - 10*cos(2*pi*x) + 10, 1);
end
