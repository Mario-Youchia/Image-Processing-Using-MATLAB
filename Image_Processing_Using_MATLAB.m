% All questions and observations are answered in the report
clear % To remove any previous variables, or items; to free system's memory
clc % To clear the command window
close all % To close any previous figure window

% Part A
Original_Image = imread("pout.tif"); % Load "pout.tif" from Image Processing
% Toolbox and assign it to OriginalImage variable
figure('Name','Image Processing Using MATLAB', 'NumberTitle', 'off');
% Create a figure with name Image Processing Using MATLAB without "Figure Num"
% that is always shown in the title of the figure
set(gcf,'WindowState','Maximize'); % Maximize the figure using "gcf" in "set"
% function, gcf returns the handle of the current figure, which will be
% only one figure in this assignment.
Figure = uitabgroup('Parent',gcf); % Creating tabs in the figure, using
% uitabgroup function, which returns the figure to Figure after grouping
% tabs, so far there are no tabs.
CreateNewTab = uitab(Figure,'Title', 'Part A'); % Creating the first tab
% in the figure with a title of "Part A" using uitab function that returns
% the figure after creating one blank tab to CreateNewTab
axes('Parent',CreateNewTab); % Now, using CreateNewTab in axes function in
% order to plot in this tab. If we don't use this function, we will not be
% ABLE to show any image or plot any function. When using this function,
% two axes will be created at first, but when we use subplot function, the
% two axes will be replaced by the images we are showing using subplot, and
% imshow();
subplot(1,2,1); % Divide the figure into two side by side parts, and 
% specify the left part for the original image
imshow(Original_Image); % Display ‘pout.tif’
title("Original Image"); % Write a title on top of the left image
subplot(1,2,2); % Specify the right part of the figure for the histogram of 
% the original image
imhist(Original_Image); % Display the histogram of the original image
title("Histogram"); % Write a title on top of the right image

% Part B
CreateNewTab = uitab(Figure,'Title', 'Part B'); % Creating the second tab
% in the same figure with a title of "Part B" using uitab function that 
% returns the figure after creating one additional blank tab to CreateNewTab
axes('Parent',CreateNewTab); % Now, using CreateNewTab in axes function in
% order to plot in this tab.
subplot(3,3,1); % Divide the figure into 9 parts, and specify the upper left
% part for the original image
imshow(Original_Image); % Display the original image (‘pout.tif’)
title("Original Image"); % Write a title on top of the upper left image
subplot(3,3,2); % Specify the middle upper part of the figure for the 
% histogram of the original image.
imhist(Original_Image); % Display the histogram of the original image
title("Original Image Histogram"); % Write a title on top of the upper middle image
subplot(3,3,3); % Specify the upper right part of the figure for the 
% output transform of the original image
x_axis = 0:255; % Creating a vector that represents the x-axis of the output
% transform.
y_axis = x_axis; % For, the original image, there is no change occured.
% Then, the y_axis of the output transform, will be the same as the x_axis.
% So, the final output transform will be linear and the slope is exactly 1.
plot(x_axis, y_axis); % Plotting the output transform.
title("Output Transform of Original Image"); % Write a title on top of the 
% upper right part of the figure
Brightened_Image = Original_Image + 100; % Creating a brightened image of 
% the original image, which is by the way a matrix, each element in the
% matrix will be increased by 100, and NO ELEMENT WILL HAVE A VALUE > 255,
% MATLAB adjust this issue automatically, as it knows that this is an image
% and the upper limit of intensity in B&W scale is 255
subplot(3,3,4); % Specify the left middle part of the figure for the 
% brightened image.
imshow(Brightened_Image); % Display the brightened image
title("Bighntened Image"); % Write a title on top of the left middle image
subplot(3,3,5); % Specify the middle of the figure for the histogram of the
% brightened image
imhist(Brightened_Image); % Display the histogram of the brightened image
title("Brightened Image Histogram"); % Write a title on top of the middle 
% image
subplot(3,3,6); % Specify the right middle part of the figure for the 
% output transform of the brightened image
y_axis = x_axis + 100; % Since, each pixel's intensity value is increased 
% by 100, each value of y_axis of the output transform will be increased by
% 100 accordingly.
for i=1:256 % Looping on the y_axis of the output transform of the 
% brightened image
    if y_axis(i) > 255 % Check whether this value of y is greater than 255
        y_axis(i) = 255; % If it was > 255, it will be assigned by 255 value
    end % end of if
