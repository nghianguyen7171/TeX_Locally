# LaTeX Workshop Demo Project

This project demonstrates how to compile and preview LaTeX documents locally in Cursor AI using the LaTeX Workshop extension.

## Project Structure

```
.
├── main.tex                 # Main LaTeX document (entry point)
├── references.bib           # Bibliography database
├── sections/                # Document sections
│   └── section1.tex        # Introduction section
├── images/                  # Image assets
│   └── placeholder.png     # Placeholder image (automatically created)
├── .vscode/                 # VSCode/Cursor configuration
│   └── settings.json        # LaTeX Workshop settings
└── create_placeholder.sh    # Helper script to create placeholder images
```

## Prerequisites

Before using this project, ensure you have:

1. **LaTeX Distribution**: Install a LaTeX distribution on your system
   - **Linux**: `sudo apt-get install texlive-full` or `sudo apt-get install texlive texlive-latex-extra texlive-bibtex-extra biber`
   - **macOS**: Install MacTeX from [tug.org](https://www.tug.org/mactex/)
   - **Windows**: Install MiKTeX or TeX Live from [miktex.org](https://miktex.org/) or [tug.org](https://www.tug.org/)

2. **LaTeX Workshop Extension**: Install the "LaTeX Workshop" extension in Cursor
   - Open Extensions (`Ctrl+Shift+X` or `Cmd+Shift+X`)
   - Search for "LaTeX Workshop"
   - Click Install

## How to Use

### Editor Display (Overleaf-like)

This project is configured with **word wrapping enabled** for LaTeX files, so paragraphs display as readable wrapped text instead of single long lines. This makes editing easier, especially for long paragraphs:

- ✅ Text wraps automatically to fit your editor window
- ✅ Resize your window and text re-wraps dynamically
- ✅ 80-column ruler shows recommended line length
- ✅ Matches the Overleaf editing experience

The wrapping is configured in `.vscode/settings.json` with `"[tex]"` language-specific settings.

### Compiling the Document

There are several ways to compile this LaTeX document:

#### Method 1: Automatic Build on Save (Recommended)

1. Open `main.tex` in Cursor
2. Make any changes you want
3. Save the file (`Ctrl+S` or `Cmd+S`)
4. LaTeX Workshop automatically compiles and displays the PDF

#### Method 2: Manual Build

- **Keyboard Shortcut**: `Ctrl+Alt+B` (Windows/Linux) or `Cmd+Alt+B` (macOS)
- **Command Palette**: 
  1. Press `Ctrl+Shift+P` (or `Cmd+Shift+P` on macOS)
  2. Type "LaTeX Workshop: Build with recipe"
  3. Select your preferred recipe (e.g., "latexmk 🔃")

#### Method 3: Command Palette

- Press `Ctrl+Shift+P` (or `Cmd+Shift+P`)
- Select "LaTeX Workshop: Build LaTeX project"
- Choose a build recipe from the list

### Viewing the PDF

After successful compilation, the PDF opens in a new tab:

- **Update automatically**: The PDF refreshes after each build
- **SyncTeX**: Click in the PDF to jump to the corresponding LaTeX source
- **Full screen**: Use `Ctrl+Shift+F5` (Windows/Linux) or `Cmd+Shift+F5` (macOS)

### Configuration

The `.vscode/settings.json` file is pre-configured with:

- **Build tool**: `latexmk` (primary) and `pdflatex` (alternative)
- **Auto-build**: Enabled on file save
- **PDF viewer**: Opens in a new tab
- **Synctex**: Enabled for two-way synchronization between source and PDF
- **Clean-up**: Automatic cleanup of auxiliary files after build
- **Editor settings**: Word wrapping enabled for LaTeX files (Overleaf-like paragraph display)
- **Ruler**: 80-column ruler displayed for line length reference

### Customization

You can customize the build process by editing `.vscode/settings.json`:

- Change the default recipe from "latexmk" to "pdflatex"
- Disable auto-build: set `"latex-workshop.latex.autoBuild.run": "never"`
- Change PDF viewer: modify `"latex-workshop.view.pdf.viewer"`
- Adjust zoom level: change `"latex-workshop.view.pdf.zoom"`

## Troubleshooting

### Problem: "LaTeX distribution not found"

**Solution**: Install a LaTeX distribution (see Prerequisites above).

```bash
# On Ubuntu/Debian
sudo apt-get install texlive-full
sudo apt-get install texlive-latex-extra texlive-bibtex-extra biber
```

### Problem: "Command 'pdflatex' not found"

**Solution**: Ensure your system PATH includes the LaTeX binaries.

```bash
# Check if pdflatex is installed
which pdflatex
pdflatex --version

# If not found, add to PATH
export PATH=/usr/local/texlive/[year]/bin/[arch]:$PATH
```

### Problem: "Cannot find image"

**Solution**: 
1. A placeholder image has been automatically created for you at `images/placeholder.png`
2. If you need to recreate it, run: `./create_placeholder.sh`
3. Alternatively, comment out the figure section in `sections/section1.tex`
4. Or replace `images/placeholder.png` with your own image

### Problem: Bibliography not working

**Solution**: Ensure `biber` is installed:

```bash
# Linux
sudo apt-get install biber

# Check if installed
biber --version
```

### Problem: Build errors with special characters

**Solution**: The document uses UTF-8 encoding. Ensure your LaTeX installation supports UTF-8:

```bash
# Install additional packages (Linux)
sudo apt-get install texlive-latex-extra texlive-lang-english
```

### Problem: Recipe terminated with error (format file not found)

**Solution**: This usually means you're using an anaconda TeX installation that's corrupted
1. Check your TeX installation: `which pdflatex`
2. If it points to anaconda, use the system TeX instead
3. The project is pre-configured to use `/usr/bin/pdflatex` and `/usr/bin/latexmk`
4. A `.latexmkrc` file ensures latexmk uses the correct pdflatex

### Problem: Extension not working

**Solution**: 
1. Reload Cursor window (`Ctrl+R` or `Cmd+R`)
2. Check the LaTeX Workshop output panel (View → Output → select "LaTeX Workshop")
3. Verify the extension is enabled (Extensions panel)

### Problem: PDF not updating

**Solution**:
1. Check for build errors in the LaTeX Workshop output
2. Manually trigger a build (`Ctrl+Alt+B`)
3. Check `"latex-workshop.view.pdf.refresh"` is set to `"onSave"` in settings

## Build Recipes

The project includes multiple build recipes in `settings.json`:

1. **latexmk** (Recommended): Automatically handles multiple compilation passes
2. **pdflatex → bibtex → pdflatex × 2**: Manual multi-pass compilation for bibliography
3. **pdflatex**: Single-pass compilation (no bibliography support)

## Keyboard Shortcuts

- `Ctrl+Alt+B` / `Cmd+Alt+B`: Build LaTeX project
- `Ctrl+Alt+C` / `Cmd+Alt+C`: Clean up auxiliary files
- `Ctrl+Alt+V` / `Cmd+Alt+V`: View LaTeX PDF
- `Ctrl+Alt+J` / `Cmd+Alt+J`: SyncTeX from cursor
- `Ctrl+Alt+S` / `Cmd+Alt+S`: SyncTeX from PDF
- `Ctrl+R` / `Cmd+R`: Reload Cursor window

## Next Steps

1. Replace `author` and other metadata in `main.tex`
2. Add your own sections in `sections/`
3. Add images to the `images/` folder
4. Populate `references.bib` with your bibliography entries
5. Customize the document class and packages as needed

## Resources

- [LaTeX Workshop Extension](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop)
- [Overleaf LaTeX Documentation](https://www.overleaf.com/learn)
- [TeX Stack Exchange](https://tex.stackexchange.com/)

## License

This is a demo project. Feel free to modify and use it for your own purposes.

