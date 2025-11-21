class multiOrbNode extends Orb {
  boolean fixed = false;
  multiOrbNode up, down, left, right;

  multiOrbNode() {
    super();
    up = null;
    down = null;
    left = null;
    right = null;
  }//constructor

  multiOrbNode (int x, int y, int s, float m, multiOrbNode north, multiOrbNode south,
  multiOrbNode east, multiOrbNode west) {
    super(x, y, s, m);
    up = north;
    down = south;
    left = west;
    right = east;
  }//constructor
  
    multiOrbNode (int x, int y, int s, float m) {
    super(x, y, s, m);
  }//constructor

  multiOrbNode(multiOrbNode north, multiOrbNode south, multiOrbNode east, multiOrbNode west) {
    super();
    up = north;
    down = south;
    left = west;
    right = east;
  }//constructor

  void applySprings(int springLength, float springK) {
    if (up != null) {
      PVector s = this.getSpring(up, springLength, springK);
      this.applyForce(s);
    }//there's a up
    if (down != null) {
      PVector s = this.getSpring(down, springLength, springK);
      this.applyForce(s);
    }//there's a down
    if (left != null) {
      PVector s = this.getSpring(left, springLength, springK);
      this.applyForce(s);
    }//there's a left
    if (right != null) {
      PVector s = this.getSpring(right, springLength, springK);
      this.applyForce(s);
    }//there's a right
  }//applySprings

  void display() {
    strokeWeight(1);
    if (right != null) {
      float d = this.position.dist(right.position);
      if (d < SPRING_LENGTH) {
        stroke(0, 255, 0);
      }
      else if (d > SPRING_LENGTH) {
        stroke(255, 0, 0);
      }
      else {
        stroke(0);
      }
      line(this.position.x, this.position.y, right.position.x, right.position.y);
    }//spring line
        if (down != null) {
      float d = this.position.dist(down.position);
      if (d < SPRING_LENGTH) {
        stroke(0, 255, 0);
      }
      else if (d > SPRING_LENGTH) {
        stroke(255, 0, 0);
      }
      else {
        stroke(0);
      }
      line(this.position.x, this.position.y, down.position.x, down.position.y);
    }//spring line
    super.display();
  }//display();

}// OrbNode
