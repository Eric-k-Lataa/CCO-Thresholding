% Rango de umbrales
t1 = linspace(0, 255, 200);
t2 = linspace(0, 255, 200);
[T1, T2] = meshgrid(t1, t2);

% Definir una función simulada de aptitud (ej. entropía cruzada)
% El mínimo está alrededor de (100, 180)
Z = (T1 - 100).^2 + (T2 - 180).^2 + 50 * sin(0.1 * T1) .* cos(0.1 * T2);

% Crear el gráfico de superficie
figure;
surf(T1, T2, Z, 'EdgeColor', 'none');
colormap('jet'); % Requiere MATLAB R2023a+ o usar otro colormap disponible
title('Paisaje de Aptitud en Segmentación con Dos Umbrales', 'FontSize', 14);
xlabel('Umbral 1', 'FontSize', 12);
ylabel('Umbral 2', 'FontSize', 12);
zlabel('Valor de Aptitud', 'FontSize', 12);
colorbar;
