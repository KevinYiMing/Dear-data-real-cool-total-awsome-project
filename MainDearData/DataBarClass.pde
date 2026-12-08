class DataBar{
  String Genre; //havee to create the attributes outside the constructor so that methods can read the attributes
  float xPos;
  float yPos;
  float bHeight = 40;
  float bWidth = 0;
  int SumTime = 0;
  boolean IsHovering = false;
  int Sessions;
  PImage icon;
  
    
  DataBar(String InGenre, float InxPos, float InyPos){
    Genre = InGenre;
    xPos = InxPos;
    yPos = InyPos;
  }
  
  void FindTimeDuration(){
      SumTime = 0;
      Sessions = 0;
      if(SortModes[SortPointer]== "Year"){
        for(int i = 0; i<data.length; i++){
          if (data[i][6].trim().equalsIgnoreCase(Genre)){ //Compare the string without empy space and capital laettters
            SumTime += int(data[i][13]);
            Sessions++;}}}
            
      else if(SortModes[SortPointer]== "October"){
        for(int i = 0; i<data.length; i++){
          String[] ddmmyyyy = new String[3];
          ddmmyyyy = split(data[i][7],"/");
          if(ddmmyyyy[1].equals("10")){
            if (data[i][6].trim().equalsIgnoreCase(Genre)){ //Compare the string without empy space and capital laettters
              SumTime += int(data[i][13]);
              Sessions++;}}}}
              
      else if(SortModes[SortPointer]== "November"){
        for(int i = 0; i<data.length; i++){
          String[] ddmmyyyy = new String[3];
          ddmmyyyy = split(data[i][7],"/");
          if(ddmmyyyy[1].equals("11")){
            if (data[i][6].trim().equalsIgnoreCase(Genre)){ //Compare the string without empy space and capital laettters
              SumTime += int(data[i][13]);
              Sessions++;}}}}
              
      else if(SortModes[SortPointer]== "December"){
        for(int i = 0; i<data.length; i++){
          String[] ddmmyyyy = new String[3];
          ddmmyyyy = split(data[i][7],"/");
          if(ddmmyyyy[1].equals("12")){
            if (data[i][6].trim().equalsIgnoreCase(Genre)){ //Compare the string without empy space and capital laettters
              SumTime += int(data[i][13]);
              Sessions++;}}}}
  }
  
  void DrawBar(){ //draws the rectangles for bars
    rectMode(CORNER);
    stroke(255, 175, 204);
    if (IsHovering){
      fill(255, 175, 204);}
    else{
      fill(255, 200, 221);}
    rect(xPos,yPos,SumTime,bHeight);
  }
  
  void DrawIcon(){
    image(icon, xPos-50, yPos);
  }
  
  void CheckHover(){
    if (mouseX > xPos &&
        mouseX < xPos+SumTime &&
        mouseY > yPos &&
        mouseY < yPos + bHeight) {
      IsHovering = true;
    }
    else{
      IsHovering = false;}
    }
    
//displays like the genre and time in a little box that follows cursor
  void HoverWindow(){
    rectMode(CORNER);
    stroke(255, 207, 210);
    fill(251, 248, 204);
    textSize(28);
    textAlign(LEFT);
    if(IsHovering){
      rect(mouseX, mouseY, 250, 100);
      fill(162, 210, 255);
      text(Genre,mouseX+10, mouseY+30);
      text(("Time: "+SumTime+" minutes"),mouseX+10, mouseY+60);
      text(("Sessions: "+Sessions),mouseX+10, mouseY+90);}}
}
