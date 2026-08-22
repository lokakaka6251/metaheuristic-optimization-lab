function fitness = f7_noncont_rastrigin(x)
    % f7: Noncontinuous Rastrigin's Function
    % Range: [-5.12, 5.12]
    % Global minimum: f(0,...,0) = 0
    y = x;
    mask = abs(x) >= 0.5;
    y(mask) = round(2 * x(mask)) / 2;
    fitness = sum(y.^2 - 10*cos(2*pi*y) + 10, 1);
end
