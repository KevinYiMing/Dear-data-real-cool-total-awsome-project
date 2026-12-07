
Button leftB = new Button(100,300);
Button rightB = new Button((800-100),300);
void setup(){
  size(800,800);
  
  String[] rows = loadStrings("Dear data Manga Form.csv");//Loads csv in 1d array
  String[][] data = new String[rows.length-1][];//decreasing row size by 1 to get rid of first
  for (int i = 1; i<rows.length; i++){
    data[i-1] = split(rows[i],",");
  }
 
  String[][] hhmm = new String[data.length][]; //temp table to hold the hhmm
  for(int i = 0; i<data.length; i++){
    hhmm[i] = split(data[i][13],":");
  }
  
  for(int i =0; i<data.length; i++){//gonna multiply hh by 60 and addit to total minutes then replaces the data list with that
    int hh = 0;
    int mm = 0;
    hh = int(hhmm[i][0]);
    mm = int(hhmm[i][1]);
    println(hh+"<>"+mm);
    mm += (hh*60);
    println(mm);
    data[i][13] = String.valueOf(mm);
  }
  
  //for(int i = 0; i<data.length; i++){//test for commas in manga titles
  //  println(data[i][0]+"<>"+data[i][5]+"<<>>"+data[i][13]);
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
