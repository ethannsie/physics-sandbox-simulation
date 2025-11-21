class FixedOrb extends Orb {

  FixedOrb(int x, int y, int s, float m) {
    super(x, y, s, m);
    c = color(0);
  }//FixedOrb
  FixedOrb(int x, int y, int s, float m, color c1){
   super(x,y,s,m);
   c = c1;
  }
  void run() {
    //do nothing!
  }//run
  void display(){
    fill(c);
    stroke(c);
   circle(position.x,position.y,size); 
  }
}//FixedOrb
