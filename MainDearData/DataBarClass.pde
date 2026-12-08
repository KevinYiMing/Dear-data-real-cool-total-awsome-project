class DataBar{
  String Genre;
  float xPos;
  float yPos;
  float bHeight = 10;
  float bWidth = 0;
    
  DataBar(String InGenre, float InxPos, float InyPos){
    Genre = InGenre;
    xPos = InxPos;
    yPos = InyPos;
  }
  
  void FindTimeDuration(){
      for(int i = 0; i<data.length; i++){
        if (data[i][6]==Genre){
          println("yes");
      }
        else{
          println("no2");}
  }
  
}
