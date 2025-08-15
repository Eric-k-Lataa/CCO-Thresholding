Np = 50;
MaxGeneration = 1000;
runs = 15;

% Carpeta con imágenes
image_dir = 'K:\Programa Delfin\images pulmonary-chest-xray-abnormalities';
image_files = dir(fullfile(image_dir, '*.png'));

% Celda para guardar resultados detallados
detailed_fitness = {};

for i = 1:length(image_files)
    try
        Im = imread(fullfile(image_dir, image_files(i).name));
        if size(Im, 3) == 3
            Im = rgb2gray(Im);
        end

        for d = 2:5
            for r = 1:runs
                [xbest, fobj, ~, ~, ~] = CCO(Np, MaxGeneration, d, Im);

                % Guardar fitness individual
                detailed_fitness(end+1, :) = {image_files(i).name, d, r, fobj};
            end
        end

    catch ME
        fprintf('❌ Error con %s: %s\n', image_files(i).name, ME.message);
    end
end

% Convertir a tabla y guardar en Excel
detailed_table = cell2table(detailed_fitness, ...
    'VariableNames', {'Nombre_Imagen', 'n', 'Iteracion', 'Fitness'});

% Guardar Excel
excel_file = 'kapur-entropy-CCO-fitness.xlsx';
[~, folder_name, ~] = fileparts(image_dir);
sheet_name = regexprep(folder_name, '[:\\/?*\[\]]', '');
sheet_name = sheet_name(1:min(end, 31));

writetable(detailed_table, excel_file, 'Sheet', sheet_name);
disp('✅ Tabla de fitness detallada guardada correctamente.');
