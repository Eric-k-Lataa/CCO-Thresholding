# Cross-Entropy & Kapur-Entropy Multi-level Segmentation CCO (CEMS-CCO & KEMS-CCO)

Este proyecto implementa el algoritmo de optimización CCO (Cluster Chaotic Optimization) para segmentación de imágenes médicas.
y junto a la entropía cruzada y la entropía de Kapur (funciones objetivo) se busca tratar con funciones multimodales para buscar la solución óptima al problema de segmentación multinivel.
- Segmentación basada en múltiples umbrales óptimos.
- Métricas de evaluación: PSNR, SSIM, FSIM.
- Compatible con imágenes en formato `.png`.
- Guardado automático de resultados segmentados y métricas en Excel.
- Utiliza la entropía cruzada y la entropía de Kapur como funciones objetivo.

Este proyecto implementa los algoritmos descritos en el siguiente artículo:

> Avalos, O., Ayala, E., Wario, F., & Pérez-Cisneros, M. (2021). *An accurate Cluster chaotic optimization approach for digital medical image segmentation*. Neural Computing and Applications, 33, 10057-10091. https://doi.org/10.1007/s00521-021-05771-8

El código ha sido adaptado y modificado para propósitos académicos y experimentales.

## Estructura
- `CCO.m` –                     Código del algoritmo CCO.
- `EMO.m` –                     Implementación del algoritmo EMO. (pendiente)
- `kapur_multithreshold.m` –    Función de entropía de Kapur.
- `Multi_MCE.m` –               Función de entropía cruzada.
- `PRUEBAS.m` –                 Función para calcular metricas
- `Iterador_.m` –               Script para procesar un conjunto de imágenes.
- `metrics_Iterador.m` –        Script para calcular metricas en un conjunto de imágenes.


## Requisitos
- MATLAB R2018 o superior.
- Imágenes en escala de grises (`.png`).
- Image Processing Toolbox
- Statistics and Machine Learning Toolbox

## Cómo usar (pendiente)
1. Coloca tus imágenes en la carpeta `images/`.
2. Ejecuta el script `Iterador_.m`.
3. Las imágenes segmentadas se guardarán en `resultados_CCO/`.

## Métricas de Evaluación
Utilizar `metrics_Iterador.m`
- **PSNR (Peak Signal-to-Noise Ratio):** Mide la calidad de la imagen reconstruida.
- **SSIM (Structural Similarity Index):** Evalúa la similitud estructural entre la original y la segmentada.
- **FSIM (Feature Similarity Index):** Métrica perceptual basada en características visuales.
- **Entropía:** Mide la complejidad o riqueza de información de la imagen segmentada.

## Autor
**Padilla, E. — Proyecto académico de segmentación de imágenes para tuberculosis pulmonar**.
Programa Delfín 2025 - *Verano de la Investigación Científica y Tecnológica del Pácifico*
> Centro Universitario de Ciencias Exactas e Ingenierías (CUCEI) - Universidad de Guadalajara (UDG)