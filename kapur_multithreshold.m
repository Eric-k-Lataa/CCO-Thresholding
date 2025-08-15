function [Dt] = kapur_multithreshold(h, T)
    % h: Histograma normalizado (vector de 256 valores, suma = 1)
    % T: Vector de umbrales (entre 0 y 255, sin ordenar)
    % Retorna: Dt = -entropía total (para minimizar en algoritmos como CCO)

    L = 256;

    % Validaciones básicas
    if length(h) ~= L
        error('El histograma debe tener 256 elementos.');
    end
    if abs(sum(h) - 1) > 1e-6
        error('El histograma no está normalizado. Su suma debe ser 1.');
    end

    % Ordenar umbrales y añadir límites
    T = sort(T(:));
    limits = [0; T(:); L - 2];

    % Entropía total (suma de las entropías por clase)
    H_total = 0;
    for k = 1:length(limits) - 1
        start_idx = limits(k) + 1;  % MATLAB usa índices desde 1
        end_idx   = limits(k + 1) + 1;

        % Validación extra de seguridad
        end_idx = min(end_idx, length(h));

        % Probabilidades en la clase actual
        p = h(start_idx:end_idx);
        p_sum = sum(p);

        if p_sum > 0
            p = p / p_sum;
            p(p == 0) = [];  % Evitar log(0)
            Hk = -sum(p .* log(p));
        else
            Hk = 0;
        end

        H_total = H_total + Hk;
    end

    % Como objetivo de minimización (se puede omitir el negativo si se quiere maximizar)
    Dt = -H_total;
end