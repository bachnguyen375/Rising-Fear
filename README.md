# The Rising Fear - Red River Delta's Flood Visualization Algorithm

## Description 
This project visualizes flood patterns in Vietnam’s Red River Delta using Processing. It blends satellite data, image processing, and generative aesthetics to combine the flooding conditions between 2008 and 2024. The program overlays multiple image layers, highlights river regions, displays two datasets as animated network of circle-based visualizations, and includes a moving ticker inspired by news broadcasts.

---

## Features
- **River Highlighting:** Pixel filtering to isolate blue river regions and optionally expand them.  
- **Flood Data Visualization:** Visualize gadient circles representing flood extent for 2024.  
- **Image Filtering:** Background satellite map is converted to grayscale, foreground extracts the red region of 2008 data image
- **Animated Ticker:** A scrolling “BREAKING NEWS” alert bar at the bottom of the screen.  
- **Province Connection Lines:** Stochastically linking lines between province coordinates.  

---

## File Structure
Place all files in the Processing project's `/data` folder:
- `RiverMapping.png` — Base river map used for blue-pixel extraction  
- `overlay.png` — Red-highlighted overlay used for the 2008 dataset  
- `redRiver.jpg` — Background satellite image  
- `processed_data.csv` — Contains two rows of numeric flood data  

--- 

## How to Use

1. Make sure all data path is present in `/data` folder
2. Run the Sketch
3. Press 1 to stop and 2 to hasten the speed when necessary

--- 

## Code Overview

### `getBlue(PImage img)`
Extracts blue regions (river pixels) and makes all non-blue pixels transparent.

### `getRed(PImage img)`
Extracts red-highlighted overlay information and makes the rest transparent.

### `expandBlue(PImage img, int radius, color c)`
Expands blue river pixels outward to simulate water growth or highlight.

### `randomConnect(float[] cx, float[] cy)`
Draws random lines between province locations.

### `getData(String link)`
Loads numeric flood data from `processed_data.csv`.

## Data Visualization Logic
Each coordinate pair in `matchX` and `matchY` corresponds to a province.

For each province:
- `data[0][i]` → scaled inner radius  
- `data[1][i]` → main radius for gradient circles  

The sketch renders a gradient from:
- **inner color:** `color(240, 5, 18)` (bright red)  
- **outer color:** `color(29, 5, 175)` (dark blue)

This produces expanding concentric circles representing flood extent.

--- 

## Dependencies
- **Processing 4.x**
- All image files must be placed inside the `/data` folder:
  - `RiverMapping.png`
  - `overlay.png`
  - `redRiver.jpg`
  - `processed_data.csv`

## Note
### For future updates
- Automatically detect river boundaries instead of manual thresholding  
- Add UI toggles for switching datasets or styles  
- Improve animation transitions between datasets  # Rising-Fear
