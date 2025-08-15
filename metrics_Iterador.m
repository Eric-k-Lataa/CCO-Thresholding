% Obtener la lista de archivos en las carpetas
im_image_dir = 'C:\Users\DCEyC-W\Documents\DCCE\Contraste y Segmentación Agentes\TB_original';
iout_image_dir = 'C:\Users\DCEyC-W\Documents\DCCE\Contraste y Segmentación Agentes\TB_agents_napp_T2';

% Obtener la lista de archivos en cada carpeta
im_files = dir(fullfile(im_image_dir, '*.jpg'));
iout_files = dir(fullfile(iout_image_dir, '*.jpg'));

% Crear una tabla para almacenar los resultados
results_table = table();

% Iterar sobre los archivos y ejecutar las pruebas
for i = 1:length(im_files)
    % Construir las rutas completas de las imágenes
    im_path = fullfile(im_image_dir, im_files(i).name);
    iout_path = fullfile(iout_image_dir, iout_files(i).name);

    % Comprobar que los nombres de archivo coincidan
    if ~strcmp(im_files(i).name, iout_files(i).name)
        fprintf('Los nombres de archivo no coinciden: %s, %s\n', im_files(i).name, iout_files(i).name);
        continue;
    end

    % Cargar las imágenes
    try
        Im = rgb2gray(imread(im_path));
        Im = im2double(Im);
        Iout = rgb2gray(imread(iout_path));
        Iout = im2double(Iout);
    catch
        fprintf('Error al cargar las imágenes: %s, %s\n', im_files(i).name, iout_files(i).name);
        continue;
    end

    % Calcular las métricas
    R_Im = RR(Im);
    R_Iout = RR(Iout);
    H_Im = entropy(Im);
    H_Iout = entropy(Iout);
    [SSIM, ~] = ssim(Im, Iout);
    [epi] = EPI(Im, Iout);
    [dB]=PSNR(Im, Iout);


    % Agregar los resultados a la tabla
    row_data = {im_files(i).name, R_Im, R_Iout, H_Im, H_Iout, SSIM, epi, dB};
    results_table = [results_table; cell2table(row_data, 'VariableNames', {'Nombre_Imagen', 'RR_I', 'RR_Ir', 'Entropy_I', 'Entropy_Ir', 'SSIM', 'EPI', 'PSNR'})];
end

% Guardar los resultados en el archivo Excel
excel_file = 'metrics.xlsx';
[~, sheet_name, ~] = fileparts(im_image_dir);
%writetable(results_table, excel_file, 'Sheet', 'metrics');
writetable(results_table, excel_file, 'Sheet',  sheet_name);

disp('Los resultados se han guardado en el archivo Excel.')