# Image Processing Using MATLAB

Image Processing Using MATLAB is a MATLAB-based image-processing project that analyzes grayscale image histograms and applies basic intensity transformations. The project uses the sample image `pout.tif` to examine histogram distribution, brightness shifting, contrast adjustment, and histogram equalization.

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

* Reads and displays a grayscale image using MATLAB
* Computes and visualizes image histograms
* Applies brightness increase and decrease transformations
* Plots output transforms for original, brightened, and darkened images
* Applies contrast adjustment using `imadjust`
* Applies histogram equalization using `histeq`
* Compares original and enhanced images through histograms and transform plots
* Organizes the outputs into MATLAB figure tabs for Part A, Part B, Part C, Part D, and an all-parts overview

## Technical Overview

The script starts by loading the grayscale image `pout.tif`, then creates a MATLAB figure with multiple tabs. Each tab corresponds to one part of the analysis.

Part A displays the original image and its histogram.Part B creates brightened and darkened versions of the image and compares their histograms and output transforms.Part C applies contrast adjustment using `imadjust` and manually plots the corresponding piecewise intensity transform.Part D applies histogram equalization using `histeq` and plots the returned output transform.

The main file for the project is:

```text
Image_Processing_Using_MATLAB.m
```

## How to Run

1. Open MATLAB.
2. Open the project folder.
3. Make sure the Image Processing Toolbox sample image `pout.tif` is available.
4. Run:

```matlab
Image_Processing_Using_MATLAB
```

5. MATLAB will open a figure window with tabs for the different parts of the image-processing analysis.

## Limitations

The script is built around MATLAB's sample grayscale image `pout.tif`. It does not include an image-selection interface, batch processing, or support for comparing multiple external images. The analysis focuses on grayscale histogram processing and basic contrast/brightness transformations.
