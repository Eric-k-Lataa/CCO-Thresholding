% Rutas de carpetas
original_dir = 'K:\Programa Delfin\02-CCo-thresholding\TB_original';
% segmentada_dir = 'K:\Programa Delfin\01-imagenes-cross-entropy\TB_segmentada';
% segmentada_dir = 'K:\Programa Delfin\02-imagenes-kapur\TB_segmentada';
% segmentada_dir = 'K:\Programa Delfin\03-imagenes-emo-CE\TB_segmentada';
segmentada_dir = 'K:\Programa Delfin\04-imagenes-emo-kapur\TB_segmentada';

% Obtener todas las imágenes segmentadas
seg_files = dir(fullfile(segmentada_dir, '*.png'));

% Tabla de resultados
results_table = table();

% Iterar sobre las imágenes segmentadas
for i = 1:length(seg_files)
    seg_name = seg_files(i).name;

    % Extraer el nombre base original antes del "_d"
    parts = split(seg_name, '_d');
    base_name = [parts{1}, '.png'];
    original_path = fullfile(original_dir, base_name);

    % Verificar que la imagen original exista
    if ~exist(original_path, 'file')
        fprintf('No se encontró la imagen original: %s\n', base_name);
        continue;
    end

    % Cargar imágenes
    try
        Im = im2double(rgb2gray(imread(original_path)));
        Iout = im2double(imread(fullfile(segmentada_dir, seg_name)));
    catch
        fprintf('Error al cargar: %s o %s\n', base_name, seg_name);
        continue;
    end

    % Calcular métricas
    try
        R_Im = RR(Im);
        R_Iout = RR(Iout);
        H_Im = entropy(Im);
        H_Iout = entropy(Iout);
        [SSIM, ~] = ssim(Im, Iout);
        epi = EPI(Im, Iout);
        dB = PSNR(Im, Iout);
        [FSIM, ~] = FSIM_original(Im,Iout);
    catch
        fprintf('Error al calcular métricas para %s\n', seg_name);
        continue;
    end

    % Extraer parámetros d y iter
    d_iter_str = extractAfter(seg_name, '_d');
    tokens = regexp(d_iter_str, '(\d+)_iter(\d+)', 'tokens');
    d_val = str2double(tokens{1}{1});
    iter_val = str2double(tokens{1}{2});

    % Guardar resultados
    row = {seg_name, base_name, d_val, iter_val, R_Im, R_Iout, H_Im, H_Iout, SSIM, epi, dB, FSIM};
    results_table = [results_table; cell2table(row, 'VariableNames', ...
        {'Segmentada', 'Original', 'd', 'iter', 'RR_I', 'RR_Ir', 'Entropy_I', 'Entropy_Ir', 'SSIM', 'EPI', 'PSNR', 'FSIM'})];
end

% Guardar en Excel
output_excel = 'metrics_new.xlsx';
writetable(results_table, output_excel);
disp('¡Listo! Métricas guardadas.');
