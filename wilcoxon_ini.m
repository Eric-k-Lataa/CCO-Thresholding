% Cargar datos desde Excel
%file_opt1 = 'K:\Programa Delfin\Prueba de Wilcoxon\cco-fitness-CE.xlsx';
%file_opt2 = 'K:\Programa Delfin\Prueba de Wilcoxon\emo-fitness-CE.xlsx';
file_opt1 = 'K:\Programa Delfin\Prueba de Wilcoxon\cco-fitness-kapur.xlsx';
file_opt2 = 'K:\Programa Delfin\Prueba de Wilcoxon\emo-fitness-kapur.xlsx';

data_opt1 = readtable(file_opt1, 'Sheet', 'images');
data_opt2 = readtable(file_opt2, 'Sheet', 'images');

% Lista de métricas a evaluar
metricas = {'Fitness'};  % En este caso, entropía cruzada

% Extraer nombres únicos de imágenes y valores de dimensión
imagenes = unique(data_opt1.Nombre_Imagen);
dimensiones = unique(data_opt1.n);

% Inicializar tabla de resultados
resultados = table('Size', [0 5], ...
    'VariableTypes', {'string', 'double', 'string', 'double', 'string'}, ...
    'VariableNames', {'Imagen', 'Dimension', 'Metrica', 'P_Valor', 'Resultado'});

% Iterar por cada imagen
for i = 1:length(imagenes)
    nombre_img = imagenes{i};
    fprintf('\n📷 Imagen: %s\n', nombre_img);
    
    for m = 1:length(metricas)
        metrica = metricas{m};
        
        for d = dimensiones'
            % Filtrar datos por nombre de imagen y dimensión
            filtro_opt1 = strcmp(data_opt1.Nombre_Imagen, nombre_img) & data_opt1.n == d;
            filtro_opt2 = strcmp(data_opt2.Nombre_Imagen, nombre_img) & data_opt2.n == d;
            
            if sum(filtro_opt1) == 0 || sum(filtro_opt2) == 0
                continue;
            end
            
            valores_opt1 = data_opt1.(metrica)(filtro_opt1);
            valores_opt2 = data_opt2.(metrica)(filtro_opt2);
            
            if length(valores_opt1) ~= length(valores_opt2)
                warning('⚠ Diferencia de longitud en %s, d = %d', nombre_img, d);
                continue;
            end
            
            % Prueba estadística de Wilcoxon
            [p, h, ~] = signrank(valores_opt2, valores_opt1);
            
            if h == 0
                resultado_txt = '↔ Sin diferencia significativa';
            elseif median(valores_opt2) < median(valores_opt1)
                resultado_txt = '↑ Opt2 mejor (menor entropía)';
            else
                resultado_txt = '↓ Opt1 mejor (menor entropía)';
            end
            
            fprintf('  d = %d → p = %.4f → %s\n', d, p, resultado_txt);

            % Guardar en la tabla
            nueva_fila = {nombre_img, d, metrica, p, resultado_txt};
            resultados = [resultados; nueva_fila];
        end
    end
end

% Guardar resultados en archivo Excel
%archivo_salida = 'K:\Programa Delfin\Prueba de Wilcoxon\resultados-CE.xlsx';
%archivo_salida = 'K:\Programa Delfin\Prueba de Wilcoxon\resultados-KE.xlsx';
archivo_salida = 'noimporta.xlsx';
writetable(resultados, archivo_salida);

fprintf('\n✅ Resultados exportados a:\n%s\n', archivo_salida);
