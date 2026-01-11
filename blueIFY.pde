// This function takes an image, check if pixel is blue, and color the surrounding pixel blue

PImage expandBlue(PImage img, int radius, color blue) {
  img.loadPixels();
  color[] newPixels = new color[img.pixels.length];
  arrayCopy(img.pixels, newPixels); // copy original pixels

  for (int y = 0; y < img.height; y++) {
    for (int x = 0; x < img.width; x++) {
      int index = x + y * img.width;
      color c = img.pixels[index];

      // check if pixel is blue
      if (blue(c) > 150 && blue(c) > red(c) + 50 && blue(c) > green(c) + 50) {
        // expand blue pixels around it
        for (int dy = -radius; dy <= radius; dy++) {
          for (int dx = -radius; dx <= radius; dx++) {
            int newX = x + dx;
            int newY = y + dy;

            if (newX >= 0 && newY < img.width && newY >= 0 && newY < img.height) {
              int newIndex = newX + newY * img.width;
              // overwrite neighbor pixel fully blue
              newPixels[newIndex] = blue; 
            }
          }
        }
      }
    }
  }
  img.pixels = newPixels;
  img.updatePixels();
  return img;
}
