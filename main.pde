PImage riv, back, front;
boolean flag = true;
float[] matchX = {556, 513, 495, 435, 682, 855, 227, 565, 636, 514, 185, 1125, 684, 487, 350};
float[] matchY = {153, 194, 461, 238, 290, 349, 350, 462, 589, 690, 6, 229, 581, 14, 74};
float[][] data;

color inner = color(240,5,18,255); //red
color outer = color(29,5,175,255); //blue 
float tx = width;
int wordSpeed = 100;
PImage newRiv;

void setup(){
  //set up and edit the image
  riv = loadImage("RiverMapping.png");
  newRiv = expandBlue(riv, 2, outer);
  riv = loadImage("RiverMapping.png");
  back = loadImage("redRiver.jpg");
  front = loadImage("overlay.png");
  size(1200,800);
  back.filter(GRAY);
  getBlue(riv);
  getBlue(newRiv);
  getRed(front);
  textSize(28);
  //ellipseMode(RADIUS);
  //windowResized();
  
  data = getData("processed_data.csv");
}

void draw(){
  image(back, 0, 0, width, height);
  //highlight river through flag
  if(flag){
    image(riv, 0, 0, width, height);
    flag = false;
  }
  else{image(newRiv, 0, 0, width, height); flag = true;}
  //2008 data
  pushMatrix();
  translate(110, 0);
  image(front, 0, 0, width-330, height+50);
  popMatrix();
  //2024 data
  for(int i = 0; i < matchX.length; i ++){
    float x = matchX[i];
    float y = matchY[i];
    float radius = data[1][i];
    float radius2 = data[0][i]/100;
    
    for(float r = 2; r < radius + 10; r++) {
      float t = r / radius;
      color c = lerpColor(inner, outer, t);
      fill(c);
      noFill();
      stroke(c);
      circle(x, y, r/2);
    }
    fill(29,5,175);
    noStroke();
    //circle(x,y,radius);
    fill(inner);
    circle(x,y,radius2 - 10);
  } 
  //draw line between province
  randomConnect(matchX, matchY);
  
  //FX
  fill(inner);
  noStroke();
  String msg = "BREAKING NEWS - Flood Incoming at Red River Delta!!!";
  rect(0, height - 60, width, height);
  fill(outer);
  text(msg, tx, height - 22);

  tx -= wordSpeed;
  if (tx < -textWidth(msg)) {
    tx = width;
  }
}
void keyPressed(){
  if(key == '1'){noLoop();}
  if(key == '2'){wordSpeed = (wordSpeed == 100) ? 50 : 100;}
}

//Edit Image Function
void getRed(PImage img){
  img.format = ARGB;
  img.loadPixels();

  for (int i = 0; i < img.pixels.length; i++) {

    float r = red(img.pixels[i]);
    float g = green(img.pixels[i]);
    float b = blue(img.pixels[i]);

    if (r > 150 && g < 80 && b < 80) {
      img.pixels[i] = color(29,5,175);
    } else {
      img.pixels[i] = color(0, 0, 0, 0);
    }
  }
img.updatePixels();
}

void getBlue(PImage img){
  img.format = ARGB;
  img.loadPixels();

  for (int i = 0; i < img.pixels.length; i++) {

    float r = red(img.pixels[i]);
    float g = green(img.pixels[i]);
    float b = blue(img.pixels[i]);

    if (r < 80 && g < 80 && b > 150) {
    // Get Blue Pixel
    } else {
      img.pixels[i] = color(0, 0, 0, 0);
    }
  }
img.updatePixels();
}

//For manually getting coordinate
void mousePressed(){
  print(mouseX, mouseY, " ");
}
