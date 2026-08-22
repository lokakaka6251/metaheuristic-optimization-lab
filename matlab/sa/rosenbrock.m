function f = rosenbrock(x)
    if size(x, 2) < 2
        error('Rosenbrock function requires at least 2 dimensions');
    end
    f = sum(100 * (x(:, 2:end) - x(:, 1:end-1).^2).^2 + (1 - x(:, 1:end-1)).^2, 2);
end
