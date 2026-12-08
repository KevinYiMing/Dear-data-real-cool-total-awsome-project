class DataBar{
  String Genre; //havee to create the attributes outside the constructor so that methods can read the attributes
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
        println(data[i][6]);
        println("test:"+Genre);
        if (data[i][6].equals(Genre)){
          
          println("yes");
      }
        else{
          println("no2");}
  }
  
}
}
