class DataBar{
  String Genre; //havee to create the attributes outside the constructor so that methods can read the attributes
  float xPos;
  float yPos;
  float bHeight = 10;
  float bWidth = 0;
  int SumTime = 0;
    
  DataBar(String InGenre, float InxPos, float InyPos){
    Genre = InGenre;
    xPos = InxPos;
    yPos = InyPos;
  }
  
  void FindTimeDuration(){
      for(int i = 0; i<data.length; i++){
        println(data[i][6]);
        if (data[i][6].trim().equalsIgnoreCase(Genre)){ //Compare the string without empy space and capital laettters
          SumTime += int(data[i][13]);
          println(SumTime);
        }
      }
  }
  
  void DrawBar(){ //draws the rectangles for bars
    rect(xPos,yPos,SumTime,bHeight);
  }
  
  void CheckHover(){
    if (mouseX > xPos &&
        mouseX < xPos+SumTime &&
        mouseY > yPos &&
        mouseY < yPos + bHeight) {
      println(Genre);
    } 
    else{
      println("no genre");
    }
    }
}
