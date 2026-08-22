function [best_x, best_f, history] = sa(fun, dim, bounds, max_iter)
    lb = bounds(1, 1);
    ub = bounds(1, 2);

    x = lb + (ub - lb) * rand(1, dim);
    f = fun(x);

    best_x = x;
    best_f = f;

    T0 = 100;
    alpha = 0.95;
    T = T0;

    history = zeros(1, max_iter);

    for iter = 1:max_iter
        x_new = x + (ub - lb) * (2 * rand(1, dim) - 1) * 0.1;
        x_new = min(max(x_new, lb), ub);

        f_new = fun(x_new);
        delta = f_new - f;

        if delta < 0
            x = x_new;
            f = f_new;
        else
            p = exp(-delta / T);
            if rand < p
                x = x_new;
                f = f_new;
            end
        end

        if f < best_f
            best_f = f;
            best_x = x;
        end

        history(iter) = best_f;
        T = alpha * T;
    end
end
