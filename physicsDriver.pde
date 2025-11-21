int NUM_ORBS;
int NUM_PARTICLES;
int MIN_SIZE;
int MAX_SIZE;

float MIN_MASS;
float MAX_MASS;
float GRAVITY;
float K_CONSTANT;

float cd;
int zone1;
int zone2;
int zone3;
color redBall;

int SPRING_LENGTH;
float SPRING_K;
int selectedR, selectedC;
int arcRadius;

boolean showVArrow;
boolean planetTrace;
boolean moonTrace;
boolean moving;
boolean bounce;
boolean gravitySim;
boolean springSim;
boolean dragSim;
boolean allSim;
boolean electroSim;
boolean earthGravity;
boolean showArc;
boolean instructions;

Orb[] dragOrbs;
multiOrbNode[][] multiArray;
FixedOrb center, anchor;
Particle[] plate1, plate2, milks;
ArrayList<Planet> galaxy;
ArrayList<Particle> particles;


void setup() {
  size(1200, 800);
  anchor = new FixedOrb(width/2, 2000, 10, 250);
  setState();
  instructions = true;
  SPRING_LENGTH = 75;
  SPRING_K = 0.005;
  arcRadius = 100;
  NUM_ORBS = 2;
  NUM_PARTICLES = 80;
  MIN_SIZE = 10;
  MAX_SIZE = 60;
  MIN_MASS = 10;
  MAX_MASS = 100;
  GRAVITY = 20;
  K_CONSTANT = 50;
  cd = 0.0001;
  zone1 = 150;
  zone2 = 450;
  zone3 = 800;
  redBall = #F25157;
}//setup

void draw() {
  background(255);
  if (instructions) {
    setupInstructions();
  }
  if (electroSim) {
    displayElectroSim();
  }
  if (gravitySim) {
    displayGravitySim();
  }
  if (springSim) {
    displaySpringSim();
  }
  if (dragSim) {
    displayDragSim();
  }
  if (allSim) {
    displayAllSim();
  }
  menuDisplay();
}//draw

// MENU DISPLAY ========================================================================================================================
void menuDisplay() {
  //initial setup
  textAlign(LEFT, TOP);
  textSize(15);
  noStroke();
  color off = color(80, 80, 80);
  color textOff = color(150, 150, 150);
  color textOn = color(250, 250, 250);
  //red or green boxes
  fill(off);
  rect(5, 5, 75, 20);
  rect(85, 5, 90, 20);
  rect(180, 5, 100, 20);
  rect(285, 5, 100, 20);
  rect(390, 5, 100, 20);
  rect(495, 5, 100, 20);
  rect(600, 5, 100, 20);
  rect(705, 5, 100, 20);
  rect(810, 5, 100, 20);
  rect(915, 5, 175, 20);
  fill(0);
  if (moving) {
    fill(textOn);
  } else {
    fill(textOff);
  }
  text("MOVING [ ]", 10, 7);
  if (bounce) {
    fill(textOn);
  } else {
    fill(textOff);
  }
  text("BOUNCE [b]", 90, 7);
  if (earthGravity) {
    fill(textOn);
  } else {
    fill(textOff);
  }
  text("GRAVITY [g]", 185, 7);
  if (showVArrow) {
    fill(textOn);
  } else {
    fill(textOff);
  }
  text("VArrow [v]", 290, 7);
  if (gravitySim) {
    fill(textOn);
  } else {
    fill(textOff);
  }
  text("PLANETS [1]", 395, 7);
  if (springSim) {
    fill(textOn);
  } else {
    fill(textOff);
  }
  text("SPRING [2]", 500, 7);
  if (dragSim) {
    fill(textOn);
  } else {
    fill(textOff);
  }
  text("DRAG [3]", 605, 7);
  if (electroSim) {
    fill(textOn);
  } else {
    fill(textOff);
  }
  text("ELECTRIC [4]", 710, 7);
  if (allSim) {
    fill(textOn);
  } else {
    fill(textOff);
  }
  text("COMBO SIM [5]", 815, 7);
  if (instructions) {
    fill(textOn);
  } else {
    fill(textOff);
  }
  text("Click [i] for instructions", 920, 7);
}//displayMode ==================================================================================================================================================================================

// PLANETARY MOTION SIMULATION ================================================================================================================================
void populateGravity() {
  center = new FixedOrb(width/2, height/2, 50, 800, color(255, 255, 0));
  galaxy = new ArrayList<Planet>();
  for (int i = 0; i< 7; i++) {
    createPlanet(i);
  }
}

