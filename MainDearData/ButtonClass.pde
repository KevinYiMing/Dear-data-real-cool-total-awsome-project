class Button {// we have to create the variables in here before we do anyhting, this is different from python
  float xPos;
  float yPos;
  float bWidth;
  float bHeight;
  boolean isHovering;

  Button(float bx, float by) { //this is that constructor thing that keeps all of the attributes?
    isHovering = false;
    xPos = bx;
    yPos = by;
    bWidth = 100;
    bHeight = 100;
  }

  void drawb() { //this draws the buttons on to the screen init 
    rectMode(CENTER);

    if (isHovering == false) { //also changes it colour depending on if it on square
      fill(189, 224, 254);
    } else {
      fill(162, 210, 255);
    }

    rect(xPos, yPos, bWidth, bHeight);
  }

  void updateb() {//code to check if mouse is on top of square
    if (mouseX > xPos - bWidth/2 &&
        mouseX < xPos + bWidth/2 &&
        mouseY > yPos - bHeight/2 &&
        mouseY < yPos + bHeight/2) {
      isHovering = true;
    } 
    else {
      isHovering = false;
    }
  }
}
