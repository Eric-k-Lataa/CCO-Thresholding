% Iterador con dim fijo

Np = 50;
MaxGeneration = 1000;
dim = 3;

% Directorio de la carpeta con las imágenes
image_dir = 'C:\Users\DCEyC-W\Documents\DCCE\CCo-thresholding\Images';

% Obtener lista de archivos de imagen en la carpeta
image_files = dir(fullfile(image_dir, '*.jpg'));

% Inicializar celda para almacenar los resultados
results_cell = cell(length(image_files), 7);

% Iterar a través de las imágenes
for i = 1:length(image_files)
    % Cargar la imagen
    Im = imread(fullfile(image_dir, image_files(i).name));

    % Calcular Métricas adicionales
    % Llamar a la función Range Redistribution (RR) index
    [R]= RR(Im);
    % Llamar a la función entropy
    H = entropy(Im);

    % Inicializar vectores para almacenar los resultados de las 35 iteraciones
    fobj_values = zeros(35, 1);
    
    % Realizar 35 iteraciones de la función CCO
    for j = 1:35
        
        % Llamar a la función CCO
        [xbest, fobj, totalOrdenado, fT] = CCO(50, 1000, 3, Im);
        
        % Almacenar el valor de fobj
        fobj_values(j) = fobj;

        % Almacenar el valor de xbest
        %xbest_values(j) = xbest;
    end
    
    % Calcular el promedio y desviación estándar de fobj
    fobj_mean = mean(fobj_values);
    fobj_std = std(fobj_values);

    % Convertir Thresholds a una cadena de caracteres separada por comas
    xbest_str = num2str(xbest, '%d, ');
    
    % Agregar los resultados a la celda
    results_cell{i, 1} = image_files(i).name;
    results_cell{i, 2} = fobj_mean;
    results_cell{i, 3} = fobj_std;
    results_cell{i, 4} = xbest_str; % como seleccionar el mejor theshold?
    results_cell{i, 5} = R;
    results_cell{i, 6} = H;
end

% Crear la tabla a partir de la celda
results_table = cell2table(results_cell, 'VariableNames', {'Nombre_Imagen', 'Mean Fitness', 'Std Fitness', 'Thresholds', 'RR', 'Entropy' });

% Nombre del archivo Excel
excel_file = 'resultados.xlsx';

% Guardar los resultados en el archivo Excel
writetable(results_table, excel_file, 'Sheet', 'Resultados');

disp('Los resultados se han guardado en el archivo Excel.')