class Planet extends Orb {
  float orbitPlanetDist;
  float orbitV;
  float gravForce;
  int numMoons;
  int constant = 5; // used to be  2, no problem w 5, lags at 20+, breaks at 100
  Planet[] moons;
  Orb orbitPlanet;
  ArrayList<FixedOrb> tracers;

  Planet(int x, int y, int s, float m, Orb o, color c1) {
    super(x, y, s, m);
    orbitPlanet = o;
    c = color(120, 120, 120);
    orbitPlanetDist = dist(position.x, position.y, orbitPlanet.position.x, orbitPlanet.position.y);
    float gravForce = (constant * mass * orbitPlanet.mass) / (orbitPlanetDist * orbitPlanetDist);
    orbitV = sqrt(gravForce * orbitPlanetDist / mass);
    // orbitV was cool cause it just reverses the equation for centripetal force to get
    // the right velocity for the thing to stay in orbit . F = mv^2/r -> v = sqrt(....)
    PVector direction = PVector.sub(orbitPlanet.position, position).normalize();
    PVector normal = new PVector(-direction.y, direction.x);
    velocity = normal.mult(orbitV);
    moons = new Planet[10];
    numMoons = 0;
    c = c1;
    tracers = new ArrayList<FixedOrb>();
  }
  void run() {
    orbitPlanetDist = dist(position.x, position.y, orbitPlanet.position.x, orbitPlanet.position.y);
    gravForce = (constant * mass * orbitPlanet.mass) / (orbitPlanetDist * orbitPlanetDist);
    PVector direction = PVector.sub(orbitPlanet.position, position).normalize();
    PVector gravAccel = direction.mult(gravForce / mass);
    velocity.add(gravAccel);
    super.run();
  }

  void updateMoons() {
    for (int i = 0; i < numMoons; i++) {
      // Update moon's position relative to parent planet
      moons[i].position.add(velocity);

      // Calculate gravitational force between moon and planet
      float moonPlanetDist = dist(moons[i].position.x, moons[i].position.y,
        position.x, position.y);
      float moonGravForce = (2 * moons[i].mass * mass) / (moonPlanetDist *
        moonPlanetDist);

      // Update moon's velocity relative to parent planet
      PVector moonDirection = PVector.sub(position, moons[i].position).normalize(); // Reverse direction
      PVector moonGravAccel = moonDirection.mult(moonGravForce / moons[i].mass);
      moons[i].velocity.add(moonGravAccel);
      moons[i].run();
    }
  }

  void display() {
    super.display();
    noFill();
    stroke(#FFFFFF);
    strokeWeight(.25);
    if (!planetTrace && !moonTrace) {
      arc(orbitPlanet.position.x, orbitPlanet.position.y,
        orbitPlanetDist*2, orbitPlanetDist*2, 0, TWO_PI);
      tracers = new ArrayList<FixedOrb>();
    }
    if (planetTrace || moonTrace) {
      showTrace();
    }
  }
  void addMoon(Planet p) {
    moons[numMoons] = p;
    numMoons++;
  }
  void showTrace() {
    if(planetTrace){
      if (this.orbitPlanet instanceof FixedOrb) {
        trace();
    }
    }
    if (moonTrace) {
      if (this.orbitPlanet instanceof Planet) {
      trace();
    }
  }
}
  void trace() {
    FixedOrb o = new FixedOrb(int(position.x), int(position.y), 1, 2, #AAAAAA);
    tracers.add(o);
    for (int i = 0; i<tracers.size(); i++) {
      tracers.get(i).display();
    }
    if (tracers.size() > 80) {
      if (tracers.get(0).position.dist(tracers.get(tracers.size()-1).position) < 50) {
        tracers.remove(tracers.get(0));
      }
    }
  }
}
