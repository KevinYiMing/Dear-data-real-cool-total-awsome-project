String[] genredatarows;
String[] items;
float duration;

Button leftB = new Button(100,300);
Button rightB = new Button((800-100),300);
void setup()
{
 size(800,800);
 
 genredatarows = loadStrings("Dear data Manga Form.csv");
 println(genredatarows[0]);
 for(int i=0; i < genredatarows.length; i++){
    items = split(genredatarows[i],",");
 println(items[2]);
 }

 
}


void draw()
{
  
  for(int i=0; i < genredatarows.length; i++){
    items = split(genredatarows[i],",");
    duration = float(items[1]);
    rectMode(CORNER);
    fill(255,0,0);
    rect(20,i*20,duration,20);
  }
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
