
Button leftB = new Button(100,300);
Button rightB = new Button((800-100),300);
void setup(){
  size(800,800);
  
  String[] rows = loadStrings("Dear data Manga Form.csv");// puts data into a 2d list
  String[][] data = new String[rows.length-1][];
  for (int i = 1; i<rows.length; i++){
    data[i-1] = split(rows[i],",");
    println(data[i-1][0]);
  }
  
}


void draw(){
  rightB.updateb();
  rightB.drawb();
  leftB.updateb();
  leftB.drawb();
}

void mouseClicked(){
  if (rightB.isHovering == true){
    println("right is clicked");
  }
  else if (leftB.isHovering == true){
    println("left is clicked");
  }
  else{
    println("air is clicked");
  }
    
}
