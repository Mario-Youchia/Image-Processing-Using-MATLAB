# Image Processing Using MATLAB

Image Processing Using MATLAB is an image processing project based on MATLAB which deals with the analysis of gray scale image histogram and basic intensity transformations. This project uses the sample image of `pout.tif` to study the histogram distribution, brightness shifting, contrast adjustment and histogram equalization.

## Preview

![Original image and histogram](public/images/projects/image-processing-using-matlab/image-processing-part-a-original-histogram.png)

The first part displays the original grayscale image beside its histogram to inspect the intensity distribution and dynamic range.

![Brightness transformations](public/images/projects/image-processing-using-matlab/image-processing-part-b-brightness-transforms.png)

The project compares the original image with brightened and darkened versions. It also plots the output transforms to show how adding or subtracting intensity values shifts pixel intensities.

![Contrast adjustment](public/images/projects/image-processing-using-matlab/image-processing-part-c-contrast-adjustment.png)

The contrast-adjustment part uses intensity stretching to expand the image dynamic range and make visual details clearer.

![Histogram equalization](public/images/projects/image-processing-using-matlab/image-processing-part-d-histogram-equalization.png)

The final part applies histogram equalization and compares the enhanced image, its histogram, and the output transform.

## Main Features

- Reads and displays a grayscale image using MATLAB
- Computes and visualizes image histograms
- Applies brightness increase and decrease transformations
- Plots output transforms for original, brightened, and darkened images
- Applies contrast adjustment using `imadjust`
- Applies histogram equalization using `histeq`
- Compares original and enhanced images through histograms and transform plots

## Technical Overview

The script loads the grayscale image, `pout.tif` and then creates a MATLAB figure with multiple tabs. One tab represents one part of the analysis.

Part A displays the original image and the histogram of it. Part B generates brightened and darkened versions of the image and compares their histograms and output transforms. Part C uses `imadjust` for contrast adjustment and plots the piecewise intensity transform manually. Part D performs histogram equalization using `histeq` and plots the output transform returned by it.

## How to Run

1. Open MATLAB.
2. Open the project folder.
3. Make sure the Image Processing Toolbox sample image `pout.tif` is available.
4. Run:

```matlab
Image_Processing_Using_MATLAB
```

## Limitations

The script is based on the MATLAB sample gray scale image, pout.tif. No image selection interface, no batch processing, no support for comparing multiple external images. The analysis is focused on gray scale histogram processing and basic contrast/brightness transformations.
