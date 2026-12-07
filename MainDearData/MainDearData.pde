
Button leftB = new Button(100,300);
Button rightB = new Button((800-100),300);
void setup(){
  size(800,800);
  
  String[] rows = loadStrings("Dear data Manga Form.csv");//Loads csv in 1d array
  String[][] data = new String[rows.length-2][];//decreasing row size by 2 to get rid of first and last row
  for (int i = 1; i<rows.length-1; i++){
    data[i-1] = split(rows[i],",");
    println(data[i-1][0]);
  }
  println("2nd last row: "+ join(data[data.length-2],","));// THERRES JUST A RANDOM ROW OF COMMAS?!
  println("last row: "+ join(data[data.length-1],","));
  //String[][] hhmm = new String[data.length][];
  //for( int i = 0; i<data.length-1; i++){
  //  hhmm[i] = split(data[i][13],":");
  //  println(hhmm[i][0]+hhmm[i][1]);
  //}
  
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