end % end of for
y_brightened = y_axis;
plot(x_axis,y_axis); % Display the output transform of the brightened image
title("Output Transform of Brightened Image"); % Write a title on top of the
% right middle part of the figure
Darkened_Image = Original_Image - 100; % Creating a darkened image of 
% the original image, which is by the way a matrix, each element in the
% matrix will be decreased by 100, and NO ELEMENT WILL HAVE A VALUE < 0,
% MATLAB adjust this issue automatically, as it knows that this is an image
% and the lower limit of intensity in B&W scale is 0
subplot(3,3,7); % Specify the left bottom part of the figure for the 
% darkened image.
imshow(Darkened_Image); % Display the darkened image
title("Darkened Image"); % Write a title on top of the left bottom image
subplot(3,3,8); % Specify the middle bottom part of the figure for the 
% histogram of the darkened image
imhist(Darkened_Image); % Display the histogram of the darkened image
title("Darkened Image Histogram"); % Write a title on top of the middle 
% bottom image
subplot(3,3,9); % Specify the right bottom part of the figure for the 
% output transform of the darkened image 
y_axis = x_axis - 100; % Since, each pixel's intensity value is decreased 
% by 100, each value of y_axis of the output transform will be decreased by
% 100 accordingly.
for i=1:256 % Looping on the y_axis of the output transform of the 
% darkened image
    if y_axis(i) < 0 % Check whethere this value of y is lower than 0
        y_axis(i) = 0; % If it was < 0, it will be assigned by 0 value
    end % end of if
end % end of for
plot(x_axis,y_axis); % Display the output transform of the darkened image
y_darkened = y_axis;
title("Output Transform of Darkened Image"); % Write a title on top of the
% right bottom part of the figure

% Part C
CreateNewTab = uitab(Figure,'Title', 'Part C'); % Creating the third tab
% in the same figure with a title of "Part C" using uitab function that 
% returns the figure after creating one additional blank tab to CreateNewTab
axes('Parent',CreateNewTab); % Now, using CreateNewTab in axes function in
% order to plot in this tab.
subplot(2,3,1); % Divide the figure into 6 parts, and specify the upper left
% part for the original image
imshow(Original_Image); % Display the original image (‘pout.tif’)
title("Original Image"); % Write a title on top of the upper left image
subplot(2,3,2); % Specify the middle upper part of the figure for the 
% histogram of the original image.
imhist(Original_Image); % Display the histogram of the original image
title("Original Image Histogram"); % Write a title on top of the upper 
% middle image
subplot(2,3,3); % Specify the upper right part of the figure for the 
% output transform of the original image
y_axis = x_axis; % For, the original image, there is no change occured.
% Then, the y_axis of the output transform, will be the same as the x_axis.
% So, the final output transform will be linear and the slope is exactly 1.
plot(x_axis, y_axis); % Display the output transform of the original image
title("Output Transform of Original Image"); % Write a title on top of the 
% upper right part of the figure
Enhanced_Image = imadjust(Original_Image); % Creating an enhanced image of 
% the original image, which is done by using a function called imadjust(),
% which increases the contrast of the image, or in other words, it
% increases the dynamic range of pixels.
subplot(2,3,4); % Specify the left bottom part of the figure for the 
% enhanced image
imshow(Enhanced_Image); % Display the enhanced image
title("Enhanced Image"); % Write a title on top of the bottom left image
subplot(2,3,5); % Specify the middle bottom part of the figure for the 
% histogram of the enhanced image.
imhist(Enhanced_Image); % Display the histogram of the enhanced image
title("Enhanced Image Histogram"); % Write a title on top of the bottom 
% middle part of the figure
subplot(2,3,6);% Specify the right bottom part of the figure for the 
% output transform of the enhanced image.
for i = 1:256 % Looping on the y_axis of the output transform of the 
% enhanced image
    if y_axis(i) < 75 % check whether the output is less than 75 or not.
