function [I_edgeSum N_Edge H] =  imgData(img)
 	th=0.1;
   % th=0.1;  for white
   if size(img, 3)==3
    img =rgb2gray(img);
   end
   img=uint8(img);
	Hsx=[-1 0 1; -2 0 2; -1 0 1]; 					% "X" direction Sobel filter
	Hsy=Hsx';		
    img=mat2gray(img);
    % "Y" direction Sobel filter
	I_sobel = imfilter(img,Hsx) + imfilter(img,Hsy);	% "XY" Sobel Intensity Image
	I_edges = edge(img,'sobel',th);					% Sobel Edge Image (logical)
	I_edgeSum = abs(sum(I_sobel(I_edges==1)));			% Edge intensities Sum
	N_Edge = sum(sum(I_edges==1)); 					% Total number of edge pixels
    H = entropy(img);
end
