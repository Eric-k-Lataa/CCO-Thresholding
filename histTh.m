xbest = [37 138]
Im = imread('TB_original\MCUCXR_0055_0.png');
[n_count, ~] = imhist(Im(:,:));
figure 
plot([1:256],n_count)
hold on
stem(xbest,max(n_count)*ones(size(xbest)));

 %Prueba de visualización
 % Histograma en gris claro sin borde
figure;
bar(0:255, n_count, 'FaceColor', [0.2314, 0.6980, 0], 'EdgeColor', 'none');
hold on;

% Límite superior para las líneas de umbral
ymax = max(n_count);
colors = lines(length(xbest));  % Paleta de colores distintos

% Dibujar líneas verticales para cada umbral con color distinto y etiquetas
for i = 1:length(xbest)
    xline(xbest(i), '--', ['T' num2str(i) ' = ' num2str(xbest(i))], ...
        'Color', colors(i,:), ...
        'LabelVerticalAlignment', 'bottom', ...
        'LabelHorizontalAlignment', 'center', ...
        'FontSize', 10);
end
grid on;