int petalCount = 18;
PShape petal;

void setup() {
  size(1000, 1000, P3D);
  background(#92B6D8);
  noStroke();
  smooth(8);

  petal = createPetalShape();
}

void draw() {
  pushMatrix();
  translate(width/2, height/2 + 150, -300);
  rotateX(PI+9);
  rotateY(frameCount * 0);
  // Lower petals
  drawPetalLayer(150, 0.9, color(255, 140, 180), color(255, 100, 150));

  // Mid petals
  drawPetalLayer(100, 1.0, color(255, 170, 210), color(255, 130, 180));

  // Upper petals
  drawPetalLayer(50, 1.1, color(255, 200, 230), color(255, 160, 200));

  drawCenter();
  popMatrix();
  drawDove(width/2, height/2 - 150);
  drawSingleLilyPad(130,800,120.0);
}

// ---------------- PETAL LAYERS ---------------- //

void drawPetalLayer(float radius, float tilt, color c1, color c2) {
  for (int i = 0; i < petalCount; i++) {
    float angle = TWO_PI * i / petalCount;

    pushMatrix();
    rotateY(angle);
    rotateX(-PI/2 * tilt);
    translate(0, -radius, 0);
    tint(lerpColor(c1, c2, random(0.2, 0.8)));
    shape(petal);

    popMatrix();
  }
}

// ---------------- PETAL SHAPE (3D) ---------------- //

PShape createPetalShape() {
  PShape p = createShape();
  p.beginShape(TRIANGLE_STRIP);

  for (int i = 0; i <= 20; i++) {
    float t = i / 20.0;
    float w = 40 * (1 - pow(t, 1.4));
    float y = -200 * t;
    float z = sin(t * PI) * 20;  // curvature

    p.fill(255, 180 + t * 40, 210);
    p.vertex(-w, y, z);
    p.vertex(w, y, z);
  }

  p.endShape();
  return p;
}

// ---------------- CENTER ---------------- //

void drawCenter() {
  pushMatrix();
  fill(#F1FF5F);
  sphere(40);
  rotateX(PI/2);

  fill(255, 200, 60);
  for (int i = 0; i < 12; i++) {
    float angle = TWO_PI * i / 12;
    float x = cos(angle) * 60;
    float y = sin(angle) * 60;
    pushMatrix();
    translate(x, y, 0);
    sphere(12);
    popMatrix();
  }
  popMatrix();
}




void drawDove(float cx, float cy) {
  noStroke();
  fill(255); // white dove
  ellipse(cx, cy, 100, 65); // body
  for (int i = 0; i < 5; i++) {
    float x = cx + 0 - i * 10;
    float y = cy - 25 - i * 8;
    ellipse(x, y, 30, 60); // wing feathers
  }
  ellipse(cx + 40, cy - 20, 30, 30); // head
  fill(0);
  ellipse(cx + 45, cy - 25, 5, 5); // eye
  fill(255, 200, 100); // beak
  triangle(cx + 55, cy - 20, cx + 65, cy - 15, cx + 55, cy - 10);
  
  // Olive branch
  stroke(34, 139, 34); // green
  strokeWeight(2);
  line(cx + 65, cy - 15, cx + 90, cy - 30);
  for (int i = 0; i < 3; i++) {
    float x = cx + 75 + i * 5;
    float y = cy - 25 - i * 5;
    fill(34, 139, 34);
    ellipse(x, y, 10, 20);
  }
  noStroke();
}
void drawSitDove(float cx, float cy) {
  noStroke();
  fill(255); // white dove
  ellipse(cx, cy, 100, 65); // body
  for (int i = 0; i < 5; i++) {
    float x = cx - 30 + i * 15;
    float y = cy - 30 - i * 10;
    ellipse(x, y, 30, 60); // wing feathers
  }
  ellipse(cx + 40, cy - 20, 30, 30); // head
  fill(0);
  ellipse(cx + 45, cy - 25, 5, 5); // eye
  fill(255, 200, 100); // beak
  triangle(cx + 55, cy - 20, cx + 65, cy - 15, cx + 55, cy - 10);
  
  // Olive branch
  stroke(34, 139, 34); // green
  strokeWeight(2);
  line(cx + 65, cy - 15, cx + 90, cy - 30);
  for (int i = 0; i < 3; i++) {
    float x = cx + 75 + i * 5;
    float y = cy - 25 - i * 5;
    fill(34, 139, 34);
    ellipse(x, y, 10, 20);
  }
  noStroke();
}
// ---------------- WATER LILY PADS ---------------- //

void drawWaterLilyPads(float cx, float cy, float scaleFactor) {
  pushMatrix();
  translate(cx, cy);
  scale(scaleFactor);

  int padCount = 5;          // number of pads around lotus
  float padRadius = 200;     // distance from center
  float padSize = 180;       // size of each pad

  for (int i = 0; i < padCount; i++) {
    float angle = TWO_PI * i / padCount;

    pushMatrix();
    rotate(angle);

    drawSingleLilyPad(padRadius, 0, padSize);

    popMatrix();
  }

  popMatrix();
}

// ---------------- SINGLE LILY PAD ---------------- //

void drawSingleLilyPad(float x, float y, float size) {
  pushMatrix();
  translate(x, y);

  // Draw layered shading for a soft 3D look
  for (int i = 0; i < 20; i++) {
    float t = i / 20.0;
    float s = size * (1 - t * 0.1);

    fill(
      lerp(40, 90, t),   // R
      lerp(120, 200, t), // G
      lerp(60, 100, t)   // B
    );

    // Lily pad shape with a notch
    beginShape();
    for (float a = 0; a < TWO_PI; a += 0.1) {
      // Skip a slice to create the notch
      if (a > PI/6 && a < PI/2) continue;

      float px = cos(a) * s;
      float py = sin(a) * s;
      vertex(px, py);
    }
    endShape(CLOSE);
  }

  popMatrix();
}
