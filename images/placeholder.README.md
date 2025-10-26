# Images Folder

This folder should contain images for your LaTeX document.

## Supported Formats

LaTeX supports several image formats:
- **PDF**: Best quality for vector graphics
- **PNG**: Good for photos and screenshots
- **JPG/JPEG**: Good for photos (lossy compression)
- **EPS**: Vector graphics (legacy format)

## How to Add Images

1. Place your image files in this `images/` folder
2. Update the figure references in your LaTeX files:
   ```latex
   \includegraphics[width=0.5\textwidth]{images/your-image}
   ```

## Creating a Placeholder Image

### Option 1: Create a simple PDF placeholder

```bash
# Using ImageMagick (if installed)
convert -size 800x600 xc:lightblue \
        -pointsize 72 -fill black -gravity center \
        -annotate +0+0 "Placeholder Image" \
        images/placeholder.pdf
```

### Option 2: Create a simple PNG placeholder

```bash
# Using ImageMagick
convert -size 800x600 xc:lightblue \
        -pointsize 72 -fill black -gravity center \
        -annotate +0+0 "Placeholder Image" \
        images/placeholder.png
```

### Option 3: Download a test image

Download any image from the internet and save it as `placeholder.png` or `placeholder.jpg` in this folder.

## Example Images You Can Add

- Diagrams or schematics
- Photos
- Charts and graphs
- Logos
- Mathematical visualizations

## Current Status

Currently, the `sections/section1.tex` file references `images/placeholder`. You should:
1. Create an actual placeholder image, OR
2. Comment out the figure section in `section1.tex`, OR
3. Replace it with your own image

