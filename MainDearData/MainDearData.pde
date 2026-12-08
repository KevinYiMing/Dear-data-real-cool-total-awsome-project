String[][] data; //data 2d array now global
DataBar[] bars; //looks like i can put it in an array pretty cool
String[] genres = {"Isekai","Romance", "Horror", "Slice of life", "System slop", "Sports"};

//creating the sotr modes
String[] SortModes = {"Year","October","November","December"};
int SortPointer =0;

int TotalSessions = 0;

String[] iconPngs = {"Isekai.png","romance.png","horror.png","slice.png","system.png","sports.png"};

Button leftB;
Button rightB;

void setup(){
  size(800,500);
  background(205, 180, 219);
  leftB = new Button(100,400);
  rightB = new Button((800-100),400);
  
  String[] rows = loadStrings("Dear data Manga Form.csv");//Loads csv in 1d array
  data = new String[rows.length-1][];//decreasing row size by 1 to get rid of first
  for (int i = 1; i<rows.length; i++){
    data[i-1] = split(rows[i],",");
  }
 
  String[][] hhmm = new String[data.length][]; //temp table to hold the hhmm
  for(int i = 0; i<data.length; i++){
    hhmm[i] = split(data[i][13],":");
  }
  
  for(int i =0; i<data.length; i++){//gonna multiply hh by 60 then += total minutes then replaces the data 2D array
    int hh = 0;
    int mm = 0;
    hh = int(hhmm[i][0]);
    mm = int(hhmm[i][1]);
    mm += (hh*60);
    data[i][13] = String.valueOf(mm);
  }
  
  //creates the bar objects by adding them to array 
  bars = new DataBar[genres.length];
  for(int i =0; i<genres.length; i++){
    bars[i] = new DataBar(genres[i], 100, 60+(45*i));
    bars[i].FindTimeDuration(); //finds the total sum of time for all genres
    TotalSessions += bars[i].Sessions;
    bars[i].icon = loadImage(iconPngs[i]);
    bars[i].DrawIcon();
  }
  
 
}
  
  
void draw(){
  background(205, 180, 219);
  fill(251, 248, 204);
  textSize(32);
  textAlign(LEFT);
  text(("MANGA STATISTICS"),60, 50);
  
  fill(251, 248, 204);
  rectMode(CENTER);
  rect(width/2,405, 300,100);
  
  textSize(28);
  textAlign(CENTER);
  fill(162, 210, 255);
  text(("Sort by: "+SortModes[SortPointer]),width/2, 400);
  text(("Total Sessions read: "+TotalSessions),width/2, 430);

  
  for(int i =0; i<genres.length; i++){//test to see if all of them are correct
    bars[i].CheckHover();
    bars[i].DrawBar();
    bars[i].DrawIcon();
  }
  
  
  rightB.updateb();
  rightB.drawb();
  leftB.updateb();
  leftB.drawb();
  
  for(int i =0; i<genres.length; i++){//test to see if all of them are correct
   bars[i].HoverWindow();
  }
}



void mouseClicked(){
  if (rightB.isHovering == true){
    SortPointer++;
    if(SortPointer >= SortModes.length){
      SortPointer = 0;}}
      
  else if (leftB.isHovering == true){
    SortPointer-= 1;
    if(SortPointer < 0){
      SortPointer = SortModes.length-1;}}
      
  TotalSessions = 0;
  for(int i =0; i<genres.length; i++){
      bars[i].FindTimeDuration();
      TotalSessions += bars[i].Sessions;}
}