void createPlanet(int index) {
  int x = int(random(200, width-200));
  PVector force = new PVector(200, 0, 0);
  while (Math.abs(x - width/2) < 50) {
    x = int(random(200, width-200));
  }
  int y = int(random(200, 600));
  Planet p = new Planet(x, y, int(random(15, 60)), int(random(100, 400)), center, color(random(255), random(255), random(255)));
  galaxy.add(p);
  for (int j = 0; j<int(random(1, 5)); j++) {
    if (index != -1) {
      Planet a = new Planet(int(galaxy.get(index).position.x + random(25, 50)),
        int(galaxy.get(index).position.y + random(25, 50)),
        int(random(5, 15)), int(random(50, 100)), galaxy.get(index), color(100, 100, 100));
      galaxy.get(index).addMoon(a);
    } else {
      Planet a = new Planet(int(p.position.x + random(25, 50)),
        int(p.position.y + random(25, 50)),
        int(random(5, 15)), int(random(50, 100)), p, color(100, 100, 100));
      p.addMoon(a);
    }
  }
  p.applyForce(force);
}
void displayGravitySim() {
  background(0);
  if (moving) {
    for (int i = 0; i<galaxy.size(); i++) {
      galaxy.get(i).run();
      galaxy.get(i).updateMoons();
    }
  }
  for (int i = 0; i<galaxy.size(); i++) {
    galaxy.get(i).display();
    for (int j = 0; j<galaxy.get(i).numMoons; j++) {
      galaxy.get(i).moons[j].display();
    }
  }
  center.display();
}
// ================================================================================================================================


// SPRING SIMULATION =========================================================================================================
void populateSpringSim() {
  multiArray = new multiOrbNode[5][8];
  for (int i = 0; i < multiArray.length; i++) {
    for (int j = 0; j < multiArray[i].length; j++) {
      multiArray[i][j] = new multiOrbNode(125+j*125, 125+i*125, 50, 100.0);
    }
  }
  SPRING_LENGTH = (int)PVector.dist(multiArray[0][0].position, multiArray[0][1].position);
  for (int i = 0; i < multiArray.length; i++) {
    for (int j = 0; j < multiArray[i].length; j++) {
      if (i > 0) {
        multiArray[i][j].up = multiArray[i-1][j];
      }
      if (j > 0) {
        multiArray[i][j].left = multiArray[i][j-1];
      }
      if (j < multiArray[i].length-1) {
        multiArray[i][j].right = multiArray[i][j+1];
      }
      if (i < multiArray.length-1) {
        multiArray[i][j].down = multiArray[i+1][j];
      }
    }
  }
}
void displaySpringSim() {
  if (!moving) {
    for (int i = 0; i < multiArray.length; i++) {
      for (int j = 0; j < multiArray[i].length; j++) {
        multiArray[i][j].display();
      }
    }
  }
  if (moving) {
    for (int i = 0; i < multiArray.length; i++) {
      for (int j = 0; j < multiArray[i].length; j++) {
        multiArray[i][j].run();
        multiArray[i][j].applySprings(SPRING_LENGTH, SPRING_K);
        if (earthGravity) {
          multiArray[i][j].applyForce(multiArray[i][j].getGravity(anchor, GRAVITY));
        }
        multiArray[i][j].display();
      }
    }
  }
  if (showArc && selectedR != -1 && selectedC != -1) {
    float x = multiArray[selectedR][selectedC].position.x;
    float y = multiArray[selectedR][selectedC].position.y;
    noFill();
    stroke(0);
    arc(x, y, arcRadius, arcRadius, 0, TWO_PI);
  }
}//moving
// ================================================================================================================================================

// DRAG SIMULATION ================================================================================================================================================
void makeDragOrbs() {
  dragOrbs = new Orb[4];
  for (int i = 0; i < 4; i++) {
    int x = 20;
    int y = (i+1)*height/(dragOrbs.length+1);
    int s = int(random(10, 30));
    dragOrbs[i] = new Orb(x, y, s, (int)s/2, redBall);
    PVector initialX = new PVector(20, 0, 0);
    dragOrbs[i].applyForce(initialX);
  }
}
void displayDragSim() {
  fill(170, 170, 170, 50);
  rect(0, 0, width, height);
  fill(185, 216, 230);
  rect(150, 0, 200, height);
  fill(150, 222, 209);
  rect(450, 0, 300, height);
  fill(100, 150, 170);
  rect(850, 0, 200, height);
  if (dragOrbs == null) {
    makeDragOrbs();
  }
  for (int i = 0; i<dragOrbs.length; i++) {
    dragOrbs[i].display();
    //text(dragOrbs[i].velocity+"", dragOrbs[i].position.x, dragOrbs[i].position.y);
    if (moving) {
      cd = .001;
      if (dragOrbs[i].position.x > zone1 && dragOrbs[i].position.x > zone1 + 200) {
        cd = .005;
      }
      if (dragOrbs[i].position.x > zone2 && dragOrbs[i].position.x < zone2 + 300) {
        cd = .025;
      }
      if (dragOrbs[i].position.x > zone3 && dragOrbs[i].position.x < zone3 + 200) {
        cd = 0.125;
      }
      PVector force = dragOrbs[i].getDragForce(cd);
      dragOrbs[i].applyForce(force);
      if (earthGravity) {
        dragOrbs[i].applyForce(dragOrbs[i].getGravity(anchor, GRAVITY));
      }
      dragOrbs[i].run();
    }
  }
}
// ================================================================================================================================================

