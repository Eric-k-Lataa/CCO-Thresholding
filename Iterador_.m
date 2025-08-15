Np = 50;
MaxGeneration = 1000;

% Directorio de la carpeta con las imágenes
image_dir = 'K:\Programa Delfin\02-CCo-thresholding\Agents';

% Obtener lista de archivos de imagen en la carpeta
image_files = dir(fullfile(image_dir, '*.png'));

% Inicializar celda para almacenar los resultados
results_cell = cell(length(image_files) * 4, 5);
row_index = 1;

% Iterar a través de las imágenes
for i = 1:length(image_files)
    try
        % Cargar la imagen
        Im = imread(fullfile(image_dir, image_files(i).name));

        %imagen en formato de punto flotante
        %Im = im2double(Im);

        for d = 2:5
            % Inicializar vectores para almacenar los resultados de las 35 iteraciones
            fobj_values = zeros(1, 1);
            xbest_values = zeros(1, d);

            % Realizar 35 iteraciones de la función CCO
            for j = 1:1
                % Llamar a la función CCO
                [xbest, fobj, totalOrdenado, fT, Iout] = CCO(Np, MaxGeneration, d, Im);

                % Almacenar el valor de fobj y xbest
                fobj_values(j) = fobj;
                xbest_values(j, :) = xbest;

                % Crear carpeta de salida si no existe
                output_folder = 'K:\Programa Delfin\02-CCo-thresholding\Seg';
                if ~exist(output_folder, 'dir')
                    mkdir(output_folder);
                end

                % Crear nombre único para cada imagen segmentada
                nombre_imagen = image_files(i).name;
                [~, base_name, ext] = fileparts(nombre_imagen);
                nombre_salida = sprintf('%s_n%d%s', base_name, d, ext);
                ruta_salida = fullfile(output_folder, nombre_salida);

                %Guardar imagen segmentada
                imwrite(Iout, ruta_salida);
            end

            % Calcular el promedio y desviación estándar de fobj
            fobj_mean = mean(fobj_values);
            fobj_std = std(fobj_values);

            % Encontrar el mejor threshold (índice del valor mínimo de fobj_values)
            [~, best_idx] = min(fobj_values);
            best_xbest = xbest_values(best_idx, :);

            % Convertir Thresholds a una cadena de caracteres separada por comas
            best_xbest_str = num2str(best_xbest, ', %d');

            % Agregar los resultados a la celda
            results_cell{row_index, 1} = image_files(i).name; %Nombre_Imagen
            results_cell{row_index, 2} = d; %n
            results_cell{row_index, 3} = fobj_mean; %Mean Fitness
            results_cell{row_index, 4} = fobj_std; %Std Fitness
            results_cell{row_index, 5} = best_xbest_str; %Thresholds
            row_index = row_index + 1;
        end
    catch ME
        disp(['Error processing file: ', image_files(i).name]);
        disp(ME.message);
    end
end

% Crear la tabla a partir de la celda
results_table = cell2table(results_cell, 'VariableNames', {'Nombre_Imagen', 'n', 'Mean Fitness', 'Std Fitness', 'Thresholds'});

% Nombre del archivo Excel
excel_file = 'noimporta.xlsx';
[~, folder_name, ~] = fileparts(image_dir);

% Limpiar y recortar nombre a 31 caracteres válidos
sheet_name = regexprep(folder_name, '[:\\/?*\[\]]', '');
sheet_name = sheet_name(1:min(end, 31));
writetable(results_table, excel_file, 'Sheet',  sheet_name);

disp('Los resultados se han guardado en el archivo Excel.')