% It is written in the document "Input pixel values below 75", that is why
% I did not write y_axis(i) <= 75
        y_axis(i) = 0; % if y_axis(i) is below than 75, it will be zero.
    elseif y_axis(i) > 180 % check whether the output is greater than 180 
% or not. It is written in the document "input pixel values above 180", 
% that is why I did not write y_axis(i) >= 180
            y_axis(i) = 255; % if y_axis(i) is above 180, it will be 255
    else
        y_axis(i) = (255/((180+1)-(75-1)))*(x_axis(i)-(75-1)); %Now, this 
% line is responsible for drawing the straight line joining the two points
% (74,0) and (181,255), again it is 74 not 75 and 181 not 180 because it
% was written below, and above respectively without equal. Of course, there
% was a direct method to draw a line between two points in MATLAB, for
% example if you want to draw a line joining two points (x1,y1) and
% (x2,y2), we can write line = [x1,y1; x2,y2]; plot(line(:,1),line(:,2)),
% this will draw a straight line between the two points, and we can assign
% these values to y_axis and draw the whole curve, but all I deliberately
% wrote it as show in line 166, to describe in details this line, for
% example 255/((180+1)-(75-1)) is the slope of the line, it is 181+1 and
% 75-1 for the same reasons, and -(255/((180+1)-(75-1)))*(75-1) is the
% intersection of the extension of the line with the y-axis.
    end % end of if
end % end of for
y_enhanced = y_axis;
plot(x_axis, y_axis); % Display the output transform of the enhanced image
title("Output Transform of Enhanced Image"); % Write a title on top of the
% right bottom part of the figure

% Part D
CreateNewTab = uitab(Figure,'Title', 'Part D');
axes('Parent',CreateNewTab);
subplot(2,3,1);
imshow(Original_Image);
title("Original Image");
subplot(2,3,2);
imhist(Original_Image);
title("Original Image Histogram");
subplot(2,3,3);
y_axis = x_axis;
plot(x_axis, y_axis);
title("Output Transform of Original Image");
[Enhanced_Image2,OPTransform] = histeq(Original_Image); % histeq() function
% returns the output transform of the enhanced image.
subplot(2,3,4);
imshow(Enhanced_Image2);
title("Enhanced Image");
subplot(2,3,5);
imhist(Enhanced_Image2);
title("Enhanced Image Histogram");
subplot(2,3,6);
plot(OPTransform);
title("Output Transform of Enhanced Image");

% All Parts
CreateNewTab = uitab(Figure,'Title', 'All parts');
axes('Parent',CreateNewTab);
subplot(5,3,1);
imshow(Original_Image);
title("Original Image");
subplot(5,3,2);
imhist(Original_Image);
title("Original Image Histogram");
subplot(5,3,3);
y_axis = x_axis;
plot(x_axis, y_axis);
title("Output Transform of Original Image");
subplot(5,3,4);
imshow(Brightened_Image);
title("Bighntened Image");
subplot(5,3,5);
imhist(Brightened_Image);
title("Brightened Image Histogram");
subplot(5,3,6);
plot(x_axis,y_brightened);
title("Output Transform of Brightened Image");
subplot(5,3,7);
imshow(Darkened_Image);
title("Darkened Image");
subplot(5,3,8);
imhist(Darkened_Image);
title("Darkened Image Histogram");
subplot(5,3,9);
plot(x_axis, y_darkened);
title("Output Transform of Darkened Image");
subplot(5,3,10);
imshow(Enhanced_Image);
title("Enhanced Image");
subplot(5,3,11);
imhist(Enhanced_Image);
title("Enhanced Image Histogram");
subplot(5,3,12);
plot(x_axis, y_enhanced);
title("Output Transform of Enhanced Image");
subplot(5,3,13);
imshow(Enhanced_Image2);
title("Enhanced Image");
subplot(5,3,14);
imhist(Enhanced_Image2);
title("Enhanced Image Histogram");
subplot(5,3,15);
plot(OPTransform);
title("Output Transform of Enhanced Image");