% =============================
% COMPARACIÓN DE OPTIMIZADORES
% Prueba de Wilcoxon + Boxplot
% =============================

% Archivos de entrada
archivoA = 'K:\Programa Delfin\Prueba de Wilcoxon\cco-fitness-CE.xlsx';
archivoB = 'K:\Programa Delfin\Prueba de Wilcoxon\emo-fitness-CE.xlsx';

% =============================
% COMPARACIÓN DE OPTIMIZADORES
% Prueba de Wilcoxon + Boxplot
% =============================

tablaA = readtable(archivoA, 'Sheet', 'images');
tablaB = readtable(archivoB, 'Sheet', 'images');

% ✅ Validar que las tablas contienen la columna 'Fitness'
if ~ismember('Fitness', tablaA.Properties.VariableNames) || ...
   ~ismember('Fitness', tablaB.Properties.VariableNames)
    error('Ambos archivos deben tener la columna "Fitness".');
end

% 📊 Extraer la columna de fitness
fitness_A = tablaA.Fitness;
fitness_B = tablaB.Fitness;

% 🧪 PASO 2: Prueba de Wilcoxon (signed-rank test)
[p,h,stats] = signrank(fitness_A, fitness_B);

% 📝 Mostrar resultados
fprintf('\n--- RESULTADOS DE LA PRUEBA DE WILCOXON ---\n');
fprintf('Valor p: %.5f\n', p);
fprintf('Hipótesis rechazada (h): %d\n', h);
disp('Estadísticas adicionales:');
disp(stats);

% Datos combinados para boxplot
fitness = [fitness_A; fitness_B];
grupo = [repmat({'Optimizador CCO'}, length(fitness_A), 1); repmat({'Optimizador EMO'}, length(fitness_B), 1)];

figure('Color','w','Position',[100 100 600 450]); % Fondo blanco, tamaño adecuado

% Boxplot con color personalizado (grises)
boxColors = [0.2 0.2 0.2; 0.6 0.6 0.6]; % Dos tonos de gris

h = boxplot(fitness, grupo, ...
    'Colors', boxColors, ...
    'Symbol','o', ...              % Símbolo para outliers
    'OutlierSize',4, ...
    'Whisker',1.5);

% Cambiar grosor de líneas del boxplot para mejor visibilidad
set(h,'LineWidth',1.2)

% Mejorar fuente y tamaño de texto
set(gca, 'FontName', 'Arial', 'FontSize', 12);

% Títulos y etiquetas más claros
title('Comparación de Distribución de Fitness por Optimizador', 'FontWeight','bold', 'FontSize', 14);
ylabel('Fitness', 'FontSize', 13);
xlabel('Optimizador', 'FontSize', 13);

% Activar rejilla sutil para facilitar lectura
grid on;
ax = gca;
ax.GridAlpha = 0.3; % Transparencia de la rejilla
ax.XGrid = 'off';   % Solo rejilla horizontal

% Agregar valor p en el gráfico
text(1.5, max(fitness)*0.95, sprintf('p = %.3e', p), ...
    'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

% Opcional: añadir líneas de referencia para medias o medianas
hold on;
meds = grpstats(fitness, grupo, 'median');
plot(1:2, meds, 'kd-', 'LineWidth', 1.5, 'MarkerSize', 8, 'MarkerFaceColor', 'k');
legend({'Mediana'}, 'Location', 'northeast');

hold off;