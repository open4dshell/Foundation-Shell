# Foundation icon pack

Created 26 October 2026 from the approved Foundation cog artwork.

- `Foundation.icns`: transparent macOS icon, 16–1024 pixels with Retina representations.
- `Foundation.ico`: transparent Windows icon with 16, 20, 24, 32, 40, 48, 64, 128 and 256 pixel representations.
- `logo.png`: original detailed artwork fitted to a transparent 1024 × 1024 canvas with padding.
- `logo.svg`: simplified true vector redraw. All shapes and gradients are vector; the original surface texture is intentionally omitted.
- `Foundation-original-embedded.svg`: exact PNG artwork embedded in a self-contained SVG. This preserves the appearance but does not add vector scalability.
- `preview.png`: raster icon sizes on light and dark backgrounds.

## 4D component usage

Starting with 4D 21 R2, copy `logo.png` OR `logo.svg` into the component's `Resources` folder. 4D prefers `logo.svg` when both files exist. Choose PNG for the exact textured artwork, or SVG for the simpler scalable drawing. The embedded SVG is an alternative container for the original artwork; rename it `logo.svg` if selected.

The ICNS and ICO files are OS icon assets, not the filenames used by the Component Manager feature described in the article.

Source: https://blog.4d.com/give-your-components-a-visual-identity-with-custom-icons/

## Validation

All ICO entries and ICNS representations decoded successfully with Pillow. macOS iconutil successfully extracted the ICNS into an iconset. SVG XML parsed successfully, and macOS Quick Look rendered the vector SVG for visual inspection. Raster previews were inspected on light/dark backgrounds. These files have not been installed in a 4D component or tested on Windows.
