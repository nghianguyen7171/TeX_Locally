#!/bin/bash
# Script to create a placeholder image for LaTeX documents

# Check if ImageMagick is available
if command -v convert &> /dev/null; then
    echo "Creating placeholder image using ImageMagick..."
    convert -size 800x600 xc:lightblue \
            -pointsize 48 -fill black -gravity center \
            -annotate +0+0 "LaTeX Workshop\nDemo Image" \
            images/placeholder.png
    echo "Placeholder image created at: images/placeholder.png"
else
    echo "ImageMagick not found. Trying alternative method..."
    
    # Try using Python if available
    if command -v python3 &> /dev/null; then
        python3 << 'EOF'
from PIL import Image, ImageDraw, ImageFont

try:
    # Create image
    img = Image.new('RGB', (800, 600), color='lightblue')
    draw = ImageDraw.Draw(img)
    
    # Try to use default font
    try:
        font = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 48)
    except:
        font = ImageFont.load_default()
    
    # Draw text
    text = "LaTeX Workshop\nDemo Image"
    bbox = draw.textbbox((0, 0), text, font=font)
    text_width = bbox[2] - bbox[0]
    text_height = bbox[3] - bbox[1]
    
    position = ((800 - text_width) // 2, (600 - text_height) // 2)
    draw.multiline_text(position, text, font=font, fill='black', align='center')
    
    img.save('images/placeholder.png')
    print("Placeholder image created at: images/placeholder.png")
except ImportError:
    print("Pillow (PIL) not installed. Please install it with: pip install Pillow")
except Exception as e:
    print(f"Error: {e}")
EOF
    else
        echo "Neither ImageMagick nor Python found."
        echo "Please install ImageMagick: sudo apt-get install imagemagick"
        echo "Or install Python Pillow: pip install Pillow"
        echo ""
        echo "Alternatively, download any image from the internet and save it as 'images/placeholder.png'"
    fi
fi

