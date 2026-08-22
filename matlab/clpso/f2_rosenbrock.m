function fitness = f2_rosenbrock(x)
    % f2: Rosenbrock's Function - Vectorized
    % Range: [-30, 30]
    % Global minimum: f(1,...,1) = 0
    [dim, pop] = size(x);
    x1 = x(1:end-1, :);
    x2 = x(2:end, :);
    f = 100 * (x2 - x1.^2).^2 + (x1 - 1).^2;
    fitness = sum(f, 1);
end
