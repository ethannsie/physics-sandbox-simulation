class Particle extends Orb {
  int charge;
  float deltaX, deltaY;
  boolean joined;
  FixedOrb s1, s2;
  Atom connectedAtom;
  Particle() {
    super();
    joined = false;
    connectedAtom = null;
    s1 = null;
    s2 = null;
  }
  Particle(int c) {
    super();
    charge = c;
    joined = false;
    connectedAtom = null;
    s1 = null;
    s2 = null;
  }
  Particle(int x, int y, int s, float m, int c) {
    super(x, y, s, m);
    charge = c;
    joined = false;
    connectedAtom = null;
    s1 = null;
    s2 = null;
  }
  void display() {
    if (charge <= -1) {
      c = color(255, 0, 0);
    }
    if (charge >= 1) {
      c= color(0, 0, 255);
    }
    if (charge == 0) {
      c= color(155, 155, 155);
    }
    //circle(position.x, position.y, size);
    if (!joined) {
      fill(c);
      text(charge, position.x + size/2, position.y);
    }
    if (s1 != null && s2 != null) {
      s1.display();
      s2.display();
      stroke(0);
      strokeWeight(1);
      float d1 = dist(position.x, position.y, s1.position.x, s1.position.y);
      float d2 = dist(position.x, position.y, s2.position.x, s2.position.y);
      if (d1 > 550) {
        stroke(255, 0, 0);
      }
      if (d1 < 550) {
        stroke(0, 255, 0);
      }
      line(position.x, position.y, s1.position.x, s1.position.y);
      if (d2 > 550) {
        stroke(255, 0, 0);
      }
      if (d2<550) {
        stroke(0, 255, 0);
      }
      line(position.x, position.y, s2.position.x, s2.position.y);
    }
    super.display();
  }
  PVector getElectroForce(Particle other, float k) {
    PVector electroforce = PVector.sub(other.position, this.position);
    float distance = electroforce.mag();
    float forceMagnitude =  k * (-1 * this.charge * other.charge) / (distance * distance);
    electroforce.normalize();
    electroforce.mult(forceMagnitude);
    return electroforce;
  }
  // should have a fixed density and new variable charge
  void connect(Particle other) {
    if (!joined) {
      if (dist(position.x, position.y, other.position.x, other.position.y) < (size/2 + other.size/2) && other.charge != 0 && charge/(other.charge) < 0) {

        deltaX = other.position.x - position.x;
        deltaY = other.position.y - position.y;
        connectedAtom =  new Atom(other, this);
        other.connectedAtom = connectedAtom;
        joined = true;
        other.joined = true;
        println("connected particles!");
        acceleration.mult(0);
        velocity.mult(0);
        other.velocity.mult(0);
        other.acceleration.mult(0);


        particles.remove(this);
        particles.remove(other);
        NUM_PARTICLES = particles.size(); // NUMPARTICLES--;
         // particles.add(connectedAtom);
        // particles.add(connectedAtom);
        /// im confused help who should store the deltaX/deltaY, is it this or other?
      }
    }
  }
  void run() {
    super.run();
    if (joined) {
      position.x = connectedAtom.particleList.get(0).position.x + deltaX;
      position.y = connectedAtom.particleList.get(0).position.y + deltaY;
    }
  }
}