// ELECTRO SIM ================================================================================================================================================
void makeParticles() {
  particles = new ArrayList<Particle>();
  NUM_PARTICLES = 80;
  for (int i = 0; i < NUM_PARTICLES; i++) {
    int x = int(random(width/2 - 500, width/2 + 500));
    int y = int(random(height/2 - 300, height/2 + 300));
    int charge = int(random(-3, 3));
    Particle p = new Particle(x, y, 10, 5, charge);
    particles.add(p);
  }
}
void chargeAll() {
  for (int i = 0; i<particles.size(); i++) {
    if (particles.get(i).charge > 0) {
      particles.get(i).charge++;
    }
    if (particles.get(i).charge < 0) {
      particles.get(i).charge--;
    }
  }
}
void displayElectroSim() {
  background(255);
  if (particles == null) {
    makeParticles();
  }
  println(NUM_PARTICLES);
  for (int i = 0; i<NUM_PARTICLES; i++) {
    particles.get(i).display();
    if (moving) {
      for (int j = 0; j<NUM_PARTICLES; j++) {
        if (i!=j &&
          particles.get(i).connectedAtom == particles.get(j).connectedAtom && particles.get(i) != null)//very strange line
        {
          PVector force = particles.get(i).getElectroForce(particles.get(j), K_CONSTANT);
          particles.get(i).applyForce(force);
          particles.get(i).connect(particles.get(j));
        }
      }
      if (!particles.get(i).joined) {
        particles.get(i).run();
      }
    }
  }
}
// ================================================================================================================================================

// COMBO SIM ================================================================================================================================================
void makePlates() {
  fill(0);
  stroke(0);
  plate1 = new Particle[100];
  plate2 = new Particle[100];
  for (int i = 0; i<plate1.length; i++) {
    plate1[i] = new Particle(100 + (i+1/2)*10, 100, 10, 5, 1);
    plate2[i] = new Particle(100 + (i+1/2)*10, 700, 10, 5, -1);
  }
  milks = new Particle[9];
  for (int i = 0; i<milks.length; i++) {
    milks[i] = new Particle(600, 150 + (i+1) * 50, 10, 5, -1);
    milks[i].s1 = new FixedOrb(50, 150 + (i+1) * 50, 20, 5);
    milks[i].s2 = new FixedOrb(1150, 150 + (i+1) * 50, 20, 5);
  }
}
void displayAllSim() {
  for (int i = 0; i<milks.length; i++) {
    milks[i].display();
    for (int j = 0; j<plate1.length; j++) {
      plate1[j].display();
      plate2[j].display();
      if (moving) {
        PVector force1 = milks[i].getElectroForce(plate1[j], K_CONSTANT);
        PVector force2 = milks[i].getElectroForce(plate2[j], K_CONSTANT);
        milks[i].applyForce(force1);
        milks[i].applyForce(force2);
        milks[i].applyForce(milks[i].getSpring(milks[i].s1, 550, SPRING_K)); //  why 550 and not milks[i].position.dist(milks[i].s1.position)?
        milks[i].applyForce(milks[i].getSpring(milks[i].s2, 550, SPRING_K));
        milks[i].run();
      }
    }
  }
}
// ================================================================================================================================================

void mousePressed() {
  if (electroSim) {
    for (int i = 0; i<particles.size(); i++) {
      Particle p = particles.get(i);
      if (p.isSelected(mouseX, mouseY)) {
        p.charge *= -1;
      }
    }
  }
}//mousePressed

