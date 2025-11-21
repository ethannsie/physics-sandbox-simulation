class FixedOrbNode extends multiOrbNode {
  boolean fixed = true;
  
  FixedOrbNode(int x, int y, int s, float m) {
    super(x, y, s, m);
    c = color(0);
  }//FixedOrb

  void run() {
    //do nothing!
  }//run

}//FixedOrb
