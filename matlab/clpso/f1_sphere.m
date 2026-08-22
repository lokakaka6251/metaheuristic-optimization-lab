function fitness = f1_sphere(x)
    % f1: Sphere Function
    % Range: [-100, 100]
    % Global minimum: f(0,...,0) = 0
    % Input: x - column vector or matrix of size (dim x pop_size)
    % Output: fitness - row vector of fitness values
    fitness = sum(x.^2, 1);
end