void mouseClicked() {
  if (springSim) {
    for (int i = 0; i < multiArray.length; i++) {
      for (int j = 0; j < multiArray[i].length; j++) {
        if (multiArray[i][j].isSelected(mouseX, mouseY)) {
          if (multiArray[i][j] instanceof FixedOrbNode) {
            multiOrbNode dummy = new multiOrbNode((int)multiArray[i][j].position.x,
              (int)multiArray[i][j].position.y, multiArray[i][j].size,
              multiArray[i][j].mass);
            multiArray[i][j] = dummy;
          } else {
            FixedOrbNode dummy = new FixedOrbNode((int)multiArray[i][j].position.x,
              (int)multiArray[i][j].position.y, multiArray[i][j].size,
              multiArray[i][j].mass);
            multiArray[i][j] = dummy;
          }
          if (i > 0) {
            multiArray[i][j].up = multiArray[i-1][j];
            multiArray[i-1][j].down = multiArray[i][j];
          }
          if (i < multiArray.length-1) {
            multiArray[i][j].down = multiArray[i+1][j];
            multiArray[i+1][j].up = multiArray[i][j];
          }
          if (j > 0) {
            multiArray[i][j].left = multiArray[i][j-1];
            multiArray[i][j-1].right = multiArray[i][j];
          }
          if (j < multiArray[i].length-1) {
            multiArray[i][j].right = multiArray[i][j+1];
            multiArray[i][j+1].left = multiArray[i][j];
          }
        }
      }
    }
  }
}

void mouseDragged() {
  if (springSim) {
    for (int i = 0; i < multiArray.length; i++) {
      for (int j = 0; j < multiArray[i].length; j++) {
        if (multiArray[i][j].isSelected(mouseX, mouseY)) {
          multiArray[i][j].position.x = mouseX;
          multiArray[i][j].position.y = mouseY;
          showArc = true;
          selectedR = i;
          selectedC = j;
        }
      }
    }
  }
}

void mouseReleased() {
  if (springSim) {
    for (int i = 0; i < multiArray.length; i++) {
      for (int j = 0; j < multiArray[i].length; j++) {
        if (multiArray[i][j].isSelected(mouseX, mouseY)) {
          showArc = false;
        }
      }
    }
  }
}

void keyPressed() {
  if (key == ' ' && !instructions) {
    moving = !moving;
  }
  if (key == 'g' && (springSim || dragSim)) {
    earthGravity = !earthGravity;
  }
  if (key == 'b' && !gravitySim) {
    bounce = !bounce;
  }
  if (key == '=') {
    if (gravitySim) {
      createPlanet(-1);
    }
  }
  if (key == '-') {
    if (gravitySim) {
      if (galaxy.size() != 0) {
        galaxy.remove(galaxy.size()-1);
      }
    }
  }
  if (key == 'i') {
    setState();
    instructions = true;
  }
  if (key == '1') {
    populateGravity();
    setState();
    gravitySim = true;
  }
  if (key == '2') {
    selectedR = -1;
    selectedC = -1;
    populateSpringSim();
    setState();
    springSim = true;
  }
  if (key == '3') {
    makeDragOrbs();
    setState();
    dragSim = true;
  }
  if (key == '4') {
    makeParticles();
    setState();
    electroSim = true;
  }
  if (key == '5') {
    makePlates();
    setState();
    allSim = true;
  }
  if (key == 'p' && electroSim) {
    chargeAll();
  }
  if (key == 'v') {
    showVArrow = !showVArrow;
  }
  if (key == 't') {
    planetTrace = !planetTrace;
    moonTrace = false;
  }
  if (key == 'm'){
   planetTrace = false; 
   moonTrace = !moonTrace;
  }
}//keyPressed

void setState() {
  moving = false;
  bounce = false;
  earthGravity = false;
  gravitySim = false;
  springSim = false;
  dragSim = false;
  electroSim = false;
  allSim = false;
  showVArrow = false;
  showArc = false;
  instructions = false;
}

