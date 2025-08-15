% Archivos de entrada
file_FO1 = 'K:\Programa Delfin\02-imagenes-kapur\metrics_kapur-entropy.xlsx';  % Función objetivo 1
file_FO2 = 'K:\Programa Delfin\04-imagenes-emo-kapur\metrics_emo-Kapur.xlsx';  % Función objetivo 2

% Leer datos
data_FO1 = readtable(file_FO1);
data_FO2 = readtable(file_FO2);

% Lista de métricas a evaluar
metricas = {'SSIM', 'FSIM', 'PSNR'};

% Obtener imágenes y valores únicos de umbrales
imagenes = unique(data_FO1.Original);
valores_d = unique(data_FO1.d);

% Archivo de salida
archivo_salida = 'Wilcoxon_FO1_vs_FO2_3.xlsx';

% Eliminar archivo previo si existe
if isfile(archivo_salida)
    delete(archivo_salida);
end

% Bucle para cada métrica
for m = 1:length(metricas)
    metrica = metricas{m};
    results = {};

    for i = 1:length(imagenes)
        nombre_img = imagenes{i};

        for d = valores_d'
            filtro_fo1 = strcmp(data_FO1.Original, nombre_img) & data_FO1.d == d;
            filtro_fo2 = strcmp(data_FO2.Original, nombre_img) & data_FO2.d == d;

            if sum(filtro_fo1) == 0 || sum(filtro_fo2) == 0
                continue;
            end

            vals_FO1 = data_FO1.(metrica)(filtro_fo1);
            vals_FO2 = data_FO2.(metrica)(filtro_fo2);

            [p, ~] = ranksum(vals_FO1, vals_FO2);
            resultado = ternary(p < 0.05, 'Significativa', 'No significativa');

            med_FO1 = median(vals_FO1);
            med_FO2 = median(vals_FO2);

            if p < 0.05
                if med_FO1 > med_FO2
                    favorece = 'FO1';
                elseif med_FO1 < med_FO2
                    favorece = 'FO2';
                else
                    favorece = 'Igual';
                end
            else
                favorece = '-';
            end

            results(end+1, :) = {nombre_img, d, p, resultado, favorece};
        end
    end

    % Convertir a tabla y guardar en hoja correspondiente
    tabla_final = cell2table(results, ...
        'VariableNames', {'Image', 'nTh', 'p_value', 'Result', 'Favorece'});

    writetable(tabla_final, archivo_salida, 'Sheet', metrica);
    fprintf('✅ Hoja "%s" guardada en %s\n', metrica, archivo_salida);
end

% Función ternaria auxiliar
function out = ternary(cond, val_true, val_false)
    if cond
        out = val_true;
    else
        out = val_false;
    end
end