void setupInstructions() {
  color off = color(75, 75, 75);
  color textOn = color(200, 200, 200);
  fill(off);
  int x1 = 10;
  int x2 = 246;
  int x3 = 482;
  int x4 = 718;
  int x5 = 954;
  int width1 = 231;
  rect(x1, 75, width1, height-85);
  rect(x2, 75, width1, height-85);
  rect(x3, 75, width1, height-85);
  rect(x4, 75, width1, height-85);
  rect(x5, 75, width1, height-85);
  fill(textOn);
  textAlign(CENTER, CENTER);
  textSize(30);
  text("Planetary Motion", x1+width1/2, 100);
  text("Spring Sim", x2+width1/2, 100);
  text("Drag Sim", x3+width1/2, 100);
  text("Electro Sim", x4+width1/2, 100);
  text("Combo Sim", x5+width1/2, 100);
  textSize(18);
  textAlign(CENTER, TOP);
  text("This simulation displays planetary motion around a center planetary body. It also shows attractions of moons to the orbiting bodies. Through its display of the circular arc of the orbit, we can view the orbit the planet will travel. The changing circular orbit suggests a non-circular movement as it is more elliptical.", x1+15, 130, width1-25, height-85);
  text("Our Spring Simulation demonstrates a grid of orbs that have up to four connections as opposed to two directional orbs. This is to show a more unique movement of the orbs. Orbs can also be fixed for more unique movement.", x2+15, 130, width1-25, height-85);
  text("This drag simulation shows three regions of drag that affect the orbs differently. It allows for the user to see how drag can influence velocity and acceleration especially through the arrows that change length and direction.", x3+15, 130, width1-25, height-85);
  text("This electostatic force simulation shows the attraction and repulsion of particles. If they are attracted, they will combine into an atom and will continue to attract/repel through their net charge. This demonstrates electrostatic attraction and repulsion.", x4+15, 130, width1-25, height-85);
  text("This simulation is a hybrid of gravity, electostatic force, and spring force. Modeled after the Millikan's Oil Drop Experiement, this simulation demonstrates a reached equilibrium between electrostatic force and gravitational force with two fixed orbs that utliize a stablizing spring force.", x5+15, 130, width1-25, height-85);
  textSize(25);
  text("Functions", x1+width1/2, 410);
  text("Functions", x2+width1/2, 325);
  text("Functions", x3+width1/2, 350);
  text("Functions", x4+width1/2, 380);
  text("Functions", x5+width1/2, 400);
  textSize(15);
  text("[1] Press to Activate", x1+15, 445, width1-25, height-85); // FIRST COLUMN
  text("[=] Press to Add Planets", x1+15, 465, width1-25, height-85);
  text("[-] Press to Remove Planets", x1+15, 485, width1-25, height-85);
  text("Note: All moons are removed with the planet; This program does not add/remove moons, they are all randomized.", x1+15, 505, width1-25, height-85);
  text("[SPACE] Pause/Resume", x1+15, 590, width1-25, height-85);
  text("[2] Press to Activate", x2+15, 360, width1-25, height-85); // SECOND COLUMN
  text("[Mouse Click] Swaps Fixed/Orb State", x2+15, 380, width1-25, height-85);
  text("[Mouse Drag] Moves the Orb", x2+15, 420, width1-25, height-85);
  text("Note: Both Mouse Click and Mouse Drag will shift/change orb states which will stretch node connections and cause the spring force to enact.", x2+15, 440, width1-25, height-85);
  text("[b] Activates bounce", x2+15, 530, width1-25, height-85);
  text("[g] Activates gravity", x2+15, 550, width1-25, height-85);
  text("[SPACE] Pause/Resume", x2+15, 605, width1-25, height-85);
  text("[3] Press to Activate", x3+15, 385, width1-25, height-85); // THIRD COLUMN
  text("[b] Activates bounce", x3+15, 405, width1-25, height-85);
  text("[g] Activates gravity", x3+15, 425, width1-25, height-85);
  text("[SPACE] Pause/Resume", x3+15, 445, width1-25, height-85);
  text("[4] Press to Activate", x4+15, 410, width1-25, height-85); // FOURTH COLUMN
  text("[5] Press to Activate", x5+15, 430, width1-25, height-85); // FIFTH COLUMN
  text("[SPACE] Pause/Resume", x4+15, 465, width1-25, height-85);
  text("[p] Increases every charge by +1/-1", x4 + 15, 430, width1-25, height-85);
  text("[Mouse Click] Flips the sign of a particle's charge", x4 + 15, 485, width1-25, height-85);
  text("[SPACE] Pause/Resume", x5+15, 450, width1-25, height-85);
  text("[m] Traces the orbit of each moon", x1+15, 665, width1-25, height-85);
  text("[t] Traces the orbit of each planet", x1+15, 645, width1-25, height-85);
  text("[v] Displays each Planet's velocity vector", x1+15, 610, width1-25, height-85);
  text("[v] Displays each OrbNode's velocity vector", x2+15, 570, width1-25, height-85);
  text("[v] Displays each Orb's velocity vector", x3+15, 465, width1-25, height-85);
  text("[v] Displays each Particle's velocity vector", x4+15, 525, width1-25, height-85);
  text("[v] Displays each Particle's velocity vector", x5+15, 470, width1-25, height-85);
}
